#!/usr/bin/env python3
"""Prepare a local Turnback Cave Giratina capture test."""
import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import FIELD_OFFSET, FLAGS_OFFSET, VARIABLE_COUNT, active_block_info
from make_gym_test_fixture import gym_fixture
from make_hooh_test_fixture import add_test_item, hooh_capture_inputs, MASTER_BALL

# Values from the native map and generated flags.
TURNBACK_CAVE = 270
GIRATINA_HIDDEN = 592
GIRATINA_CAUGHT = 289
MAP_LOCAL_REMOVE = 142


def giratina_fixture(source, test_move=242):
    data = bytearray(gym_fixture(source, "gardenia", test_pp=99 if test_move != 242 else 15, test_move=test_move))
    block = active_block_info(data, 0)
    start = block["start"]
    struct.pack_into("<5i", data, start + FIELD_OFFSET + 0x3c, TURNBACK_CAVE, -1, 11, 15, 0)
    for flag in (GIRATINA_HIDDEN, GIRATINA_CAUGHT, MAP_LOCAL_REMOVE):
        data[start + FLAGS_OFFSET + VARIABLE_COUNT * 2 + flag // 8] &= ~(1 << (flag % 8))
    add_test_item(data, start, 6, MASTER_BALL, 1)
    checksum = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, checksum)
    return bytes(data)


def giratina_inputs():
    """Open the bag after the command panel and select the Master Ball."""
    base = hooh_capture_inputs()
    events = [event for event in base if event["start"] < 14500]
    events += [{"start": f, "end": f + 6, "buttons": ["B"]}
               for f in range(14500, 17000, 100)]
    events += [{**event, "start": event["start"] + 4800,
                "end": event["end"] + 4800}
               for event in base if event["start"] >= 12300]
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("save", type=Path)
    parser.add_argument("inputs", type=Path)
    args = parser.parse_args()
    with args.save.open("xb") as output:
        output.write(giratina_fixture(args.source.read_bytes()))
    with args.inputs.open("x") as output:
        json.dump(giratina_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
