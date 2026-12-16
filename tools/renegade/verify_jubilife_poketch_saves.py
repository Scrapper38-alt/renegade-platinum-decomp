#!/usr/bin/env python3
"""Verify the Jubilife Pokétch campaign introduction in saved games."""

import argparse
import hashlib
import json
from pathlib import Path

from compare_save_contents import inspect_contents
from verify_jubilife_school_saves import (
    HIDE_CLOWNS, HIDE_POKETCH_PRESIDENT, POKETCH_CAMPAIGN,
    RECEIVED_POKETCH, TALKED_TO_RIVAL,
)


def campaign_checks(before, after):
    def flag(contents, index):
        bits = bytes.fromhex(contents["flags"])
        return bool(bits[index // 8] & (1 << (index % 8)))

    return {
        "start_in_school": before["location"][0] == 29,
        "start_campaign_one": before["variables"][POKETCH_CAMPAIGN] == 1,
        "start_rival_talked": flag(before, TALKED_TO_RIVAL),
        "start_clowns_visible": not flag(before, HIDE_CLOWNS),
        "start_president_visible": not flag(before, HIDE_POKETCH_PRESIDENT),
        "end_in_jubilife": after["location"][0] == 3,
        "campaign_two": after["variables"][POKETCH_CAMPAIGN] == 2,
        "rival_still_talked": flag(after, TALKED_TO_RIVAL),
        "clowns_visible": not flag(after, HIDE_CLOWNS),
        "president_hidden": flag(after, HIDE_POKETCH_PRESIDENT),
        "poketch_received": flag(after, RECEIVED_POKETCH),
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
    checks = {"build": campaign_checks(before, built),
              "reference": campaign_checks(before, target)}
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
