#!/usr/bin/env python3
"""Verify the symbolic battle type chart against the reference overlay data."""

import argparse
import re
import struct
from pathlib import Path


def overlay(rom, wanted):
    data = rom.read_bytes()
    table, size = struct.unpack_from("<II", data, 0x50)
    fat = struct.unpack_from("<I", data, 0x48)[0]
    for pos in range(table, table + size, 32):
        index, _, _, _, _, _, file_id, _ = struct.unpack_from("<8I", data, pos)
        if index == wanted:
            start, end = struct.unpack_from("<II", data, fat + file_id * 8)
            return data[start:end]
    raise ValueError(f"overlay {wanted} not found")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("clean", type=Path)
    parser.add_argument("target", type=Path)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[2])
    args = parser.parse_args()
    types = (args.root / "generated/pokemon_types.txt").read_text().splitlines()[:18]
    values = dict(zip(types, range(len(types))))
    values.update(TYPE_MULTI_IMMUNE=0, TYPE_MULTI_NOT_VERY_EFF=5,
                  TYPE_MULTI_NORMAL=10, TYPE_MULTI_SUPER_EFF=20, **{"0xFE": 254, "0xFF": 255})
    source = (args.root / "src/battle/type_matchups.inc").read_text()
    rows = re.findall(r"\{\s*(\w+),\s*(\w+),\s*(\w+)\s*\}", source)
    actual = bytes(values[token] for row in rows for token in row)
    clean_overlay = overlay(args.clean, 21)
    target_overlay = overlay(args.target, 21)
    expected = target_overlay[len(clean_overlay):len(clean_overlay) + len(actual)]
    if actual != expected:
        raise SystemExit("Type chart differs from reference overlay data")
    print(f"{len(rows)} type chart entries match the reference")


if __name__ == "__main__":
    main()
