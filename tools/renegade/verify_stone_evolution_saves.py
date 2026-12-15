#!/usr/bin/env python3
"""Verify the Fire Stone evolution results in two local test saves."""

import argparse
import json
from pathlib import Path

from compare_save_contents import active_block_info, inspect_contents


def verify(source, built, reference):
    before = inspect_contents(source)
    if not before["party"] or before["party"][0]["species"] != 133:
        raise ValueError("The input must contain Eevee at the first party position")
    if [82, 1] not in before["bag"][0]:
        raise ValueError("The input must contain one Fire Stone")
    results = [inspect_contents(data) for data in (built, reference)]
    counter = active_block_info(source, 0)
    for data, result in zip((built, reference), results):
        after = active_block_info(data, 0)
        if (after["save_counter"], after["block_counter"]) == (counter["save_counter"], counter["block_counter"]):
            raise ValueError("The game did not write a new save")
        if not result["party"] or result["party"][0]["species"] != 136:
            raise ValueError("The first party Pokémon did not evolve into Flareon")
        if any(item == 82 for item, _ in result["bag"][0]):
            raise ValueError("The Fire Stone was not consumed")
        if 136 not in result["pokedex"]["caught"]:
            raise ValueError("Flareon is missing from the Pokédex")
    matching = [key for key in results[0] if results[0][key] == results[1][key]]
    if len(matching) != len(results[0]):
        raise ValueError("Different save categories: " + ", ".join(sorted(set(results[0]) - set(matching))))
    return {"matching_categories": len(matching), "total_categories": len(results[0]),
            "species": 136, "fire_stone_consumed": True}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "built", "reference"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    print(json.dumps(verify(*(getattr(args, name).read_bytes() for name in
                              ("source", "built", "reference"))), indent=2))


if __name__ == "__main__":
    main()
