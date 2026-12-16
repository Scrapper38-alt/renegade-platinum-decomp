#!/usr/bin/env python3
"""Check the Oreburgh Gate, city arrival and Roark mine event saves."""

import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import inspect_contents

ROARK_RETURNED = 122
HIDE_CITY_RIVAL = 380
RECEIVED_HM06 = 147
FIRST_GATE_ARRIVAL = 2511
CITY_STATE = 16505 - 16384
HIKER_STATE = 16531 - 16384


def flag(content, index):
    bits = bytes.fromhex(content["flags"])
    return bool(bits[index // 8] & (1 << (index % 8)))


def quantity(content, item):
    return sum(count for pocket in content["bag"] for item_id, count in pocket if item_id == item)


def event_checks(gate, city, mine):
    return {
        "start_in_gate": gate["location"][0] == 258,
        "gate_first_arrival": flag(gate, FIRST_GATE_ARRIVAL),
        "gate_hiker_pending": gate["variables"][HIKER_STATE] == 1,
        "gate_hiker_complete": city["variables"][HIKER_STATE] == 2,
        "hm06_received": flag(city, RECEIVED_HM06) and quantity(city, 425) >= 1,
        "city_arrived": city["location"][0] == 45,
        "city_state_one": city["variables"][CITY_STATE] == 1,
        "oval_stone_received": quantity(city, 110) == quantity(gate, 110) + 1,
        "mine_arrived": mine["location"][0] == 199,
        "roark_returned": not flag(gate, ROARK_RETURNED) and flag(mine, ROARK_RETURNED),
        "city_rival_hidden": flag(mine, HIDE_CITY_RIVAL),
        "water_stone_received": quantity(mine, 84) == quantity(city, 84) + 1,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("gate", "city", "build", "reference"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--event-only", action="store_true")
    args = parser.parse_args()
    raw = [p.read_bytes() for p in (args.gate, args.city, args.build, args.reference)]
    gate, city, built, target = map(inspect_contents, raw)
    checks = {"build": event_checks(gate, city, built), "reference": event_checks(gate, city, target)}
    crc = [bool(blocks := inspect_blocks(data)) and all(b["crc_valid"] for b in blocks) for data in raw]
    matching = [key for key in built if built[key] == target[key]]
    print(json.dumps({"checks": checks, "valid_checksums": crc, "matching_categories": matching,
                      "total_categories": len(built), "byte_identical": raw[2] == raw[3]}, indent=2))
    if not all(crc) or not all(all(c.values()) for c in checks.values()):
        raise SystemExit(1)
    if not args.event_only and (len(matching) != len(built) or raw[2] != raw[3]):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
