#!/usr/bin/env python3
"""Verify Jupiter's defeat and the Eterna Galactic departure in paired saves."""
import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import inspect_contents
from verify_eterna_story_saves import RANDOM_VARIABLES

# Expected values after the departure script in the 4F map.
DEPARTURE_FLAGS = {129: True, 402: False, 450: True, 509: True,
                   510: False, 511: True, 512: False, 2439: True}


def verify_jupiter(initial, build, reference):
    saves = (initial, build, reference)
    contents = [inspect_contents(data) for data in saves]
    valid = [bool(blocks := inspect_blocks(data)) and all(b["crc_valid"] for b in blocks)
             for data in saves]
    states = [c["variables"][16506 - 16384] for c in contents]
    maps = [c["location"][0] for c in contents]
    flags = [bytes.fromhex(c["flags"]) for c in contents]
    departure = [all(bool(f[n // 8] & (1 << (n % 8))) == value
                     for n, value in DEPARTURE_FLAGS.items()) for f in flags]
    matching = [k for k in contents[1] if contents[1][k] == contents[2][k]]
    variable_diffs = [16384 + i for i, (a, b) in enumerate(
        zip(contents[1]["variables"], contents[2]["variables"])) if a != b]
    passed = (all(valid) and maps == [75, 75, 75] and states == [2, 3, 3]
              and departure == [False, True, True]
              and all(k in matching for k in contents[1] if k != "variables")
              and set(variable_diffs) <= RANDOM_VARIABLES)
    return {"maps": maps, "eterna_city_states": states, "valid_checksums": valid,
            "departure_flags_match": departure, "matching_categories": matching,
            "variable_differences": variable_diffs, "passed": passed}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("initial", "build", "reference"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    result = verify_jupiter(*(p.read_bytes() for p in (args.initial, args.build, args.reference)))
    print(json.dumps(result, indent=2))
    if not result["passed"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
