#!/usr/bin/env python3
"""Verify the first to second floor transition in the Galactic building."""
import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import inspect_contents


def verify_floor(initial, build, reference):
    saves = (initial, build, reference)
    contents = [inspect_contents(data) for data in saves]
    locations = [c["location"] for c in contents]
    valid = [bool(blocks := inspect_blocks(data)) and all(b["crc_valid"] for b in blocks)
             for data in saves]
    matching = [key for key in contents[1] if contents[1][key] == contents[2][key]]
    parties = [c["party"] for c in contents[1:]]
    def without_hp(mon):
        return {k: v for k, v in mon.items() if k not in ("hp", "decrypted_party_sha256")}
    party_equal = ([without_hp(m) for m in parties[0]] == [without_hp(m) for m in parties[1]]
                   and all(abs(a["hp"] - b["hp"]) <= 1 for a, b in zip(*parties)))
    passed = (locations[0][0] == 72 and all(loc[0] == 73 for loc in locations[1:])
              and locations[1] == locations[2] and all(valid) and party_equal
              and all(k in matching for k in contents[1] if k != "party"))
    return {"locations": locations, "valid_checksums": valid, "matching_categories": matching,
            "total_categories": len(contents[1]), "party_equal_except_hp": party_equal,
            "hp": [[m["hp"] for m in party] for party in parties], "passed": passed}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("initial", "build", "reference"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    result = verify_floor(*(p.read_bytes() for p in (args.initial, args.build, args.reference)))
    print(json.dumps(result, indent=2))
    if not result["passed"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
