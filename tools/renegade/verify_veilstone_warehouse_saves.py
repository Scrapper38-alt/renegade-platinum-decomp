#!/usr/bin/env python3
"""Check the saved result of the Veilstone warehouse guard encounter."""
import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import inspect_contents
from make_veilstone_warehouse_fixture import GUARDS_STATE
from verify_gym_saves import compare_random_variables


def verify(initial, build, reference):
    contents = [inspect_contents(data) for data in (initial, build, reference)]
    before, first, second = contents
    checksums = [bool(blocks := inspect_blocks(data)) and all(b["crc_valid"] for b in blocks)
                 for data in (initial, build, reference)]
    matching = [key for key in first if first[key] == second[key]]
    random, unexpected = compare_random_variables(first["variables"], second["variables"])
    gate_active = all(c["variables"][GUARDS_STATE] == 0 for c in contents)
    pushed_back = (before["location"] == [132, -1, 697, 597, 0]
                   and first["location"] == second["location"] == [132, -1, 696, 596, 2])
    flags_unchanged = all(c["flags"] == before["flags"] for c in (first, second))
    passed = (all(checksums) and gate_active and pushed_back and flags_unchanged
              and not unexpected and all(key in matching for key in first if key != "variables"))
    return {"passed": passed, "checksums": checksums, "gate_active": gate_active,
            "pushed_back": pushed_back, "flags_unchanged": flags_unchanged,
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
