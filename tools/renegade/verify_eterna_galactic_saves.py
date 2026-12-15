#!/usr/bin/env python3
"""Verify the Eterna Galactic entrance battle and building entry."""
import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import inspect_contents

GRUNT_CLEARED = 0x0a28
GALACTIC_BUILDING_1F = 72


def verify_galactic(initial, build, reference):
    saves = (initial, build, reference)
    contents = [inspect_contents(data) for data in saves]
    flags = [bytes.fromhex(c["flags"]) for c in contents]
    cleared = [bool(f[GRUNT_CLEARED // 8] & (1 << (GRUNT_CLEARED % 8))) for f in flags]
    maps = [c["location"][0] for c in contents]
    valid = [bool(blocks := inspect_blocks(data)) and all(b["crc_valid"] for b in blocks)
             for data in saves]
    matching = [key for key in contents[1] if contents[1][key] == contents[2][key]]

    def without_friendship(mon):
        return {k: v for k, v in mon.items() if k not in ("friendship", "decrypted_box_sha256")}

    parties = [c["party"] for c in contents[1:]]
    party_equal = ([without_friendship(m) for m in parties[0]] ==
                   [without_friendship(m) for m in parties[1]])
    passed = (cleared == [False, True, True] and maps[1:] == [GALACTIC_BUILDING_1F] * 2
              and all(valid) and all(k in matching for k in contents[1] if k != "party") and party_equal)
    return {"grunt_cleared": cleared, "maps": maps, "valid_checksums": valid,
            "matching_categories": matching, "total_categories": len(contents[1]),
            "party_equal_except_friendship": party_equal,
            "friendship": [[m["friendship"] for m in party] for party in parties], "passed": passed}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("initial", "build", "reference"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    result = verify_galactic(*(p.read_bytes() for p in (args.initial, args.build, args.reference)))
    print(json.dumps(result, indent=2))
    if not result["passed"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
