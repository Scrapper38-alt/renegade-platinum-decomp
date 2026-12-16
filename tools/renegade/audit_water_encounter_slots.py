#!/usr/bin/env python3
"""Check selected surf and fishing candidates against engine slot weights."""
import argparse
from collections import Counter
import json
from pathlib import Path

# GetWaterEncounterSlot and GetRodEncounterSlot in wild_encounters.c.
WEIGHTS = {"surf_encounters": (60, 30, 5, 4, 1),
           "old_rod_encounters": (60, 30, 5, 4, 1),
           "good_rod_encounters": (40, 40, 15, 4, 1),
           "super_rod_encounters": (40, 40, 15, 4, 1)}


def water_profile(data, species, condition):
    weights = WEIGHTS[condition]
    rate = condition.removesuffix("_encounters") + "_rate"
    if data.get(rate, 0) <= 0:
        raise ValueError(f"Disabled encounter table: {condition}")
    slots = data[condition]
    if len(slots) != len(weights):
        raise ValueError(f"Unexpected slot count: {condition}")
    return sum(weight for slot, weight in zip(slots, weights) if slot["species"] == species)


def audit(root, candidates):
    results = {}
    for species, entry in candidates.items():
        condition = entry.get("condition")
        if entry.get("method") != "wild" or condition not in WEIGHTS:
            continue
        data = json.loads((root / entry["source"]).read_text())
        weight = water_profile(data, species, condition)
        if not weight:
            raise ValueError(f"No selectable slot for {species} at {entry['source']}")
        results[species] = {"condition": condition, "slot_weight_percent": weight,
                            "source": entry["source"]}
    return results


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path)
    parser.add_argument("candidates", type=Path)
    parser.add_argument("--details", action="store_true")
    args = parser.parse_args()
    result = audit(args.root, json.loads(args.candidates.read_text())["species"])
    if args.details:
        print(json.dumps(result, indent=2))
    else:
        print(json.dumps({"selected_species": len(result),
                          "conditions": dict(Counter(x["condition"] for x in result.values())),
                          "scope": "Slot weights only, excluding bite rates, special tiles and access gates."},
                         indent=2))


if __name__ == "__main__":
    main()
