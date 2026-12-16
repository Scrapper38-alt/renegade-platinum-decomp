#!/usr/bin/env python3
"""Verify the paired Eterna Galactic building run from 1F to 3F."""
import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import inspect_contents

TRAINER_FLAGS = (1770, 1781, 1782)
# Daily random level and resort visitor message can differ between runs.
RANDOM_VARIABLES = {16449, 16474}


def verify_story(initial, build, reference):
    saves = (initial, build, reference)
    contents = [inspect_contents(data) for data in saves]
    valid = [bool(blocks := inspect_blocks(data)) and all(b["crc_valid"] for b in blocks)
             for data in saves]
    maps = [c["location"][0] for c in contents]
    flags = [bytes.fromhex(c["flags"]) for c in contents]
    defeated = [[bool(f[n // 8] & (1 << (n % 8))) for n in TRAINER_FLAGS] for f in flags]
    matching = [k for k in contents[1] if contents[1][k] == contents[2][k]]
    variable_diffs = [16384 + i for i, (a, b) in enumerate(
        zip(contents[1]["variables"], contents[2]["variables"])) if a != b]
    passed = (all(valid) and maps == [72, 74, 74]
              and defeated == [[False] * 3, [True] * 3, [True] * 3]
              and all(k in matching for k in contents[1] if k != "variables")
              and set(variable_diffs) <= RANDOM_VARIABLES)
    return {"maps": maps, "valid_checksums": valid, "trainer_flags": defeated,
            "matching_categories": matching, "variable_differences": variable_diffs,
            "passed": passed}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("initial", "build", "reference"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    result = verify_story(*(p.read_bytes() for p in (args.initial, args.build, args.reference)))
    print(json.dumps(result, indent=2))
    if not result["passed"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
