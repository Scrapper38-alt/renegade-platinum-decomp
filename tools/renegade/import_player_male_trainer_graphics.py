#!/usr/bin/env python3
"""Import target-native male player trainer graphics from trfgra.narc."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

from import_encounters import narc_members


TARGET_MEMBERS = (
    (475, "front.NCGR", 3248),
    (476, "front.NCLR", 552),
    (477, "front_cell.NCER", 151),
)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path, help="target poketool/trgra/trfgra.narc")
    parser.add_argument(
        "--root", type=Path, default=Path.cwd(), help="repository source root"
    )
    args = parser.parse_args()

    members = narc_members(args.target.read_bytes())
    if len(members) <= max(index for index, _, _ in TARGET_MEMBERS):
        raise SystemExit("target trainer graphics archive has too few members")

    destination = args.root / "res/trainers/classes/dp_player_male"
    for index, filename, expected_size in TARGET_MEMBERS:
        payload = members[index]
        if len(payload) != expected_size:
            raise SystemExit(
                f"target member {index} ({filename}) is {len(payload)} bytes; "
                f"expected {expected_size}"
            )
        (destination / filename).write_bytes(payload)
        print(f"Imported member {index} to {destination / filename} ({len(payload)} bytes)")


if __name__ == "__main__":
    sys.exit(main())
