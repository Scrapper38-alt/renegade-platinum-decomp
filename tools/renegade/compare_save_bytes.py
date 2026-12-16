#!/usr/bin/env python3
"""Describe raw differences in US Platinum save files without masking bytes."""

import argparse
import json
from pathlib import Path

from compare_save_contents import active_block_info

# Save table entry 11 is FieldOverworldSave, an array of 64 MapObjectSave.
# These offsets apply to the US Platinum layout used by compare_save_contents.
FIELD_OBJECTS_OFFSET = 0x2858
MAP_OBJECT_SIZE = 0x50
MAP_OBJECT_COUNT = 64


def describe(build, reference, limit=64):
    if len(build) != len(reference):
        raise ValueError("Save sizes differ")
    block = active_block_info(build, 0)
    other = active_block_info(reference, 0)
    same_block = block["start"] == other["start"]
    start = block["start"]
    differences = []
    count = 0
    for offset, (a, b) in enumerate(zip(build, reference)):
        if a == b:
            continue
        count += 1
        if len(differences) >= limit:
            continue
        row = {"offset": hex(offset), "build": a, "reference": b, "region": "unclassified"}
        if same_block and offset in (block["footer"] + 18, block["footer"] + 19):
            row["region"] = "active_normal_block_checksum"
        elif same_block:
            relative = offset - start - FIELD_OBJECTS_OFFSET
            if (0 <= relative < MAP_OBJECT_SIZE * MAP_OBJECT_COUNT
                    and offset < block["footer"]):
                slot, field = divmod(relative, MAP_OBJECT_SIZE)
                object_start = start + FIELD_OBJECTS_OFFSET + slot * MAP_OBJECT_SIZE
                row.update(region="map_object", slot=slot, field_offset=hex(field),
                           local_id=[data[object_start + 8] for data in (build, reference)],
                           movement_type=[data[object_start + 9] for data in (build, reference)])
                if 0x30 <= field < 0x40:
                    row["region"] = "map_object_work_30"
                elif 0x40 <= field < 0x50:
                    row["region"] = "map_object_work_40"
        differences.append(row)
    return {"different_bytes": count, "differences": differences, "truncated": count > limit}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build", type=Path)
    parser.add_argument("reference", type=Path)
    args = parser.parse_args()
    print(json.dumps(describe(args.build.read_bytes(), args.reference.read_bytes()), indent=2))


if __name__ == "__main__":
    main()
