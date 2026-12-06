#!/usr/bin/env python3
"""Import the target-native Fairy/mystery battle type icon."""

from __future__ import annotations

import argparse
from pathlib import Path

from import_field_sprite_textures import read_valid_members


TARGET_MEMBER = 236
EXPECTED_SIZE = 187


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path, help="target battle/graphic/pl_batt_obj.narc")
    parser.add_argument("--root", type=Path, default=Path.cwd(), help="repository source root")
    args = parser.parse_args()

    payload = read_valid_members(args.target.read_bytes())[TARGET_MEMBER]
    if payload is None or len(payload) != EXPECTED_SIZE:
        actual = "unavailable" if payload is None else f"{len(payload)} bytes"
        raise SystemExit(
            f"target member {TARGET_MEMBER} is {actual}; expected {EXPECTED_SIZE} bytes"
        )
    output = args.root / "res/graphics/battle/type_icons/mystery.NCGR.lz"
    output.write_bytes(payload)
    print(f"Imported member {TARGET_MEMBER} to {output} ({len(payload)} bytes)")


if __name__ == "__main__":
    main()
