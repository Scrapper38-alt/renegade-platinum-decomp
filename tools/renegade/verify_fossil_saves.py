#!/usr/bin/env python3
"""Verify a single fossil revival in two local test saves."""

import argparse
import json
from pathlib import Path

from compare_save_contents import active_block_info, inspect_contents
from make_fossil_test_fixture import FOSSILS


def verify(source, built, reference, fossil):
    item, species = FOSSILS[fossil]
    before = inspect_contents(source)
    if [item, 1] not in before["bag"][0] or len(before["party"]) >= 6:
        raise ValueError("Expected one fossil and a free party slot")
    counter = active_block_info(source, 0)
    results = []
    for data in (built, reference):
        block = active_block_info(data, 0)
        if (block["save_counter"], block["block_counter"]) == (counter["save_counter"], counter["block_counter"]):
            raise ValueError("The game did not write a new save")
        result = inspect_contents(data)
        if len(result["party"]) != len(before["party"]) + 1:
            raise ValueError("The revived Pokémon was not added to the party")
        mon = result["party"][-1]
        if mon["species"] != species or mon["level"] != 20:
            raise ValueError("Unexpected revived Pokémon or level")
        if any(entry[0] == item for entry in result["bag"][0]):
            raise ValueError("The fossil was not consumed")
        if species not in result["pokedex"]["caught"]:
            raise ValueError("The revived species is missing from the Pokédex")
        results.append(result)
    matching = [key for key in results[0] if results[0][key] == results[1][key]]
    return {"fossil": fossil, "species": species, "revived_in_both": True,
            "matching_categories": matching, "total_categories": len(results[0])}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "built", "reference"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--fossil", choices=FOSSILS, required=True)
    args = parser.parse_args()
    print(json.dumps(verify(*(getattr(args, name).read_bytes() for name in
                              ("source", "built", "reference")), args.fossil), indent=2))


if __name__ == "__main__":
    main()
