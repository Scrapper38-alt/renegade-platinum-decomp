#!/usr/bin/env python3
"""Prepare and verify the Jubilife legacy-save migration diagnostic."""
import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import (
    FIELD_OFFSET, FLAGS_OFFSET, VARIABLE_COUNT, active_block_info, inspect_contents,
)
from make_hooh_test_fixture import add_test_item
from make_player_position_fixture import position_fixture

# Outdoor map IDs and Pokémon Center entrance coordinates from the map events.
CENTERS = {
    "jubilife": (3, 180, 777),
    "eterna": (65, 305, 531),
    "hearthome": (86, 465, 698),
    "veilstone": (132, 717, 612),
}

TRIGGERS = (0x09f6, 0x00e0, 0x00e4, 0x09fa, 0x09fb, 0x0a08,
            0x0a0c, 0x0a0f, 0x0a10, 0x0a12, 0x0a18, 0x0964, 0x0a3d)
HIDE_FLAG = 0x0a3e
EXPECTED = {0x40ec: 1, 0x406d: 1, 0x40ea: 2, 0x40d2: 2, 0x40c9: 1,
            0x40b3: 1, 0x40af: 1, 0x4072: 1, 0x40a2: 1, 0x408f: 1,
            0x406f: 1, 0x406e: 1, 0x406c: 1, 0x4064: 7, 0x4054: 1,
            0x4049: 1, 0x403e: 1, 0x403d: 1, 0x4036: 6}


def inputs():
    events = [{"start": f, "end": f + 6, "buttons": ["A"]}
              for f in range(4800, 7900, 120)]
    events.append({"start": 8100, "end": 8106, "buttons": ["START"]})
    events += [{"start": f, "end": f + d, "buttons": [key]}
               for f, d, key in ((8500, 30, "UP"), (9200, 25, "UP"))]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in range(9600, 16000, 120)]
    events += [{"start": f, "end": f + 6, "buttons": [key]}
               for f, key in ((16500, "X"), (16700, "DOWN"), (16800, "DOWN"),
                              (16900, "DOWN"), (17000, "DOWN"), (17300, "A"),
                              (17600, "A"), (17900, "A"), (18200, "A"), (18500, "A"))]
    return events


def fixture(source, center="jubilife"):
    # Start outside the Center so the map transition creates its actual NPCs.
    if center not in CENTERS:
        raise ValueError("Unknown migration center")
    map_id, x, z = CENTERS[center]
    data = bytearray(position_fixture(source, 3, 180, 777, 0))
    if center != "jubilife":
        block = active_block_info(data, 0)
        start = block["start"]
        for offset in (0, 0x3c):
            struct.pack_into("<i", data, start + FIELD_OFFSET + offset, map_id)
        struct.pack_into("<H", data, block["footer"] + 18,
                         binascii.crc_hqx(data[start:block["footer"]], 0xffff))
        data = bytearray(position_fixture(data, map_id, x, z, 0))
    block = active_block_info(data, 0)
    start = block["start"]
    flags = start + FLAGS_OFFSET + VARIABLE_COUNT * 2
    for flag in TRIGGERS:
        data[flags + flag // 8] |= 1 << (flag % 8)
    data[flags + HIDE_FLAG // 8] &= ~(1 << (HIDE_FLAG % 8))
    for var in EXPECTED:
        struct.pack_into("<H", data, start + FLAGS_OFFSET + (var - 0x4000) * 2, 0)
    contents = inspect_contents(data)
    if any(item in (356, 408, 456) for pocket in contents["bag"] for item, _ in pocket):
        raise ValueError("Use a source save without items 356, 408 or 456")
    for item in (356, 408):
        add_test_item(data, start, 2, item, 1)
    struct.pack_into("<H", data, block["footer"] + 18,
                     binascii.crc_hqx(data[start:block["footer"]], 0xffff))
    return bytes(data)


def verify(source, built, reference):
    before = active_block_info(source, 0)
    results = []
    for data in (built, reference):
        block = active_block_info(data, 0)
        if (block["save_counter"], block["block_counter"]) == (before["save_counter"], before["block_counter"]):
            raise ValueError("No new save was written")
        contents = inspect_contents(data)
        for var, expected in EXPECTED.items():
            if contents["variables"][var - 0x4000] != expected:
                raise ValueError(f"Unexpected value for {var:#06x}")
        if not bytes.fromhex(contents["flags"])[HIDE_FLAG // 8] & (1 << (HIDE_FLAG % 8)):
            raise ValueError("Migration NPC hide flag was not set")
        results.append(contents)
    different = [key for key in results[0] if results[0][key] != results[1][key]]
    if different:
        raise ValueError("Different save categories: " + ", ".join(different))
    return {"matching_categories": len(results[0]), "variables_checked": len(EXPECTED),
            "hide_flag_set": True, "different_bytes": sum(a != b for a, b in zip(built, reference))}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    prepare = commands.add_parser("prepare")
    for name in ("source", "save_output", "inputs_output"):
        prepare.add_argument(name, type=Path)
    prepare.add_argument("--center", choices=CENTERS, default="jubilife")
    check = commands.add_parser("verify")
    for name in ("source", "built", "reference"):
        check.add_argument(name, type=Path)
    args = parser.parse_args()
    if args.command == "prepare":
        data = fixture(args.source.read_bytes(), args.center)
        with args.save_output.open("xb") as output:
            output.write(data)
        with args.inputs_output.open("x") as output:
            json.dump(inputs(), output)
            output.write("\n")
    else:
        print(json.dumps(verify(args.source.read_bytes(), args.built.read_bytes(),
                                args.reference.read_bytes()), indent=2))


if __name__ == "__main__":
    main()
