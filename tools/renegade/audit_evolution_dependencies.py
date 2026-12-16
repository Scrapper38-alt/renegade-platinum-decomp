#!/usr/bin/env python3
"""List selected evolution dependencies and map-level item source evidence."""

import argparse
from collections import Counter, defaultdict
import json
from pathlib import Path
import re

from audit_map_connectivity import load_graph, reachable_paths


def visible_item_scripts(text):
    """Resolve only explicit visible-item scripts that call TryGiveItem."""
    blocks = re.split(r"(?m)^(\w+):\s*$", text)
    result = {}
    for label, body in zip(blocks[1::2], blocks[2::2]):
        item = re.search(r"^\s*SetVar VAR_0x8008, (ITEM_\w+)", body, re.M)
        if item and re.search(r"^\s*GoTo VisibleItems_TryGiveItem\s*$", body, re.M):
            result[label] = item[1]
    return result


def scripted_item_candidates(text):
    """Follow local jumps to item grants, without evaluating branch conditions."""
    entries = re.findall(r"^\s*ScriptEntry (\w+)", text, re.M)
    labels = {}
    instructions = []
    for line in text.splitlines():
        label = re.match(r"^(\w+):", line)
        if label:
            labels[label[1]] = len(instructions)
            continue
        command = re.match(r"^\s+([A-Za-z]\w*)(?:\s+(.*?))?\s*$", line)
        if command:
            instructions.append((command[1], command[2] or ""))
    pending = [(labels[e], None) for e in entries if e in labels]
    visited = set()
    items = set()
    while pending:
        pc, item = pending.pop()
        if (pc, item) in visited or pc >= len(instructions):
            continue
        visited.add((pc, item))
        op, args = instructions[pc]
        parts = [p.strip() for p in args.split(",")]
        if op == "SetVar" and parts[0] == "VAR_0x8004":
            item = parts[1] if len(parts) == 2 and parts[1].startswith("ITEM_") else None
        elif op.startswith("SetVar") and parts[0] == "VAR_0x8004":
            item = None
        if op == "CallCommonScript" and args in (
                "CommonScript_AddItemQuantity", "CommonScript_AddItemQuantityNoLineFeed"):
            if item:
                items.add(item)
        if op in ("End", "Return", "EndMovement"):
            continue
        if op.startswith("GoTo"):
            if parts[-1] in labels:
                pending.append((labels[parts[-1]], item))
            if op == "GoTo":
                continue
        if op.startswith("Call") and op != "CallCommonScript" and parts[-1] in labels:
            pending.append((labels[parts[-1]], item))
            item = None
        pending.append((pc + 1, item))
    return items


def item_map_sources(root, headers, reachable):
    scripts = visible_item_scripts((root / "res/field/scripts/visible_items.s").read_text())
    sources = defaultdict(list)
    for header, (_, block) in headers.items():
        if header not in reachable:
            continue
        match = re.search(r"\.scriptsArchiveID = scripts_(\w+)", block)
        if not match:
            continue
        path = root / "res/field/maps" / match[1] / "events.json"
        if not path.exists():
            continue
        for event in json.loads(path.read_text()).get("object_events", []):
            script = event.get("script")
            if script in scripts:
                sources[scripts[script]].append({"map": header, "script": script,
                                                "x": event["x"], "z": event["z"]})
    return sources


def scripted_map_sources(root, headers, reachable):
    sources = defaultdict(list)
    for header, (_, block) in headers.items():
        if header not in reachable:
            continue
        match = re.search(r"\.scriptsArchiveID = scripts_(\w+)", block)
        if not match:
            continue
        path = root / "res/field/maps" / match[1] / "scripts.s"
        if path.exists():
            for item in sorted(scripted_item_candidates(path.read_text())):
                sources[item].append({"map": header, "source": str(path.relative_to(root))})
    return sources



