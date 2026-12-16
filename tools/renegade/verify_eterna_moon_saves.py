#!/usr/bin/env python3
"""Verify the Eterna City hidden Moon Stone pickup in paired saved runs."""
import argparse
from collections import Counter
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import inspect_contents
from make_eterna_moon_fixture import MOON_FLAG
from verify_gym_saves import compare_random_variables

MOON_STONE = 81


def flag(contents):
    flags = bytes.fromhex(contents["flags"])
    return bool(flags[MOON_FLAG // 8] & (1 << (MOON_FLAG % 8)))


def bag_counts(contents):
    counts = Counter()
    for pocket in contents["bag"]:
        for item, quantity in pocket:
            counts[item] += quantity
    return counts


def verify(initial, build, reference):
    contents = [inspect_contents(data) for data in (initial, build, reference)]
    before, first, second = contents
    checksums = [bool(blocks := inspect_blocks(data)) and all(b["crc_valid"] for b in blocks)
                 for data in (initial, build, reference)]
    matching = [key for key in first if first[key] == second[key]]
    random, unexpected = compare_random_variables(first["variables"], second["variables"])
    expected = bag_counts(before)
    expected[MOON_STONE] += 1
    bag_ok = all(bag_counts(c) == expected for c in (first, second))
    flags = [flag(c) for c in contents]
    flag_changes = []
    old, new = (bytes.fromhex(c["flags"]) for c in (before, first))
    for i, (a, b) in enumerate(zip(old, new)):
        flag_changes.extend(i * 8 + bit for bit in range(8) if (a ^ b) & (1 << bit))
    passed = (all(checksums) and flags == [False, True, True] and bag_ok
              and flag_changes == [MOON_FLAG] and not unexpected
              and all(key in matching for key in first if key != "variables"))
    return {"passed": passed, "checksums": checksums, "moon_flag": flags, "bag_increment": bag_ok,
            "changed_flags": flag_changes, "matching_categories": matching,
            "total_categories": len(first), "bounded_random_differences": random,
            "unexpected_variable_differences": unexpected}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("initial", "build", "reference"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    result = verify(*(path.read_bytes() for path in (args.initial, args.build, args.reference)))
    print(json.dumps(result, indent=2))
    if not result["passed"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
