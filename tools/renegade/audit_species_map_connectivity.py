#!/usr/bin/env python3
"""Associate acquisition candidates with map-level paths from Twinleaf Town."""

import argparse
from collections import Counter, defaultdict
import json
from pathlib import Path
import re

from audit_map_connectivity import load_graph, reachable_paths
from audit_species_availability import acquisition_paths, script_acquisitions, wild_slots


def source_maps(root, headers):
    maps = defaultdict(set)
    for name, (_, block) in headers.items():
        for field, prefix, filename in (
                ("wildEncountersArchiveID", "encounters", "encounters.json"),
                ("scriptsArchiveID", "scripts", "scripts.s")):
            match = re.search(r"\." + field + r" = " + prefix + r"_(\w+)", block)
            if match:
                path = root / "res/field/maps" / match[1] / filename
                if path.exists():
                    maps[str(path.relative_to(root))].add(name)
    honey_source = root / "src/overlay005/honey_tree.c"
    text = honey_source.read_text()
    match = re.search(r"sHoneyTreeMapHeaderIDs\[NUM_HONEY_TREES\] = \{(.*?)\};", text, re.S)
    if not match:
        raise ValueError("Honey Tree map list not found")
    maps["res/field/maps/encounters_honey_tree.json"].update(
        re.findall(r"MAP_HEADER_\w+", match[1]))
    return maps


def route_to(previous, destination):
    route = []
    while destination is not None:
        route.append(destination)
        destination = previous[destination]
    return route[::-1]


def fossil_sources(root):
    """Read revival mappings and mining weights, including National Dex gates."""
    revival = (root / "src/scrcmd_fossil.c").read_text()
    mining = (root / "src/underground/mining.c").read_text()
    weights = defaultdict(set)
    pattern = (r"\.itemID = MINING_TREASURE_(\w+), \.oddTIDWeight = (\d+), "
               r"\.evenTIDWeight = (\d+), \.oddTIDNatDexWeight = (\d+), "
               r"\.evenTIDNatDexWeight = (\d+)")
    for item, *values in re.findall(pattern, mining):
        weights[item].add(tuple(map(int, values)))
    result = {}
    for item, species in re.findall(r"\.item = ITEM_(\w+), \.species = (SPECIES_\w+)", revival):
        rows = weights[item]
        if not rows:
            continue
        result[species] = {"item": "ITEM_" + item,
                           "weights": [max(row[i] for row in rows) for i in range(4)]}
    return result


def fossil_gift_sources(root):
    """Read the Eterna scientist's first-time, accepted fossil gift sequence."""
    path = root / "res/field/maps/eterna_city_underground_man_house/scripts.s"
    museum = (root / "res/field/maps/mining_museum/scripts.s").read_text()
    if "GoToIfUnset FLAG_RECEIVED_EXPLORER_KIT, MiningMuseum_NotYetReady" not in museum:
        raise ValueError("Fossil revival Explorer Kit requirement changed")
    text = path.read_text()
    match = re.search(
        r"^EternaCityUndergroundManHouse_FossilScientist:\n(.*?)(?=^\w+:|\Z)",
        text, re.M | re.S)
    if not match:
        raise ValueError("Fossil scientist script not found")
    block = match[1]
    offer = re.search(r"ShowYesNoMenu VAR_RESULT\s+GoToIfEq VAR_RESULT, 1, (\w+)", block)
    if not offer:
        raise ValueError("Fossil gift acceptance branch not found")
    # Only the straight-line sequence after acceptance and before the next
    # message is included. Earlier flag checks may redirect returning players.
    after_offer = block[offer.end():]
    first_gift = after_offer.find("SetVarFromValue VAR_0x8004,")
    if first_gift < 0:
        raise ValueError("Fossil gift sequence not found")
    sequence = after_offer[first_gift:].split("Message ", 1)[0]
    items = (root / "generated/items.txt").read_text().splitlines()
    gifts = {}
    for item, quantity in re.findall(
            r"SetVarFromValue VAR_0x8004, (\d+)\s+"
            r"SetVarFromValue VAR_0x8005, (\d+)\s+"
            r"CallCommonScript CommonScript_AddItemQuantity", sequence):
        index, quantity = int(item), int(quantity)
        if index >= len(items) or quantity <= 0:
            raise ValueError("Invalid fossil gift")
        gifts[items[index]] = quantity
    mapping = (root / "src/scrcmd_fossil.c").read_text()
    return {
        species: {"item": item, "quantity": gifts[item],
                  "source": str(path.relative_to(root))}
        for item, species in re.findall(
            r"\.item = (ITEM_\w+),\s*\.species = (SPECIES_\w+)", mapping)
        if item in gifts
    }


