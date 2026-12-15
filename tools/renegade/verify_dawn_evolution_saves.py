#!/usr/bin/env python3
"""Verify a gender-dependent Dawn Stone test in two local saves."""

import argparse
import json
from pathlib import Path

from compare_save_contents import active_block_info, inspect_contents
from make_dawn_evolution_fixture import DAWN_STONE, SPECIES


def verify(source, built, reference, species, gender):
    before = inspect_contents(source)
    source_species = SPECIES[species][0]
    expected = {("snorunt", "female"): 478, ("kirlia", "male"): 475}.get(
        (species, gender), source_species)
    if not before["party"] or before["party"][0]["species"] != source_species:
        raise ValueError("Unexpected input species")
    if (before["party"][0]["personality"] & 0xff < 127) != (gender == "female"):
        raise ValueError("Unexpected input gender")
    if [DAWN_STONE, 1] not in before["bag"][0]:
        raise ValueError("Input must contain one Dawn Stone")
    results = [inspect_contents(data) for data in (built, reference)]
    counter = active_block_info(source, 0)
    for data, result in zip((built, reference), results):
        after = active_block_info(data, 0)
        if (after["save_counter"], after["block_counter"]) == (counter["save_counter"], counter["block_counter"]):
            raise ValueError("The game did not write a new save")
        if not result["party"] or result["party"][0]["species"] != expected:
            raise ValueError("Unexpected result species")
        has_stone = any(item == DAWN_STONE for item, _ in result["bag"][0])
        if has_stone != (expected == source_species):
            raise ValueError("Unexpected Dawn Stone consumption")
        if expected != source_species and expected not in result["pokedex"]["caught"]:
            raise ValueError("Evolved species is missing from the Pokédex")
    if results[0] != results[1]:
        raise ValueError("Different save categories: " + ", ".join(
            key for key in results[0] if results[0][key] != results[1][key]))
    return {"matching_categories": len(results[0]), "total_categories": len(results[0]),
            "species": expected, "evolved": expected != source_species}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "built", "reference"):
        parser.add_argument(name, type=Path)
    parser.add_argument("species", choices=SPECIES)
    parser.add_argument("gender", choices=("male", "female"))
    args = parser.parse_args()
    print(json.dumps(verify(args.source.read_bytes(), args.built.read_bytes(),
                            args.reference.read_bytes(), args.species, args.gender), indent=2))


if __name__ == "__main__":
    main()
