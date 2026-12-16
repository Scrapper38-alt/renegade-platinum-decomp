#!/usr/bin/env python3
"""Verify the Route 203 rival reward and report all saved-content differences."""

import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_bytes import describe as describe_raw_differences
from compare_save_contents import inspect_contents

# US Platinum generated constants for this reconstruction.
RIVAL_STATE = 16520 - 16384
HIDE_RIVAL = 379
EXP_SHARE = 216


def event_checks(before, after):
    def hidden(content):
        flags = bytes.fromhex(content["flags"])
        return bool(flags[HIDE_RIVAL // 8] & (1 << (HIDE_RIVAL % 8)))

    def quantity(content):
        return sum(qty for pocket in content["bag"]
                   for item, qty in pocket if item == EXP_SHARE)

    return {
        "start_in_jubilife": before["location"][0] == 3,
        "start_rival_state_zero": before["variables"][RIVAL_STATE] == 0,
        "start_rival_visible": not hidden(before),
        "end_on_route203": after["location"][0] == 344,
        "rival_state_one": after["variables"][RIVAL_STATE] == 1,
        "rival_hidden": hidden(after),
        "exp_share_received": quantity(after) == quantity(before) + 1,
        "party_not_fainted": bool(after["party"]) and all(p["hp"] > 0 for p in after["party"]),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("start", type=Path)
    parser.add_argument("build", type=Path)
    parser.add_argument("reference", type=Path)
    parser.add_argument("--event-only", action="store_true",
                        help="Allow differing saved contents while reporting them")
    args = parser.parse_args()
    raw = [path.read_bytes() for path in (args.start, args.build, args.reference)]
    before, built, target = map(inspect_contents, raw)
    checks = {"build": event_checks(before, built), "reference": event_checks(before, target)}
    crc = [bool(blocks := inspect_blocks(data)) and all(b["crc_valid"] for b in blocks)
           for data in raw]
    matching = [key for key in built if built[key] == target[key]]
    differences = {}
    if "party" not in matching:
        differences["party_fields"] = [
            [key for key in a if a[key] != b[key]]
            for a, b in zip(built["party"], target["party"])
        ]
        differences["party_pp"] = [[p["pp"] for p in c["party"]] for c in (built, target)]
    if "variables" not in matching:
        differences["variables"] = [
            {"id": hex(16384 + i), "build": a, "reference": b}
            for i, (a, b) in enumerate(zip(built["variables"], target["variables"])) if a != b
        ]
    print(json.dumps({"checks": checks, "valid_checksums": crc,
                      "matching_categories": matching, "total_categories": len(built),
                      "differences": differences, "byte_identical": raw[1] == raw[2],
                      "raw_differences": describe_raw_differences(raw[1], raw[2])}, indent=2))
    if not all(crc) or not all(all(c.values()) for c in checks.values()):
        raise SystemExit(1)
    if not args.event_only and (len(matching) != len(built) or raw[1] != raw[2]):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