def specialty_stocks(text, aliases=None):
    """Resolve specialty shop IDs to their native item lists."""
    text = re.sub(r"/\*.*?\*/|//[^\n]*", "", text, flags=re.S)
    aliases = aliases or {}
    stocks = {}
    for name, body in re.findall(r"const u16 (\w+)\[\] = \{(.*?)\};", text, re.S):
        stocks[name] = [aliases.get(item, item) for item in re.findall(r"\bITEM_\w+", body)]
    table = re.search(r"const u16 \*PokeMartSpecialties\[\] = \{(.*?)\};", text, re.S)
    if not table:
        raise ValueError("Missing specialty shop table")
    return {ident: stocks[name] for ident, name in re.findall(
        r"\[(MART_SPECIALTIES_ID_\w+)\]\s*=\s*(\w+)", table[1])}


def script_shop_ids(text):
    """Find explicit specialty shop calls on possible paths from script entries."""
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
    pending = [labels[e] for e in entries if e in labels]
    visited, shops = set(), set()
    while pending:
        pc = pending.pop()
        if pc in visited or pc >= len(instructions):
            continue
        visited.add(pc)
        op, args = instructions[pc]
        if op in ("PokeMartSpecialties", "PokeMartSpecialtiesWithGreeting"):
            if re.fullmatch(r"MART_SPECIALTIES_ID_\w+", args):
                shops.add(args)
        if op in ("End", "Return", "EndMovement"):
            continue
        target = args.rsplit(",", 1)[-1].strip()
        if op.startswith(("GoTo", "Call")) and target in labels:
            pending.append(labels[target])
        if op != "GoTo":
            pending.append(pc + 1)
    return shops


def hidden_item_entries(text, aliases=None):
    """Read the flag-indexed hidden item table used by map events."""
    aliases = aliases or {}
    text = re.sub(r"/\*.*?\*/|//[^\n]*", "", text, flags=re.S)
    entries = {}
    pattern = (r"HIDDEN_ITEM_ENTRY\(\s*(ITEM_\w+)\s*,\s*(\d+)\s*,\s*(\d+)"
               r"\s*,\s*(FLAG_\w+)\s*\)")
    for item, quantity, search_range, flag in re.findall(pattern, text):
        if flag in entries:
            raise ValueError(f"Duplicate hidden item flag {flag}")
        entries[flag] = {"item": aliases.get(item, item), "quantity": int(quantity),
                         "range": int(search_range)}
    return entries


def hidden_map_sources(root, headers, reachable, aliases):
    entries = hidden_item_entries((root / "include/data/field/hidden_items.h").read_text(), aliases)
    sources = defaultdict(list)
    for header, (_, block) in headers.items():
        if header not in reachable:
            continue
        match = re.search(r"\.eventsArchiveID = events_(\w+)", block)
        if not match:
            continue
        path = root / "res/field/maps" / match[1] / "events.json"
        if not path.exists():
            continue
        for event in json.loads(path.read_text()).get("bg_events", []):
            flag = event.get("hidden_item")
            if not flag:
                continue
            if flag not in entries:
                raise ValueError(f"Unknown hidden item flag {flag} in {path}")
            entry = entries[flag]
            sources[entry["item"]].append({"map": header, "flag": flag, "x": event["x"],
                                           "z": event["z"], "quantity": entry["quantity"],
                                           "range": entry["range"]})
    return sources


def shop_map_sources(root, headers, reachable, aliases):
    stocks = specialty_stocks((root / "include/data/mart_items.h").read_text(), aliases)
    sources = defaultdict(list)
    for header, (_, block) in headers.items():
        if header not in reachable:
            continue
        match = re.search(r"\.scriptsArchiveID = scripts_(\w+)", block)
        if not match:
            continue
        path = root / "res/field/maps" / match[1] / "scripts.s"
        if not path.exists():
            continue
        for shop in sorted(script_shop_ids(path.read_text())):
            if shop not in stocks:
                raise ValueError(f"Unknown specialty shop {shop}")
            for item in stocks[shop]:
                sources[item].append({"map": header, "shop": shop})
    return sources


