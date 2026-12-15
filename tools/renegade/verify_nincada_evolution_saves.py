#!/usr/bin/env python3
"""Verify Nincada evolution with or without a spare Poké Ball."""

import argparse
import json
from pathlib import Path

from compare_save_contents import active_block_info, inspect_contents


def verify(source, built, reference, with_ball):
    before = inspect_contents(source)
    if not before["party"] or before["party"][0]["species"] != 290 or len(before["party"]) >= 6:
        raise ValueError("Expected Nincada and a free party slot")
    if [50, 1] not in before["bag"][4]:
        raise ValueError("Expected one Rare Candy")
    if any(item == 4 for item, _ in before["bag"][6]) != with_ball:
        raise ValueError("Unexpected starting Poké Ball count")
    original = active_block_info(source, 0)
    results = []
    for data in (built, reference):
        block = active_block_info(data, 0)
        if (block["save_counter"], block["block_counter"]) == (original["save_counter"], original["block_counter"]):
            raise ValueError("The game did not write a new save")
        result = inspect_contents(data)
        expected = [291, 292] if with_ball else [291]
        if [mon["species"] for mon in result["party"]] != expected:
            raise ValueError("Unexpected evolved party")
        if not set(expected).issubset(result["pokedex"]["caught"]):
            raise ValueError("Missing Pokédex registration")
        if any(item == 50 for item, _ in result["bag"][4]):
            raise ValueError("Rare Candy was not consumed")
        if any(item == 4 for item, _ in result["bag"][6]):
            raise ValueError("Poké Ball was not consumed")
        results.append(result)
    differing = [key for key in results[0] if results[0][key] != results[1][key]]
    if differing:
        raise ValueError("Different save categories: " + ", ".join(sorted(differing)))
    return {"matching_categories": len(results[0]), "total_categories": len(results[0]),
            "with_ball": with_ball, "whole_save_equal": built == reference,
            "different_bytes": sum(a != b for a, b in zip(built, reference))}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "built", "reference"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--without-ball", action="store_true")
    args = parser.parse_args()
    print(json.dumps(verify(*(getattr(args, name).read_bytes() for name in
                              ("source", "built", "reference")), not args.without_ball), indent=2))


if __name__ == "__main__":
    main()
