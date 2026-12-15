#!/usr/bin/env python3
"""Verify an Eevee stone evolution in two local test saves."""

import argparse
import json
from pathlib import Path

from compare_save_contents import active_block_info, inspect_contents
from make_stone_evolution_fixture import STONE_EVOLUTIONS


def verify(source, built, reference, stone="fire"):
    item, species = STONE_EVOLUTIONS[stone]
    before = inspect_contents(source)
    if not before["party"] or before["party"][0]["species"] != 133:
        raise ValueError("The input must contain Eevee at the first party position")
    if [item, 1] not in before["bag"][0]:
        raise ValueError("The input must contain one selected stone")
    results = [inspect_contents(data) for data in (built, reference)]
    counter = active_block_info(source, 0)
    for data, result in zip((built, reference), results):
        after = active_block_info(data, 0)
        if (after["save_counter"], after["block_counter"]) == (counter["save_counter"], counter["block_counter"]):
            raise ValueError("The game did not write a new save")
        if not result["party"] or result["party"][0]["species"] != species:
            raise ValueError("The first party Pokémon did not reach the expected evolution")
        if any(item_id == item for item_id, _ in result["bag"][0]):
            raise ValueError("The selected stone was not consumed")
        if species not in result["pokedex"]["caught"]:
            raise ValueError("The evolved species is missing from the Pokédex")
    matching = [key for key in results[0] if results[0][key] == results[1][key]]
    if len(matching) != len(results[0]):
        raise ValueError("Different save categories: " + ", ".join(sorted(set(results[0]) - set(matching))))
    return {"matching_categories": len(matching), "total_categories": len(results[0]),
            "species": species, "stone_consumed": True}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "built", "reference"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--stone", choices=STONE_EVOLUTIONS, default="fire")
    args = parser.parse_args()
    print(json.dumps(verify(*(getattr(args, name).read_bytes() for name in
                              ("source", "built", "reference")), stone=args.stone), indent=2))


if __name__ == "__main__":
    main()
