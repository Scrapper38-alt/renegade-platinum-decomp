#!/usr/bin/env python3
"""Compare target and rebuilt wild encounter NARCs, ignoring zero tail padding."""

from __future__ import annotations

import argparse
from pathlib import Path

from import_encounters import narc_members


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("target", type=Path, help="target pl_enc_data.narc")
    ap.add_argument("rebuilt", type=Path, help="rebuilt pl_enc_data.narc")
    args = ap.parse_args()
    target = narc_members(args.target.read_bytes())
    rebuilt = narc_members(args.rebuilt.read_bytes())
    if len(target) != len(rebuilt):
        raise SystemExit(f"member count differs: target={len(target)} rebuilt={len(rebuilt)}")

    exact = padded = different = 0
    details = []
    for index, (left, right) in enumerate(zip(target, rebuilt)):
        if left == right:
            exact += 1
        elif left.rstrip(b"\0") == right.rstrip(b"\0"):
            padded += 1
            details.append((index, len(left), len(right)))
        else:
            different += 1
            mismatch = next((i for i, (a, b) in enumerate(zip(left, right)) if a != b), min(len(left), len(right)))
            details.append((index, len(left), len(right), mismatch))

    print(f"Encounter members compared: {len(target)}")
    print(f"Byte-for-byte equal: {exact}")
    print(f"Equal after trailing zero padding: {padded}")
    print(f"Different encounter data: {different}")
    for row in details:
        print("Difference detail:", row)
    if different:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
