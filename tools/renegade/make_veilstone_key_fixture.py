#!/usr/bin/env python3
"""Prepare the Veilstone storage-key scene from a city cartridge save."""
import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import FLAGS_OFFSET, VARIABLE_COUNT, active_block_info, inspect_contents
from make_jubilife_school_inputs import school_load_inputs, school_save_inputs
from make_player_position_fixture import OBJECTS_OFFSET, OBJECT_SIZE, position_fixture

MAP_ID = 132
DROPPED = 341
HIDE_GRUNT = 547
HIDE_LOOKER = 650


def has_flag(contents, flag):
    flags = bytes.fromhex(contents["flags"])
    return bool(flags[flag // 8] & (1 << (flag % 8)))


def make_fixture(source):
    contents = inspect_contents(source)
    if (contents["location"][0] != MAP_ID or has_flag(contents, DROPPED)
            or not has_flag(contents, HIDE_GRUNT) or not has_flag(contents, HIDE_LOOKER)):
        raise ValueError("Expected an early Veilstone City save before the key scene")
    data = bytearray(position_fixture(source, MAP_ID, 720, 590, 0))
    block = active_block_info(data, 0)
    start = block["start"]
    pos = start + FLAGS_OFFSET + VARIABLE_COUNT * 2 + HIDE_GRUNT // 8
    data[pos] &= ~(1 << (HIDE_GRUNT % 8))
    # The HQ entrance is on the raised platform, at height 7.
    for i in range(64):
        pos = start + OBJECTS_OFFSET + i * OBJECT_SIZE
        if data[pos + 8] == 255 and struct.unpack_from("<I", data, pos)[0] & 1:
            struct.pack_into("<h", data, pos + 34, 7)
            struct.pack_into("<h", data, pos + 40, 7)
            struct.pack_into("<i", data, pos + 44, 7 * 8 * 4096)
    struct.pack_into("<H", data, block["footer"] + 18,
                     binascii.crc_hqx(data[start:block["footer"]], 0xffff))
    return bytes(data)


def inputs():
    events = school_load_inputs() + [
        {"start": 7500, "end": 7520, "buttons": ["UP"]},
        {"start": 7900, "end": 7906, "buttons": ["A"]},
        {"start": 8300, "end": 8306, "buttons": ["A"]},
        {"start": 8800, "end": 8830, "buttons": ["DOWN"]},
        {"start": 8950, "end": 8962, "buttons": ["RIGHT"]},
        {"start": 9100, "end": 9140, "buttons": ["DOWN"]},
        {"start": 9300, "end": 9312, "buttons": ["RIGHT"]},
    ]
    events.extend({"start": f, "end": f + 6, "buttons": ["A"]} for f in range(9500, 14000, 160))
    events.extend({"start": f, "end": f + 6, "buttons": ["B"]} for f in range(16000, 23000, 60))
    events.extend(dict(e, start=e["start"] + 24000, end=e["end"] + 24000) for e in school_save_inputs())
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "fixture", "inputs"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    fixture = make_fixture(args.source.read_bytes())
    with args.fixture.open("xb") as output:
        output.write(fixture)
    with args.inputs.open("x") as output:
        json.dump(inputs(), output, indent=2)
        output.write("\n")


if __name__ == "__main__":
    main()
