#!/usr/bin/env python3
"""Verify the Jubilife Galactic encounter while reporting battle differences."""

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
    city = 16503 - 16384
    pal_pad = 16502 - 16384
    oreburgh = 16505 - 16384
    checks = {
        "start_city_state_three": start["variables"][city] == 3,
        "city_state_four": all(c["variables"][city] == 4 for c in (built, target)),
        "pal_pad_state_two": all(c["variables"][pal_pad] == 2 for c in (built, target)),
        "oreburgh_state_three": all(c["variables"][oreburgh] == 3 for c in (built, target)),
        "saved_in_jubilife": all(c["location"][0] == 3 for c in (built, target)),
        "grunts_hidden": not flag(start, 412) and all(flag(c, 412) for c in (built, target)),
        "rowan_available_at_lab": flag(start, 408) and all(not flag(c, 408) for c in (built, target)),
        "checksums_valid": all(bool(b := inspect_blocks(data)) and all(x["crc_valid"] for x in b)
                               for data in raw),
    }
    matching = [key for key in built if built[key] == target[key]]
    turns = 16461 - 16384
    print(json.dumps({"checks": checks, "matching_categories": matching,
                      "total_categories": len(built), "full_saves_identical": raw[1] == raw[2],
                      "last_battle_turns_variable": [c["variables"][turns] for c in (built, target)],
                      "party_hp": [c["party"][0]["hp"] for c in (built, target)]}, indent=2))
    if not all(checks.values()):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
