#!/usr/bin/env python3
"""Inspect League defeat flags and saved-state differences."""

import argparse
import json
from pathlib import Path

from compare_save_contents import inspect_contents
from make_league_test_fixture import LEAGUE_ROOMS

# FLAG_DEFEATED_AARON through FLAG_DEFEATED_CYNTHIA in generated/vars_flags.h.
DEFEAT_FLAGS = {"aaron": 176, "bertha": 177, "flint": 178, "lucian": 179, "cynthia": 180}


def verify(leader, first, second):
    a, b = inspect_contents(first), inspect_contents(second)
    flag = DEFEAT_FLAGS[leader]
    defeated = []
    for contents in (a, b):
        flags = bytes.fromhex(contents["flags"])
        defeated.append(bool(flags[flag // 8] & (1 << (flag % 8))))
    matching = [key for key in a if a[key] == b[key]]
    return {"leader": leader, "defeated": defeated, "matching_categories": matching,
            "different_categories": [key for key in a if key not in matching],
            "total_categories": len(a)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("leader", choices=LEAGUE_ROOMS)
    parser.add_argument("build_save", type=Path)
    parser.add_argument("reference_save", type=Path)
    args = parser.parse_args()
    report = verify(args.leader, args.build_save.read_bytes(), args.reference_save.read_bytes())
    print(json.dumps(report, indent=2))
    if not all(report["defeated"]):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
