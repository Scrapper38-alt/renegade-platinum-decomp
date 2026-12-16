#!/usr/bin/env python3
"""Verify the prepared Turnback Cave capture in two cartridge saves."""
import argparse
import json
from pathlib import Path

from compare_save_contents import inspect_contents
from check_save_blocks import inspect_blocks
from make_giratina_test_fixture import GIRATINA_CAUGHT, GIRATINA_HIDDEN, MAP_LOCAL_REMOVE
from make_hooh_test_fixture import MASTER_BALL


def verify(first, second):
    for save in (first, second):
        blocks = inspect_blocks(save)
        if {block["block_id"] for block in blocks if block["crc_valid"]} != {0, 1}:
            raise ValueError("Missing valid save blocks")
    contents = [inspect_contents(save) for save in (first, second)]
    checks = []
    for c in contents:
        flags = bytes.fromhex(c["flags"])

        def flag(number):
            return bool(flags[number // 8] & (1 << (number % 8)))

        checks.append({
            "giratina_in_party": any(mon["species"] == 487 for mon in c["party"]),
            "giratina_caught": 487 in c["pokedex"]["caught"],
            "caught_flag": flag(GIRATINA_CAUGHT),
            "hidden_flag": flag(GIRATINA_HIDDEN),
            "temporary_flag_cleared": not flag(MAP_LOCAL_REMOVE),
            "master_ball_used": not any(item == MASTER_BALL and count for item, count in c["bag"][6]),
        })
    a, b = contents
    return {"build": checks[0], "reference": checks[1],
            "matching_categories": [key for key in a if a[key] == b[key]],
            "different_categories": [key for key in a if a[key] != b[key]]}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build_save", type=Path)
    parser.add_argument("reference_save", type=Path)
    args = parser.parse_args()
    report = verify(args.build_save.read_bytes(), args.reference_save.read_bytes())
    print(json.dumps(report, indent=2))
    if not all(report["build"].values()) or not all(report["reference"].values()) or report["different_categories"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
