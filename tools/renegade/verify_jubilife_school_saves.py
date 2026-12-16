#!/usr/bin/env python3
"""Check the school rival event in two saves against its native script."""

import argparse
import hashlib
import json
from pathlib import Path

from compare_save_contents import inspect_contents

# US Platinum IDs from generated/vars_flags.h and generated/items.h.
TALKED_TO_RIVAL = 241
HIDE_SCHOOL_RIVAL = 500
HIDE_CLOWNS = 501
HIDE_POKETCH_PRESIDENT = 502
RECEIVED_POKETCH = 243
POKETCH_CAMPAIGN = 16615 - 16384
PARCEL = 459
TOWN_MAP = 442


def event_checks(before, after):
    def flag(contents, index):
        bits = bytes.fromhex(contents["flags"])
        return bool(bits[index // 8] & (1 << (index % 8)))

    def quantity(contents, item):
        return sum(count for pocket in contents["bag"]
                   for item_id, count in pocket if item_id == item)

    return {
        "start_in_jubilife": before["location"][0] == 3,
        "start_campaign_zero": before["variables"][POKETCH_CAMPAIGN] == 0,
        "start_rival_not_talked": not flag(before, TALKED_TO_RIVAL),
        "start_has_parcel": quantity(before, PARCEL) >= 1,
        "end_in_school": after["location"][0] == 29,
        "campaign_started": after["variables"][POKETCH_CAMPAIGN] == 1,
        "rival_talked": flag(after, TALKED_TO_RIVAL),
        "rival_hidden": flag(after, HIDE_SCHOOL_RIVAL),
        "clowns_visible": not flag(after, HIDE_CLOWNS),
        "president_visible": not flag(after, HIDE_POKETCH_PRESIDENT),
        "poketch_not_received": not flag(after, RECEIVED_POKETCH),
        "parcel_removed": quantity(after, PARCEL) == quantity(before, PARCEL) - 1,
        "town_map_received": quantity(after, TOWN_MAP) == quantity(before, TOWN_MAP) + 1,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("start", type=Path)
    parser.add_argument("build", type=Path)
    parser.add_argument("reference", type=Path)
    args = parser.parse_args()
    start, build, reference = (path.read_bytes()
                               for path in (args.start, args.build, args.reference))
    before, built, target = map(inspect_contents, (start, build, reference))
    checks = {"build": event_checks(before, built),
              "reference": event_checks(before, target)}
    matching = [key for key in built if built[key] == target[key]]
    report = {"checks": checks, "matching_categories": matching,
              "total_categories": len(built), "byte_identical": build == reference,
              "build_sha256": hashlib.sha256(build).hexdigest(),
              "reference_sha256": hashlib.sha256(reference).hexdigest()}
    print(json.dumps(report, indent=2))
    if not all(all(result.values()) for result in checks.values()) or len(matching) != len(built):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
