#!/usr/bin/env python3
"""Verify the saved Oreburgh rival scene after the Roark badge."""

import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import inspect_contents
from verify_oreburgh_mine_saves import flag


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("start", "build", "reference"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    raw = [path.read_bytes() for path in (args.start, args.build, args.reference)]
    start, built, target = map(inspect_contents, raw)
    city_state = 16505 - 16384
    checks = {
        "start_in_gym": start["location"][0] == 47,
        "start_city_state_two": start["variables"][city_state] == 2,
        "city_state_three": all(c["variables"][city_state] == 3 for c in (built, target)),
        "saved_in_city": all(c["location"][0] == 45 for c in (built, target)),
        "rival_scene_position": all(c["location"][2:4] == [261, 751] for c in (built, target)),
        "roark_returned": all(flag(c, 122) for c in (start, built, target)),
        "rival_hidden_after_scene": all(flag(c, 380) for c in (built, target)),
        "checksums_valid": all(bool(b := inspect_blocks(data)) and all(x["crc_valid"] for x in b)
                               for data in raw),
        "full_saves_identical": raw[1] == raw[2],
    }
    matching = [key for key in built if built[key] == target[key]]
    print(json.dumps({"checks": checks, "matching_categories": matching,
                      "total_categories": len(built)}, indent=2))
    if not all(checks.values()):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