def classify(root, build):
    headers, edges = load_graph(root, build)
    previous = reachable_paths(edges, "MAP_HEADER_TWINLEAF_TOWN_PLAYER_HOUSE_2F")
    sources = source_maps(root, headers)
    species, candidates = acquisition_paths(root)
    fossils = fossil_sources(root)
    fossil_gifts = fossil_gift_sources(root)
    alternatives = defaultdict(list)
    for source, maps in sorted(sources.items()):
        accessible = maps & previous.keys()
        if not accessible:
            continue
        path = root / source
        if path.name == "encounters.json":
            entries = ((name, "wild", condition) for name, condition in
                       wild_slots(json.loads(path.read_text())))
        elif path.name == "scripts.s":
            entries = ((name, method, "script branch") for method, name in
                       script_acquisitions(path.read_text()))
        elif path.name == "encounters_honey_tree.json":
            entries = ((name, "Honey Tree", "honey and tree selection") for name in
                       re.findall(r'"(SPECIES_\w+)"', path.read_text()))
        else:
            continue
        destination = min(accessible, key=lambda m: (len(route_to(previous, m)), m))
        steps = len(route_to(previous, destination)) - 1
        for name, method, condition in entries:
            if name in species:
                alternatives[name].append((steps, destination, source, method, condition))
    results = {}

    def resolve(name, visiting):
        if name in results:
            return results[name]
        if name in visiting or name not in candidates:
            return {"status": "unresolved dependency"}
        candidate = candidates[name]
        source = candidate["source"]
        if alternatives[name]:
            steps, destination, source, method, condition = min(alternatives[name])
            result = {"status": "map path candidate", "map": destination,
                      "map_steps": steps, "condition": condition}
            result.update({"method": method, "source": source})
        elif (name in fossil_gifts and
              "MAP_HEADER_ETERNA_CITY_UNDERGROUND_MAN_HOUSE" in previous and
              "MAP_HEADER_MINING_MUSEUM" in previous):
            gift = fossil_gifts[name]
            result = {"status": "conditional source", "method": "fossil gift and revival",
                      "source": gift["source"], "item": gift["item"],
                      "gift_quantity": gift["quantity"],
                      "required_maps": ["MAP_HEADER_ETERNA_CITY_UNDERGROUND_MAN_HOUSE",
                                        "MAP_HEADER_MINING_MUSEUM"],
                      "required_flags": ["FLAG_RECEIVED_EXPLORER_KIT"],
                      "condition": "Accept the first-time fossil offer and revive at the museum"}
        elif candidate["method"] == "fossil revival" and name in fossils:
            fossil = fossils[name]
            weights = fossil["weights"]
            gates = ["MAP_HEADER_ETERNA_CITY_UNDERGROUND_MAN_HOUSE", "MAP_HEADER_MINING_MUSEUM"]
            if all(gate in previous for gate in gates) and any(weights):
                result = {"status": "conditional source", "item": fossil["item"],
                          "required_maps": gates, "mining_weights_odd_even_before_after_dex": weights}
            else:
                result = {"status": "source needs further analysis"}
        elif "requires" in candidate:
            parent = resolve(candidate["requires"], visiting | {name})
            result = {"status": "conditional dependency", "requires": candidate["requires"],
                      "parent_status": parent["status"]}
        else:
            result = {"status": "source needs further analysis"}
        if "method" not in result:
            result.update({"method": candidate["method"], "source": source})
        results[name] = result
        return result

    for name in sorted(species):
        resolve(name, set())
    # Follow the selected dependencies to an actual map or fossil candidate.
    # Check each edge against the native evolution table before reporting it.
    def chain(name, visiting):
        if name in visiting:
            raise ValueError(f"Acquisition dependency cycle at {name}")
        result = results[name]
        if result["status"] != "conditional dependency":
            return [name] if result["status"] in ("map path candidate", "conditional source") else []
        parent = result["requires"]
        if parent not in results:
            raise ValueError(f"Missing acquisition dependency {parent} for {name}")
        if result["method"] == "evolution":
            evolutions = json.loads((root / result["source"]).read_text())["evolutions"]
            methods = [edge[:-1] for edge in evolutions if edge[-1] == name]
            if not methods:
                raise ValueError(f"No native evolution from {parent} to {name}")
            result["evolution_methods"] = methods
        elif not (result["method"] == "breeding" and parent == "SPECIES_MANAPHY"
                  and name == "SPECIES_PHIONE"):
            raise ValueError(f"Unknown acquisition dependency for {name}")
        prefix = chain(parent, visiting | {name})
        return prefix + [name] if prefix else []

    rooted = 0
    for name in sorted(species):
        path = chain(name, set())
        rooted += bool(path)
        if results[name]["status"] == "conditional dependency":
            results[name]["dependency_chain"] = path
    return {"scope": "One selected acquisition candidate per species. Map paths ignore tile collision, "
                     "story flags, item access, script conditions and encounter selection.",
            "species_count": len(species), "rooted_candidate_chains": rooted,
            "status_counts": dict(Counter(
                result["status"] for result in results.values())),
            "species": dict(sorted(results.items()))}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[2])
    parser.add_argument("--build", type=Path, required=True)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    report = classify(args.root.resolve(), args.build)
    if args.output:
        args.output.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report["status_counts"], indent=2))


if __name__ == "__main__":
    main()
