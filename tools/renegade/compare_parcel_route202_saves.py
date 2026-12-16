#!/usr/bin/env python3
"""Vergleiche den gespeicherten Fortschritt nach der Route-202-Vorführung."""
import argparse
from collections import Counter
import json
from pathlib import Path

from compare_save_contents import inspect_contents
from replay_parcel_route202 import verify_save


def compare(build, reference):
    a, b = map(inspect_contents, (build, reference))

    def inventory(save):
        items = Counter()
        for pocket in save["bag"]:
            for item, quantity in pocket:
                items[item] += quantity
        return items

    def party_identity(save):
        return [{key: mon[key] for key in ("species", "personality", "ot_id", "level", "moves")}
                for mon in save["party"]]

    flags_a, flags_b = (bytes.fromhex(s["flags"]) for s in (a, b))
    if len(flags_a) != len(flags_b):
        raise ValueError("Flagbereiche haben unterschiedliche Größen")
    flag_diff = [i for i in range(len(flags_a) * 8)
                 if (flags_a[i // 8] ^ flags_b[i // 8]) & (1 << (i % 8))]
    bag_a, bag_b = inventory(a), inventory(b)
    matches = {key: a[key] == b[key] for key in
               ("location", "player", "settings", "registered_item", "pc_boxes")}
    matches["party_identity"] = party_identity(a) == party_identity(b)
    return {
        "build_checks": verify_save(build),
        "reference_checks": verify_save(reference),
        "matching_fields": matches,
        "bag_differences": [{"item": i, "build": bag_a[i], "reference": bag_b[i]}
                            for i in sorted(bag_a.keys() | bag_b.keys()) if bag_a[i] != bag_b[i]],
        "variable_differences": [{"id": hex(16384 + i), "build": x, "reference": y}
                                 for i, (x, y) in enumerate(zip(a["variables"], b["variables"])) if x != y],
        "flag_differences": flag_diff,
        "party_training_values": [[{key: mon[key] for key in ("level", "hp", "experience", "friendship")}
                                   for mon in save["party"]] for save in (a, b)],
        "pokedex_counts": [{key: len(save["pokedex"][key]) for key in ("caught", "seen")}
                           for save in (a, b)],
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build", type=Path)
    parser.add_argument("reference", type=Path)
    args = parser.parse_args()
    result = compare(args.build.read_bytes(), args.reference.read_bytes())
    print(json.dumps(result, indent=2))
    if not all(result["build_checks"].values()) or not all(result["reference_checks"].values()):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
