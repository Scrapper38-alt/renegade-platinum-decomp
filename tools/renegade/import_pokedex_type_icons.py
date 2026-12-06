#!/usr/bin/env python3
"""Import target-native Pokédex type-icon resources from zukan.narc."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

from import_encounters import narc_members


TARGET_MEMBERS = (
    (88, "type_icons_cell.NCER.lz", 305),
    (89, "type_icons_anim.NANR.lz", 251),
    (90, "type_icons.NCGR.lz", 3063),
)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path, help="target resource/eng/zukan/zukan.narc")
    parser.add_argument("--root", type=Path, default=Path.cwd(), help="repository source root")
    args = parser.parse_args()

    members = narc_members(args.target.read_bytes())
    destination = args.root / "res/graphics/pokedex/target_native"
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
