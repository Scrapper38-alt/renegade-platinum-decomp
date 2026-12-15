#!/usr/bin/env python3
"""Verify the Cut gift and compare saved state with the reference."""
import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import inspect_contents
from make_eterna_cut_fixture import ETERNA_CITY_STATE


def verify_cut(initial, build, reference):
    saves = (initial, build, reference)
    contents = [inspect_contents(data) for data in saves]
    states = [c["variables"][ETERNA_CITY_STATE - 16384] for c in contents]
    quantities = [sum(n for pocket in c["bag"] for item, n in pocket if item == 420)
                  for c in contents]
    matching = [key for key in contents[1] if contents[1][key] == contents[2][key]]
    valid = [bool(blocks := inspect_blocks(data)) and all(b["crc_valid"] for b in blocks)
             for data in saves]
    # Walking can change friendship independently of the gift event.
    def without_friendship(mon):
        return {k: v for k, v in mon.items() if k not in ("friendship", "decrypted_box_sha256")}
    parties = [c["party"] for c in contents[1:]]
    party_equal_except_friendship = (
        [without_friendship(m) for m in parties[0]] == [without_friendship(m) for m in parties[1]]
    )
    passed = (states == [1, 2, 2] and quantities == [0, 1, 1] and all(valid)
              and all(key in matching for key in contents[1] if key != "party")
              and party_equal_except_friendship)
    return {"city_states": states, "cut_quantities": quantities, "valid_checksums": valid,
            "matching_categories": matching, "total_categories": len(contents[1]),
            "party_equal_except_friendship": party_equal_except_friendship,
            "friendship": [[m["friendship"] for m in party] for party in parties], "passed": passed}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("initial", "build", "reference"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    result = verify_cut(*(p.read_bytes() for p in (args.initial, args.build, args.reference)))
    print(json.dumps(result, indent=2))
    if not result["passed"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
