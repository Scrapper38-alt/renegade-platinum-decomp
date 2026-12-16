#!/usr/bin/env python3
"""Verify the prepared Roark approach, badge and complete saved results."""

import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import inspect_contents
from verify_gym_saves import verify


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("start", "build", "reference"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    raw = [p.read_bytes() for p in (args.start, args.build, args.reference)]
    start, built, target = map(inspect_contents, raw)

    def flag(content, index):
        bits = bytes.fromhex(content["flags"])
        return bool(bits[index // 8] & (1 << (index % 8)))

    checks = {
        "trainers_initially_undefeated": all(not flag(start, i) for i in (1604, 1605)),
        "trainers_defeated_in_both": all(flag(c, i) for c in (built, target) for i in (1604, 1605)),
        "city_progressed_in_both": all(c["variables"][16505 - 16384] == 2 for c in (built, target)),
        "jubilife_progressed_in_both": all(c["variables"][16503 - 16384] == 3 for c in (built, target)),
        "reference_and_build_byte_equal": raw[1] == raw[2],
        "start_checksum_valid": bool(blocks := inspect_blocks(raw[0])) and all(b["crc_valid"] for b in blocks),
    }
    gym = verify("roark", raw[1], raw[2])
    print(json.dumps({"checks": checks, "gym": gym}, indent=2))
    if not all(checks.values()) or not gym["passed"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
