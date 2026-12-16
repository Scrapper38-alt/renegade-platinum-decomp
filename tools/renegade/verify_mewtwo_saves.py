#!/usr/bin/env python3
"""Verify the prepared Mewtwo capture and portal state in two cartridge saves."""

import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import active_block_info, inspect_contents
from make_mewtwo_test_fixture import MAP_LOCAL_REMOVE, ODD_INVITATION, PORTAL_HIDDEN
from make_hooh_test_fixture import MASTER_BALL


def verify(build, reference):
    contents = []
    results = []
    for save in (build, reference):
        blocks = inspect_blocks(save)
        if {b["block_id"] for b in blocks if b["crc_valid"]} != {0, 1}:
            raise ValueError("Missing valid save blocks")
        c = inspect_contents(save)
        contents.append(c)
        flags = bytes.fromhex(c["flags"])

        def flag(number):
            return bool(flags[number // 8] & (1 << (number % 8)))

        mewtwo = [mon for mon in c["party"] if mon["species"] == 150]
        results.append({
            "level_70_in_party": len(mewtwo) == 1 and mewtwo[0]["level"] == 70,
            "caught": 150 in c["pokedex"]["caught"],
            "portal_hidden": flag(PORTAL_HIDDEN),
            "temporary_flag_cleared": not flag(MAP_LOCAL_REMOVE),
            "invitation_retained": any(i == ODD_INVITATION and n for i, n in c["bag"][1]),
            "master_ball_used": not any(i == MASTER_BALL and n for i, n in c["bag"][6]),
        })
    a, b = contents
    return {"build": results[0], "reference": results[1],
            "matching_categories": [key for key in a if a[key] == b[key]],
            "total_categories": len(a)}


def verify_without_invitation(initial, build, reference):
    results = []
    initial_counter = active_block_info(initial, 0)["block_counter"]
    for save in (build, reference):
        blocks = inspect_blocks(save)
        if {b["block_id"] for b in blocks if b["crc_valid"]} != {0, 1}:
            raise ValueError("Missing valid save blocks")
        c = inspect_contents(save)
        flags = bytes.fromhex(c["flags"])
        results.append({
            "saved_again": active_block_info(save, 0)["block_counter"] > initial_counter,
            "no_mewtwo_in_party": not any(mon["species"] == 150 for mon in c["party"]),
            "not_caught": 150 not in c["pokedex"]["caught"],
            "portal_visible": not flags[PORTAL_HIDDEN // 8] & (1 << (PORTAL_HIDDEN % 8)),
            "no_invitation": not any(i == ODD_INVITATION and n for i, n in c["bag"][1]),
            "master_ball_retained": any(i == MASTER_BALL and n for i, n in c["bag"][6]),
        })
    return {"build": results[0], "reference": results[1]}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build_save", type=Path)
    parser.add_argument("reference_save", type=Path)
    parser.add_argument("--without-invitation", type=Path, metavar="INITIAL_SAVE",
                        help="verify the no-invitation branch against its initial save")
    args = parser.parse_args()
    saves = (args.build_save.read_bytes(), args.reference_save.read_bytes())
    report = (verify_without_invitation(args.without_invitation.read_bytes(), *saves)
              if args.without_invitation else verify(*saves))
    print(json.dumps(report, indent=2))
    if not all(report["build"].values()) or not all(report["reference"].values()):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
