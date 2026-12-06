#!/usr/bin/env python3
"""Import the target-native Shadow Force battle particle."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

from import_encounters import narc_members


TARGET_MEMBER = 484
EXPECTED_SIZE = 6204


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path, help="target waza_particle.narc")
    parser.add_argument("--root", type=Path, default=Path.cwd(), help="repository source root")
    args = parser.parse_args()

    payload = narc_members(args.target.read_bytes())[TARGET_MEMBER]
    if len(payload) != EXPECTED_SIZE:
        raise SystemExit(
            f"target member {TARGET_MEMBER} is {len(payload)} bytes; expected {EXPECTED_SIZE}"
        )
    destination = args.root / "res/graphics/battle/particles/target_native"
    destination.mkdir(parents=True, exist_ok=True)
    output = destination / "shadow_force.spa"
    output.write_bytes(payload)
    print(f"Imported member {TARGET_MEMBER} to {output} ({len(payload)} bytes)")


if __name__ == "__main__":
    sys.exit(main())
