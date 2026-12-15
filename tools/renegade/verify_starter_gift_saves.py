#!/usr/bin/env python3
"""Verify Rowan's starter gifts in two emulator saves."""

import argparse
import json
from pathlib import Path

from compare_save_contents import active_block_info, inspect_contents
from make_starter_gift_fixture import (
    STARTERS, PLAYER_STARTER_VAR, GIFT_INTRO_FLAG, GIFT_FINISHED_FLAG, FIRST_GIFT_FLAG,
)


def flag_set(contents, flag):
    flags = bytes.fromhex(contents["flags"])
    return bool(flags[flag // 8] & (1 << (flag % 8)))


def verify(source, built, reference, starter):
    before = inspect_contents(source)
    if before["variables"][PLAYER_STARTER_VAR - 16384] != STARTERS[starter]:
        raise ValueError("Unexpected starter variable")
    count = len(before["party"])
    if not 1 <= count <= 6 or flag_set(before, FIRST_GIFT_FLAG):
        raise ValueError("Expected a fresh gift fixture")
    order = {"turtwig": (390, 393), "chimchar": (387, 393), "piplup": (387, 390)}[starter]
    gifts = order[:6 - count]
    original = active_block_info(source, 0)
    results = []
    for data in (built, reference):
        block = active_block_info(data, 0)
        if (block["save_counter"], block["block_counter"]) == (original["save_counter"], original["block_counter"]):
            raise ValueError("The game did not write a new save")
        result = inspect_contents(data)
        party = result["party"]
        if party[:count] != before["party"]:
            raise ValueError("Original party changed")
        if [mon["species"] for mon in party[count:]] != list(gifts):
            raise ValueError("Unexpected gifts")
        if any(mon["level"] != 5 for mon in party[count:]):
            raise ValueError("Unexpected gift level")
        if not set(gifts).issubset(result["pokedex"]["caught"]):
            raise ValueError("Missing gift Pokédex registration")
        if not flag_set(result, GIFT_INTRO_FLAG):
            raise ValueError("Missing introduction flag")
        if flag_set(result, FIRST_GIFT_FLAG) != (count < 6):
            raise ValueError("Unexpected first gift flag")
        if flag_set(result, GIFT_FINISHED_FLAG) != (count <= 4):
            raise ValueError("Unexpected completion flag")
        results.append(result)
    # Gift personalities are random. The two hashes also include data affected
    # by personality and block ordering, so compare the decoded fields here.
    ignored = {"personality", "decrypted_box_sha256", "decrypted_party_sha256"}
    for result in results:
        result["party"] = [
            {key: value for key, value in mon.items() if index < count or key not in ignored}
            for index, mon in enumerate(result["party"])
        ]
    differences = [key for key in results[0] if results[0][key] != results[1][key]]
    if differences:
        raise ValueError("Different save categories: " + ", ".join(sorted(differences)))
    return {"starter": starter, "initial_party_count": count, "gifts": list(gifts),
            "matching_categories": len(results[0]), "total_categories": len(results[0]),
            "random_gift_fields_excluded": sorted(ignored), "whole_save_equal": built == reference}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "built", "reference"):
        parser.add_argument(name, type=Path)
    parser.add_argument("starter", choices=STARTERS)
    args = parser.parse_args()
    print(json.dumps(verify(*(getattr(args, name).read_bytes() for name in
                              ("source", "built", "reference")), args.starter), indent=2))


if __name__ == "__main__":
    main()
