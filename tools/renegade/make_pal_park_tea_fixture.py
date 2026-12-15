#!/usr/bin/env python3
"""Prepare a local Pal Park battle and Tea reward test."""

import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import FIELD_OFFSET, FLAGS_OFFSET, VARIABLE_COUNT, active_block_info
from make_gym_test_fixture import gym_fixture

PAL_PARK_LOBBY = 393
WATCHER_LEFT = 0xA0B
TEA_RECEIVED = 0xA0C
PRE_BATTLE_FLAG = 2225  # FLAG_DEFEATED_TRAINER_CHERYL_BATTLEGROUND


def make_fixture(source):
    data = bytearray(gym_fixture(source, "gardenia", test_pp=99, test_move=57))
    block = active_block_info(data, 0)
    start = block["start"]
    struct.pack_into("<5i", data, start + FIELD_OFFSET + 0x3c, PAL_PARK_LOBBY, -1, 3, 5, 0)
    struct.pack_into("<5i", data, start + FIELD_OFFSET, PAL_PARK_LOBBY, -1, 3, 5, 0)
    flags = start + FLAGS_OFFSET + VARIABLE_COUNT * 2
    # Skip the initial Oak scene when entering through a prepared save.
    struct.pack_into("<H", data, start + FLAGS_OFFSET + 2 * (16582 - 0x4000), 1)
    data[flags + 466 // 8] |= 1 << (466 % 8)
    data[flags + WATCHER_LEFT // 8] |= 1 << (WATCHER_LEFT % 8)
    for flag in (TEA_RECEIVED, PRE_BATTLE_FLAG):
        data[flags + flag // 8] &= ~(1 << (flag % 8))
    crc = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, crc)
    return bytes(data)


def inputs():
    events = [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(4800, 6600, 120)]
    events += [{"start": f, "end": f + 10, "buttons": ["B"]} for f in (6600, 6800, 7000)]
    events += [{"start": 7100, "end": 7130, "buttons": ["UP"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(7300, 30000, 100)]
    events += [{"start": f, "end": f + 6, "buttons": ["B"]} for f in range(30000, 39000, 100)]
    events += [{"start": f, "end": f + 6, "buttons": [key]} for f, key in
               ((39100, "X"), (39200, "DOWN"), (39300, "DOWN"), (39400, "DOWN"),
                (39500, "DOWN"), (39700, "A"), (39900, "A"), (40100, "A"), (40300, "A"))]
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("save", type=Path)
    parser.add_argument("inputs", type=Path)
    args = parser.parse_args()
    result = make_fixture(args.source.read_bytes())
    with args.save.open("xb") as output:
        output.write(result)
    with args.inputs.open("x") as output:
        json.dump(inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
