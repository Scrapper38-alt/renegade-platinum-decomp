#!/usr/bin/env python3
"""Verify the Ho-Oh capture and compare two local cartridge saves."""

import argparse
import json
from pathlib import Path

from compare_save_contents import inspect_contents
from make_hooh_test_fixture import MASTER_BALL, PORTAL_HIDDEN_FLAG, RAINBOW_WING


def verify(first, second):
    a, b = inspect_contents(first), inspect_contents(second)
    checks = []
    for contents in (a, b):
        flags = bytes.fromhex(contents["flags"])
        bag = contents["bag"]
        checks.append({
            "portal_hidden": bool(flags[PORTAL_HIDDEN_FLAG // 8] & (1 << (PORTAL_HIDDEN_FLAG % 8))),
            "hooh_in_party": any(mon["species"] == 250 for mon in contents["party"]),
            "hooh_caught": 250 in contents["pokedex"]["caught"],
            "wing_retained": any(item == RAINBOW_WING and count > 0 for item, count in bag[1]),
            "master_ball_used": not any(item == MASTER_BALL and count > 0 for item, count in bag[6]),
        })
    return {"build": checks[0], "reference": checks[1],
            "matching_categories": [key for key in a if a[key] == b[key]],
            "different_categories": [key for key in a if a[key] != b[key]],
            "total_categories": len(a)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build_save", type=Path)
    parser.add_argument("reference_save", type=Path)
    args = parser.parse_args()
    report = verify(args.build_save.read_bytes(), args.reference_save.read_bytes())
    print(json.dumps(report, indent=2))
    if not all(report["build"].values()) or not all(report["reference"].values()):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
