#!/usr/bin/env python3
"""Import target Pokémon sprite animation and shadow data into native JSON."""

from __future__ import annotations

import argparse
import json
from pathlib import Path

from import_encounters import narc_members


SPECIES_COUNT = 494  # SPECIES_NONE through SPECIES_ARCEUS
FACE_SIZE = 3 + 10 * 4
RECORD_SIZE = FACE_SIZE * 2 + 3
SHADOW_SIZES = (
    "SHADOW_SIZE_NONE",
    "SHADOW_SIZE_SMALL",
    "SHADOW_SIZE_MEDIUM",
    "SHADOW_SIZE_LARGE",
)


def s8(value: int) -> int:
    return value if value < 0x80 else value - 0x100


def decode_face(data: bytes) -> dict:
    frames = []
    for i in range(10):
        offset = 3 + i * 4
        frames.append(
            {
                "sprite_frame": s8(data[offset]),
                "frame_delay": data[offset + 1],
                "x_shift": s8(data[offset + 2]),
                "y_shift": s8(data[offset + 3]),
            }
        )
    return {
        "cry_delay": data[0],
        "animation": data[1],
        "start_delay": data[2],
        "frames": frames,
    }


def apply_record(source: dict, record: bytes) -> dict:
    front = decode_face(record[:FACE_SIZE])
    back = decode_face(record[FACE_SIZE : FACE_SIZE * 2])
    # Gender-specific y offsets live in the separate height.narc archive.
    front["y_offset"] = source["front"]["y_offset"]
    back["y_offset"] = source["back"]["y_offset"]
    front["addl_y_offset"] = s8(record[FACE_SIZE * 2])
    shadow_size = record[FACE_SIZE * 2 + 2]
    if shadow_size >= len(SHADOW_SIZES):
        raise ValueError(f"unknown shadow size value {shadow_size}")
    source["front"] = front
    source["back"] = back
    source["shadow"] = {
        "x_offset": s8(record[FACE_SIZE * 2 + 1]),
        "size": SHADOW_SIZES[shadow_size],
    }
    return source


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path, help="target poketool/poke_edit/pl_poke_data.narc")
    parser.add_argument("baseline", type=Path, help="archive built from current native sprite data")
    parser.add_argument(
        "--mapping",
        type=Path,
        default=Path("tools/renegade/pokemon_icon_source_order.json"),
        help="ordered mapping from the first 494 archive entries to source species directories",
    )
    parser.add_argument("--root", type=Path, default=Path.cwd(), help="repository source root")
    args = parser.parse_args()

    root = args.root.resolve()
    mapping = json.loads(args.mapping.read_text())
    if len(mapping) < SPECIES_COUNT:
        raise SystemExit(f"source mapping must contain at least {SPECIES_COUNT} species")
    species_dirs = [root / Path(rel).parent for rel in mapping[:SPECIES_COUNT]]

    target_members = narc_members(args.target.read_bytes())
    baseline_members = narc_members(args.baseline.read_bytes())
    if len(target_members) != 1 or len(baseline_members) != 1:
        raise SystemExit(
            f"unexpected sprite-data archive members: target={len(target_members)}, baseline={len(baseline_members)}"
        )
    target = target_members[0]
    baseline = baseline_members[0]
    expected_size = SPECIES_COUNT * RECORD_SIZE
    if len(target) != expected_size or len(baseline) != expected_size:
        raise SystemExit(
            f"unexpected sprite-data payload size: target={len(target)}, baseline={len(baseline)}, expected={expected_size}"
        )

    changed_records = [
        i
        for i in range(SPECIES_COUNT)
        if target[i * RECORD_SIZE : (i + 1) * RECORD_SIZE]
        != baseline[i * RECORD_SIZE : (i + 1) * RECORD_SIZE]
    ]
    changed_files = 0
    for species_index in changed_records:
        path = species_dirs[species_index] / "sprite_data.json"
        if not path.is_file():
            raise SystemExit(f"missing native sprite data for species index {species_index}: {path}")
        original = json.loads(path.read_text())
        start = species_index * RECORD_SIZE
        record = target[start : start + RECORD_SIZE]
        imported = apply_record(original, record)
        serialized = json.dumps(imported, indent=4, ensure_ascii=False) + "\n"
        if path.read_text() != serialized:
            path.write_text(serialized)
            changed_files += 1

    print(
        f"Imported target animation/shadow records for {len(changed_records)} species "
        f"into {changed_files} native sprite_data.json files."
    )


if __name__ == "__main__":
    main()
