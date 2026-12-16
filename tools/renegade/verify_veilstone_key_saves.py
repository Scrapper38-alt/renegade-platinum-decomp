#!/usr/bin/env python3
"""Verify the saved Veilstone storage-key scene in both ROMs."""
import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import inspect_contents
from make_veilstone_key_fixture import DROPPED, HIDE_GRUNT, HIDE_LOOKER, has_flag
from verify_gym_saves import compare_random_variables


def verify(initial, build, reference):
    contents = [inspect_contents(data) for data in (initial, build, reference)]
    before, first, second = contents
    checksums = [bool(blocks := inspect_blocks(data)) and all(b["crc_valid"] for b in blocks)
                 for data in (initial, build, reference)]
    matching = [key for key in first if first[key] == second[key]]
    random, unexpected = compare_random_variables(first["variables"], second["variables"])
    def state(c):
        return [has_flag(c, flag) for flag in (DROPPED, HIDE_GRUNT, HIDE_LOOKER)]
    flags = [state(c) for c in contents]
    passed = (all(checksums) and flags == [[False, False, True], [True, True, False], [True, True, False]]
              and not unexpected and all(key in matching for key in first if key != "variables"))
    return {"passed": passed, "checksums": checksums, "scene_flags": flags,
            "matching_categories": matching, "total_categories": len(first),
            "bounded_random_differences": random, "unexpected_variable_differences": unexpected}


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
