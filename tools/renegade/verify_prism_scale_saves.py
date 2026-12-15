#!/usr/bin/env python3
"""Verify a prepared Prism Scale evolution in two local test saves."""

import argparse
import json
from pathlib import Path

from compare_save_contents import active_block_info, inspect_contents
from make_prism_scale_fixture import FEEBAS, MILOTIC, PRISM_SCALE


def verify(source, built, reference):
    before = inspect_contents(source)
    if not before["party"] or before["party"][0]["species"] != FEEBAS:
        raise ValueError("The input must contain Feebas at the first party position")
    if [PRISM_SCALE, 1] not in before["bag"][0]:
        raise ValueError("The input must contain one Prism Scale")
    original = active_block_info(source, 0)
    results = []
    for data in (built, reference):
        block = active_block_info(data, 0)
        if (block["save_counter"], block["block_counter"]) == (original["save_counter"], original["block_counter"]):
            raise ValueError("The game did not write a new save")
        result = inspect_contents(data)
        if not result["party"] or result["party"][0]["species"] != MILOTIC:
            raise ValueError("Feebas did not evolve into Milotic")
        if any(item == PRISM_SCALE for item, _ in result["bag"][0]):
            raise ValueError("Prism Scale was not consumed")
        if MILOTIC not in result["pokedex"]["caught"]:
            raise ValueError("Milotic was not registered")
        results.append(result)
    differing = [key for key in results[0] if results[0][key] != results[1][key]]
    if differing:
        raise ValueError("Different save categories: " + ", ".join(sorted(differing)))
    return {"matching_categories": len(results[0]), "total_categories": len(results[0]),
            "species": MILOTIC, "item_consumed": True,
            "whole_save_equal": built == reference,
            "different_bytes": sum(a != b for a, b in zip(built, reference))}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "built", "reference"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    print(json.dumps(verify(*(getattr(args, name).read_bytes() for name in
                              ("source", "built", "reference"))), indent=2))


if __name__ == "__main__":
    main()
