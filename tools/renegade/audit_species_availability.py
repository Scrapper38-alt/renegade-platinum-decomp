#!/usr/bin/env python3
"""Find candidate acquisition paths in native data. Script reachability is not proved."""

import argparse
import json
import re
from pathlib import Path


def load_json(path):
    return json.loads(path.read_text())


def wild_slots(data):
    """Yield species and encounter section for enabled encounter tables."""
    for key, slots in data.items():
        if not isinstance(slots, list):
            continue
        land = key in ("land_encounters", "swarms", "day", "night", "radar")
        water = key.endswith("_encounters") and key != "land_encounters"
        if not ((land and data.get("land_rate", 0) > 0) or
                (water and data.get(key.removesuffix("_encounters") + "_rate", 0) > 0)):
            continue
        for slot in slots:
            name = slot.get("species") if isinstance(slot, dict) else slot
            if isinstance(name, str):
                yield name, key


def script_acquisitions(text):
    """Find grants and encounters reachable from local script entries.

    Both sides of conditions are explored. Common scripts and conditions are
    not evaluated, so the results remain candidates.
    """
    entries, labels, instructions = [], {}, []
    for line in text.splitlines():
        entry = re.match(r"^\s*ScriptEntry\s+(\w+)", line)
        if entry:
            entries.append(entry[1])
            continue
        label = re.match(r"^(\w+):", line)
        if label:
            labels[label[1]] = len(instructions)
            continue
        command = re.match(r"^\s+([A-Za-z]\w*)(?:\s+(.*?))?\s*$", line)
        if command and command[1] != "ScriptEntryEnd":
            instructions.append((command[1], command[2] or ""))

    pending = [labels[entry] for entry in entries if entry in labels]
    visited = set()
    acquisitions = {"GivePokemon", "GiveEgg", "StartLegendaryBattle",
                    "StartGiratinaOriginBattle", "StartWildBattle", "StartFatefulEncounter"}
    while pending:
        pc = pending.pop()
        if pc in visited or pc >= len(instructions):
            continue
        visited.add(pc)
        op, args = instructions[pc]
        if op in ("End", "Return", "EndMovement"):
            continue
        target = args.rsplit(",", 1)[-1].strip()
        if op.startswith(("GoTo", "Call")) and target in labels:
            pending.append(labels[target])
        if op != "GoTo":
            pending.append(pc + 1)

    result = []
    for pc in sorted(visited):
        op, args = instructions[pc]
        species = re.match(r"(SPECIES_\w+)(?:\s*,|\s*$)", args)
        if op in acquisitions and species:
            result.append((op, species[1]))
    return result


def acquisition_paths(root):
    species = set((root / "generated/species.txt").read_text().splitlines()[1:494])
    paths = {}
    edges = []

    def seed(name, kind, source, condition):
        if name in species:
            paths.setdefault(name, {"method": kind, "source": str(source.relative_to(root)), "condition": condition})

    maps = root / "res/field/maps"
    for path in sorted(maps.glob("*/encounters.json")):
        data = load_json(path)
        for name, key in wild_slots(data):
            seed(name, "wild", path, key)

    for path in sorted(maps.glob("encounters_*.json")):
        for name in re.findall(r'"(SPECIES_\w+)"', path.read_text()):
            seed(name, "special encounter table", path, "table selection and progression require verification")

    for path in sorted(maps.glob("*/scripts.s")):
        for method, name in script_acquisitions(path.read_text()):
            seed(name, method, path, "script branch and progression require verification")

    fossil = root / "src/scrcmd_fossil.c"
    for item, name in re.findall(r"\.item = (ITEM_\w+),\s*\.species = (SPECIES_\w+)", fossil.read_text()):
        seed(name, "fossil revival", fossil, item + " must be obtained and revived")

    for path in sorted((root / "res/npc_trades").glob("*.json")):
        data = load_json(path)
        edges.append((data.get("requestedSpecies"), data.get("species"), "NPC trade", path, "requested species and NPC access"))

    for path in sorted((root / "res/pokemon").glob("*/data.json")):
        name = "SPECIES_" + path.parent.name.upper()
        if name not in species:
            continue
        for evolution in load_json(path).get("evolutions", []):
            method, *parameters, target = evolution
            condition = " ".join(map(str, [method, *parameters]))
            edges.append((name, target, "evolution", path, condition))

    daycare = root / "src/overlay005/daycare.c"
    if "eggSpecies = SPECIES_PHIONE" in daycare.read_text():
        edges.append(("SPECIES_MANAPHY", "SPECIES_PHIONE", "breeding", daycare, "compatible partner and daycare"))

    while True:
        added = False
        for parent, target, method, path, condition in edges:
            if parent in paths and target in species and target not in paths:
                paths[target] = {"method": method, "source": str(path.relative_to(root)),
                                 "condition": condition, "requires": parent}
                added = True
        if not added:
            break
    return species, paths


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[2])
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    species, paths = acquisition_paths(args.root.resolve())
    report = {"scope": "Candidate paths only. Script reachability, progression, item access and breeding conditions are unverified.",
              "species_count": len(species), "candidate_count": len(paths),
              "unresolved": sorted(species - paths.keys()), "paths": dict(sorted(paths.items()))}
    if args.output:
        args.output.write_text(json.dumps(report, indent=2) + "\n")
    print(f"Candidate paths: {len(paths)}/{len(species)}")
    for name in report["unresolved"]:
        print("Unresolved:", name)


if __name__ == "__main__":
    main()
