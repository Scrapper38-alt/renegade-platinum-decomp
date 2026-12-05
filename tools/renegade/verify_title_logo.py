#!/usr/bin/env python3
"""Verify native title-logo palette and tile pixels against the target NARC."""

from __future__ import annotations

import argparse
from pathlib import Path

from import_encounters import narc_members


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("target", type=Path, help="target demo/title/titledemo.narc")
    ap.add_argument("rebuilt", type=Path, help="rebuilt titledemo.narc")
    args = ap.parse_args()
    target = narc_members(args.target.read_bytes())
    rebuilt = narc_members(args.rebuilt.read_bytes())
    if len(target) != len(rebuilt):
        raise SystemExit(f"member count differs: target={len(target)} rebuilt={len(rebuilt)}")
    palette_index, image_index = 11, 12
    if target[palette_index] != rebuilt[palette_index]:
        raise SystemExit("logo palette differs from target NCLR member 11")

    left, right = target[image_index], rebuilt[image_index]
    if len(left) != len(right) or left[0x1C:] != right[0x1C:]:
        raise SystemExit("logo tile pixel payload differs from target NCGR member 12")
    header_diffs = [i for i, (a, b) in enumerate(zip(left[:0x1C], right[:0x1C])) if a != b]
    if any(i not in (8, 20) for i in header_diffs):
        raise SystemExit(f"logo NCGR has unexpected header differences: {header_diffs}")

    other_diffs = [i for i, (a, b) in enumerate(zip(target, rebuilt)) if a != b and i not in (image_index,)]
    if other_diffs:
        raise SystemExit(f"other title-demo members differ: {other_diffs}")
    print("Logo palette: exact target NCLR match (member 11)")
    print("Logo pixels: exact target NCGR tile payload match (member 12)")
    print(f"NCGR metadata offsets normalized: {header_diffs}")


if __name__ == "__main__":
    main()
