#!/usr/bin/env python3
"""Verify the Budew friendship threshold in two local test saves."""

import argparse
import json
from pathlib import Path

from compare_save_contents import active_block_info, inspect_contents


def verify(source, built, reference):
    before = inspect_contents(source)
    if not before["party"] or before["party"][0]["species"] != 406:
        raise ValueError("Input must contain Budew in the first party position")
    friendship = before["party"][0]["friendship"]
    if friendship not in (217, 218):
        raise ValueError("This test expects an initial friendship of 217 or 218")
    expected = 315 if friendship == 218 else 406
    results = [inspect_contents(data) for data in (built, reference)]
    counter = active_block_info(source, 0)
    for data, result in zip((built, reference), results):
        after = active_block_info(data, 0)
        if (after["save_counter"], after["block_counter"]) == (counter["save_counter"], counter["block_counter"]):
            raise ValueError("The game did not write a new save")
        mon = result["party"][0]
        if (mon["species"], mon["level"], mon["friendship"]) != (expected, 18, friendship + 2):
            raise ValueError("Unexpected Budew evolution result")
        if expected == 315 and 315 not in result["pokedex"]["caught"]:
            raise ValueError("Roselia is missing from the Pokédex")
    if results[0] != results[1]:
        raise ValueError("Different save categories: " + ", ".join(
            key for key in results[0] if results[0][key] != results[1][key]))
    return {"matching_categories": len(results[0]), "total_categories": len(results[0]),
            "species": expected, "friendship": friendship + 2}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "built", "reference"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    print(json.dumps(verify(args.source.read_bytes(), args.built.read_bytes(),
                            args.reference.read_bytes()), indent=2))


if __name__ == "__main__":
    main()