def audit(root, build):
    headers, edges = load_graph(root, build)
    reachable = reachable_paths(edges, "MAP_HEADER_TWINLEAF_TOWN_PLAYER_HOUSE_2F")
    sources = item_map_sources(root, headers, reachable)
    scripted = scripted_map_sources(root, headers, reachable)
    aliases = dict(re.findall(r"^#define\s+(ITEM_\w+)\s+(ITEM_\w+)\s*$",
                              (root / "include/constants/items.h").read_text(), re.M))
    shops = shop_map_sources(root, headers, reachable, aliases)
    hidden = hidden_map_sources(root, headers, reachable, aliases)
    selected = json.loads((root / "tools/renegade/species_map_connectivity.json").read_text())["species"]
    results = {}
    for species, candidate in selected.items():
        if candidate["status"] != "conditional dependency" or candidate["method"] != "evolution":
            continue
        parent = candidate["requires"]
        path = root / candidate["source"]
        evolutions = json.loads(path.read_text())["evolutions"]
        matches = [e for e in evolutions if e[-1] == species]
        if not matches:
            raise ValueError(f"No evolution to {species} in {path}")
        methods = []
        for method, *parameters, target in matches:
            items = [p for p in parameters if isinstance(p, str) and p.startswith("ITEM_")]
            methods.append({"method": method, "parameters": parameters,
                            "visible_item_map_candidates": {item: sources.get(item, []) for item in items},
                            "shop_map_candidates": {item: shops.get(item, []) for item in items},
                            "hidden_item_map_candidates": {item: hidden.get(item, []) for item in items},
                            "scripted_item_map_candidates": {item: scripted.get(item, []) for item in items}})
        results[species] = {"parent": parent, "source": candidate["source"], "methods": methods}
    all_methods = [method for r in results.values() for method in r["methods"]]
    item_rows = [r for r in all_methods if r["visible_item_map_candidates"]]
    return {"scope": "Selected evolution edges only. Item map candidates omit "
                     "story gates, tile collision and trade availability. Hidden items and specialty shops "
                     "are included without evaluating access conditions. Script branches "
                     "are overapproximated. An empty list "
                     "does not establish that an item is unavailable.",
            "species_with_selected_evolution": len(results), "evolution_methods": len(all_methods),
            "method_counts": dict(Counter(r["method"] for r in all_methods)),
            "item_edges": len(item_rows),
            "item_edges_with_visible_map_candidate": sum(all(r["visible_item_map_candidates"].values()) for r in item_rows),
            "item_edges_with_visible_or_scripted_candidate": sum(
                all(r["visible_item_map_candidates"][item] or r["scripted_item_map_candidates"][item]
                    for item in r["visible_item_map_candidates"]) for r in item_rows),
            "item_edges_with_shop_candidate": sum(
                all(r["shop_map_candidates"][item] for item in r["visible_item_map_candidates"])
                for r in item_rows),
            "item_edges_with_hidden_candidate": sum(
                all(r["hidden_item_map_candidates"][item] for item in r["visible_item_map_candidates"])
                for r in item_rows),
            "item_edges_with_any_map_candidate": sum(
                all(r["visible_item_map_candidates"][item] or r["scripted_item_map_candidates"][item]
                    or r["shop_map_candidates"][item] or r["hidden_item_map_candidates"][item]
                    for item in r["visible_item_map_candidates"]) for r in item_rows),
            "item_edges_with_visible_scripted_or_shop_candidate": sum(
                all(r["visible_item_map_candidates"][item] or r["scripted_item_map_candidates"][item]
                    or r["shop_map_candidates"][item] for item in r["visible_item_map_candidates"])
                for r in item_rows),
            "species": results}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[2])
    parser.add_argument("--build", type=Path, required=True)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    report = audit(args.root.resolve(), args.build)
    if args.output:
        args.output.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({k: v for k, v in report.items() if k != "species"}, indent=2))


if __name__ == "__main__":
    main()
