#!/usr/bin/env python3
"""Check selected land encounter candidates against the engine's slot replacements."""
import argparse
import json
from pathlib import Path

# GetGroundEncounterSlot uses thresholds 20,40,50,60,70,80,85,90,94,98,99,100.
LAND_WEIGHTS = (20, 20, 10, 10, 10, 10, 5, 5, 4, 4, 1, 1)
RADAR_SLOTS = (4, 5, 10, 11)


def land_profile(data, species, condition):
    if data.get("land_rate", 0) <= 0:
        raise ValueError("Land encounters disabled")
    base = [slot["species"] for slot in data["land_encounters"]]
    if len(base) != 12:
        raise ValueError("Expected 12 land slots")
    if condition in ("day", "night"):
        replacement = data[condition]
        if len(replacement) != 2:
            raise ValueError("Expected two timed slots")
        base[2:4] = replacement
    elif condition == "radar":
        replacement = data["radar"]
        if len(replacement) != 4:
            raise ValueError("Expected four radar slots")
        # Only count slots replaced in a vigorous radar patch.
        return sum(LAND_WEIGHTS[i] for i, name in zip(RADAR_SLOTS, replacement)
                   if name == species)
    elif condition != "land_encounters":
        raise ValueError("Unknown land condition")
    return sum(weight for name, weight in zip(base, LAND_WEIGHTS) if name == species)


def audit(root, candidates):
    results = {}
    for species, entry in candidates.items():
        condition = entry.get("condition")
        if entry.get("method") != "wild" or condition not in ("land_encounters", "day", "night", "radar"):
            continue
        data = json.loads((root / entry["source"]).read_text())
        weight = land_profile(data, species, condition)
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
        from collections import Counter
        print(json.dumps({"selected_species": len(result),
                          "conditions": dict(Counter(x["condition"] for x in result.values())),
                          "scope": "Slot weights only, excluding encounter rate, other overrides and access gates."},
                         indent=2))


if __name__ == "__main__":
    main()
