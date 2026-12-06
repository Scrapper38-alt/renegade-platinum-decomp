#!/usr/bin/env python3
"""Import target-native field-sprite NSBTX members from mmodel.narc."""

from __future__ import annotations

import argparse
import struct
from pathlib import Path


TARGET_MEMBERS = (
    (86, "unused_woman_0.nsbtx", 6760),
    (87, "unused_woman_1.nsbtx", 6760),
    (88, "unused_woman_2.nsbtx", 6760),
    (118, "unused_man.nsbtx", 6760),
    (130, "uxie.nsbtx", 1248),
    (131, "mesprit.nsbtx", 1248),
    (132, "azelf.nsbtx", 1248),
    (146, "jasmine.nsbtx", 6760),
    (406, "oven_unused.nsbtx", 1640),
    (407, "fan_unused.nsbtx", 1640),
    (408, "fridge_unused.nsbtx", 1640),
    (409, "washing_machine_unused.nsbtx", 1640),
    (410, "lawnmower_unused.nsbtx", 1640),
)


def read_valid_members(blob: bytes) -> list[bytes | None]:
    if len(blob) < 16 or blob[:4] != b"NARC":
        raise ValueError("input is not a NARC archive")
    cursor = struct.unpack_from("<H", blob, 0x0C)[0]
    fat = fimg = None
    for _ in range(struct.unpack_from("<H", blob, 0x0E)[0]):
        tag = blob[cursor : cursor + 4]
        size = struct.unpack_from("<I", blob, cursor + 4)[0]
        if size < 8 or cursor + 8 > len(blob):
            raise ValueError("invalid NARC section header")
        end = min(cursor + size, len(blob))
        if tag in (b"BTAF", b"FATB"):
            fat = blob[cursor + 8 : end]
        elif tag in (b"GMIF", b"FIMG"):
            fimg = blob[cursor + 8 : end]
            if cursor + size > len(blob):
                break
        cursor += size
    if fat is None or fimg is None or len(fat) < 4:
        raise ValueError("NARC is missing FAT or FIMG")
    count = struct.unpack_from("<H", fat, 0)[0]
    if 4 + 8 * count > len(fat):
        raise ValueError("truncated NARC FAT")
    members = []
    for index in range(count):
        start, end = struct.unpack_from("<II", fat, 4 + 8 * index)
        members.append(fimg[start:end] if start <= end <= len(fimg) else None)
    return members


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path, help="target data/mmodel/mmodel.narc")
    parser.add_argument("--root", type=Path, default=Path.cwd(), help="repository source root")
    args = parser.parse_args()

    members = read_valid_members(args.target.read_bytes())
    destination = args.root / "res/graphics/field_sprites/target_native"
    for index, filename, expected_size in TARGET_MEMBERS:
        payload = members[index] if index < len(members) else None
        if payload is None:
            raise SystemExit(f"target member {index} is unavailable or invalid")
        if len(payload) != expected_size:
            raise SystemExit(
                f"target member {index} ({filename}) is {len(payload)} bytes; "
                f"expected {expected_size}"
            )
        (destination / filename).write_bytes(payload)
        print(f"Imported member {index} to {destination / filename} ({len(payload)} bytes)")


if __name__ == "__main__":
    main()
