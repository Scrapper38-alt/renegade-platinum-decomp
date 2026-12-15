#!/usr/bin/env python3
"""Verify item-use alternatives to held-item trade evolutions."""

import argparse
import json
from pathlib import Path

from compare_save_contents import active_block_info, inspect_contents
from make_trade_item_evolution_fixture import CASES


def verify(source, built, reference, case):
    return verify_item(source, built, reference, CASES[case])


def verify_item(source, built, reference, case):
    species, _, item, target, _ = case
    before = inspect_contents(source)
    if not before["party"] or before["party"][0]["species"] != species:
        raise ValueError("Unexpected starting species")
    if [item, 1] not in before["bag"][0]:
        raise ValueError("Missing test item")
    original = active_block_info(source, 0)
    results = []
    for data in (built, reference):
        block = active_block_info(data, 0)
        if (block["save_counter"], block["block_counter"]) == (original["save_counter"], original["block_counter"]):
            raise ValueError("The game did not write a new save")
        result = inspect_contents(data)
        if not result["party"] or result["party"][0]["species"] != target:
            raise ValueError("Unexpected evolved species")
        if any(item_id == item for item_id, _ in result["bag"][0]):
            raise ValueError("Evolution item was not consumed")
        if target not in result["pokedex"]["caught"]:
            raise ValueError("Evolved species was not registered")
        results.append(result)
    differing = [key for key in results[0] if results[0][key] != results[1][key]]
    if differing:
        raise ValueError("Different save categories: " + ", ".join(sorted(differing)))
    return {"matching_categories": len(results[0]), "total_categories": len(results[0]),
            "whole_save_equal": built == reference,
            "different_bytes": sum(a != b for a, b in zip(built, reference))}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "built", "reference"):
        parser.add_argument(name, type=Path)
    parser.add_argument("case", choices=CASES)
    args = parser.parse_args()
    print(json.dumps(verify(*(getattr(args, name).read_bytes() for name in
                              ("source", "built", "reference")), args.case), indent=2))


if __name__ == "__main__":
    main()
