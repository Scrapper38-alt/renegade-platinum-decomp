#!/usr/bin/env python3
"""Import native Platinum encounter records from a reference NARC into map JSON."""

from __future__ import annotations

import argparse
import json
import re
import struct
from pathlib import Path


def narc_members(blob: bytes) -> list[bytes]:
    if len(blob) < 16 or blob[:4] != b"NARC":
        raise ValueError("input is not a NARC archive")
    cursor = struct.unpack_from("<H", blob, 0x0C)[0]
    fat = fimg = None
    for _ in range(struct.unpack_from("<H", blob, 0x0E)[0]):
        tag = blob[cursor:cursor + 4]
        size = struct.unpack_from("<I", blob, cursor + 4)[0]
        if size < 8 or cursor + size > len(blob):
            raise ValueError("invalid NARC section size")
        if tag in (b"BTAF", b"FATB"):
            fat = blob[cursor + 8:cursor + size]
        elif tag in (b"GMIF", b"FIMG"):
            fimg = blob[cursor + 8:cursor + size]
        cursor += size
    if fat is None or fimg is None:
        raise ValueError("NARC has no FATB or FIMG section")
    count = struct.unpack_from("<H", fat, 0)[0]
    members = []
    for index in range(count):
        start, end = struct.unpack_from("<II", fat, 4 + 8 * index)
        if start > end or end > len(fimg):
            raise ValueError(f"NARC member {index} is outside FIMG")
        members.append(fimg[start:end])
    return members


def species_map(header: Path) -> dict[int, str]:
    result = {}
    for name, value in re.findall(r"\b(SPECIES_[A-Z0-9_]+)\s*=\s*(\d+)", header.read_text()):
        result[int(value)] = name
    return result


def read_i32(data: bytes, offset: int) -> int:
    return struct.unpack_from("<i", data, offset)[0] if offset + 4 <= len(data) else 0


def read_s8(data: bytes, offset: int) -> int:
    return struct.unpack_from("<b", data, offset)[0] if offset < len(data) else 0


def species_name(data: bytes, offset: int, names: dict[int, str]) -> str:
    value = read_i32(data, offset)
    try:
        return names[value]
    except KeyError as exc:
        raise ValueError(f"unknown species ID {value} at offset {offset}") from exc


def import_record(data: bytes, obj: dict, names: dict[int, str]) -> None:
    obj["land_rate"] = read_i32(data, 0)
    obj["land_encounters"] = [
        {"level": read_s8(data, 4 + i * 8), "species": species_name(data, 8 + i * 8, names)}
        for i in range(12)
    ]
    offset = 100
    for key, count in (("swarms", 2), ("day", 2), ("night", 2), ("radar", 4)):
        obj[key] = [species_name(data, offset + i * 4, names) for i in range(count)]
        offset += count * 4
    for i in range(5):
        obj[f"rate_form{i}"] = read_i32(data, 140 + i * 4)
    obj["unown_table"] = read_i32(data, 160)
    offset = 164
    for key in ("ruby", "sapphire", "emerald", "firered", "leafgreen"):
        obj[key] = [species_name(data, offset + i * 4, names) for i in range(2)]
        offset += 8

    def read_water(key: str, offset: int) -> None:
        obj[f"{key}_rate"] = read_i32(data, offset)
        obj[f"{key}_encounters"] = [
            {
                "level_max": read_s8(data, offset + 4 + i * 8),
                "level_min": read_s8(data, offset + 5 + i * 8),
                "species": species_name(data, offset + 8 + i * 8, names),
            }
            for i in range(5)
        ]

    read_water("surf", 204)
    read_water("old_rod", 292)
    read_water("good_rod", 336)
    read_water("super_rod", 380)


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("narc", type=Path, help="reference fielddata/encountdata/pl_enc_data.narc")
    ap.add_argument("order", type=Path, help="res/field/encounters.order")
    ap.add_argument("maps", type=Path, help="res/field/maps source directory")
    ap.add_argument("species_header", type=Path, help="generated/species.h")
    args = ap.parse_args()

    members = narc_members(args.narc.read_bytes())
    order = args.order.read_text().splitlines()
    if len(members) != len(order):
        raise ValueError(f"NARC has {len(members)} members but order has {len(order)} entries")
    names = species_map(args.species_header)
    updated = skipped = 0
    for index, stem in enumerate(order):
        map_name = stem.removeprefix("encounters_")
        path = args.maps / map_name / "encounters.json"
        if not path.exists():
            skipped += 1
            continue
        data = members[index]
        if len(data) not in (380, 424):
            raise ValueError(f"unexpected member {index} size {len(data)} ({stem})")
        obj = json.loads(path.read_text())
        import_record(data, obj, names)
        path.write_text(json.dumps(obj, indent=4) + "\n")
        updated += 1
    print(f"Updated {updated} encounter JSON files; skipped {skipped} placeholder entries without source files.")


if __name__ == "__main__":
    main()
