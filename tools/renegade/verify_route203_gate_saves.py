#!/usr/bin/env python3
"""Check the Route 203 trainer approach and arrival at Oreburgh Gate."""

import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import inspect_contents

# TRAINER_DEFEATED_FLAGS_START + trainer IDs 322, 323 and 356.
TRAINER_FLAGS = (1682, 1683, 1716)


def checks(before, after):
    def defeated(content, index):
        bits = bytes.fromhex(content["flags"])
        return bool(bits[index // 8] & (1 << (index % 8)))

    return {
        "start_on_route203": before["location"][0] == 344,
        "trainers_not_yet_defeated": not any(defeated(before, i) for i in TRAINER_FLAGS),
        "entered_oreburgh_gate": after["location"][0] == 258,
        "three_trainers_defeated": all(defeated(after, i) for i in TRAINER_FLAGS),
        "party_not_fainted": bool(after["party"]) and all(p["hp"] > 0 for p in after["party"]),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("start", type=Path)
    parser.add_argument("build", type=Path)
    parser.add_argument("reference", type=Path)
    parser.add_argument("--event-only", action="store_true")
    args = parser.parse_args()
    raw = [path.read_bytes() for path in (args.start, args.build, args.reference)]
    before, built, target = map(inspect_contents, raw)
    results = {"build": checks(before, built), "reference": checks(before, target)}
    crc = [bool(blocks := inspect_blocks(data)) and all(b["crc_valid"] for b in blocks)
           for data in raw]
    matching = [key for key in built if built[key] == target[key]]
    party = [[{"species": p["species"], "hp": p["hp"], "pp": p["pp"]}
              for p in c["party"]] for c in (built, target)]
    print(json.dumps({"checks": results, "valid_checksums": crc,
                      "matching_categories": matching, "total_categories": len(built),
                      "party": party, "byte_identical": raw[1] == raw[2]}, indent=2))
    if not all(crc) or not all(all(c.values()) for c in results.values()):
        raise SystemExit(1)
    if not args.event_only and (len(matching) != len(built) or raw[1] != raw[2]):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
