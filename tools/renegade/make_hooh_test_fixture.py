#!/usr/bin/env python3
"""Prepare a local Ho-Oh portal test save with or without the Rainbow Wing."""

import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import (
    BAG_OFFSET, BAG_POCKETS, FIELD_OFFSET, FLAGS_OFFSET, VARIABLE_COUNT, active_block_info,
)
from make_gym_test_fixture import gym_fixture

LOST_TOWER_5F = 361
PORTAL_HIDDEN_FLAG = 2610
RAINBOW_WING = 430  # ITEM_RULE_BOOK in the native item table.
MASTER_BALL = 1


def add_test_item(data, start, pocket, item, quantity):
    offset = start + BAG_OFFSET + 4 * sum(BAG_POCKETS[:pocket])
    for index in range(BAG_POCKETS[pocket]):
        pos = offset + 4 * index
        item_id, count = struct.unpack_from("<HH", data, pos)
        if item_id == item or item_id == 0:
            struct.pack_into("<HH", data, pos, item, count + quantity if item_id else quantity)
            return
    raise ValueError("Test pocket is full")


def hooh_fixture(source, with_wing=True, test_move=242):
    data = bytearray(gym_fixture(source, "gardenia", test_pp=99 if test_move != 242 else 15, test_move=test_move))
    block = active_block_info(data, 0)
    start = block["start"]
    struct.pack_into("<5i", data, start + FIELD_OFFSET + 0x3c, LOST_TOWER_5F, -1, 7, 13, 0)
    flag_pos = start + FLAGS_OFFSET + VARIABLE_COUNT * 2 + PORTAL_HIDDEN_FLAG // 8
    data[flag_pos] &= ~(1 << (PORTAL_HIDDEN_FLAG % 8))
    if with_wing:
        add_test_item(data, start, 1, RAINBOW_WING, 1)
    add_test_item(data, start, 6, MASTER_BALL, 1)
    checksum = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, checksum)
    return bytes(data)


def hooh_inputs():
    events = [{"start": f, "end": f + 6, "buttons": ["A"]}
              for f in range(4800, 6600, 120)]
    events += [{"start": 7000, "end": 7030, "buttons": ["UP"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in range(7100, 16000, 100)]
    events += [{"start": f, "end": f + 6, "buttons": ["B"]}
               for f in range(16000, 20000, 100)]
    events += [{"start": 20100, "end": 20106, "buttons": ["X"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["DOWN"]}
               for f in (20200, 20300, 20400, 20500)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in (20700, 20900, 21100, 21300, 21500)]
    return events


def hooh_capture_inputs():
    """Capture with the Master Ball, decline a nickname, then save in the field."""
    events = [event for event in hooh_inputs() if event["start"] < 12000]

    def touch(frame, x, y):
        return {"start": frame, "end": frame + 8,
                "touch": [int(-32767 + 65534 * x / 256),
                          int(-32767 + 65534 * (192 + y) / 384)]}

    events.append({"start": 12100, "end": 12106, "buttons": ["B"]})
    events += [touch(12300, 40, 170), touch(12500, 185, 40),
               touch(12800, 60, 48), touch(13100, 60, 48)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in range(13400, 14900, 120)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in (14900, 15100, 15300)]
    events += [{"start": 15500, "end": 15506, "buttons": ["DOWN"]},
               {"start": 15600, "end": 15606, "buttons": ["A"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["B"]}
               for f in range(15800, 19000, 100)]
    events.append({"start": 19100, "end": 19106, "buttons": ["X"]})
    events += [{"start": f, "end": f + 6, "buttons": ["DOWN"]}
               for f in (19200, 19300, 19400, 19500)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in (19700, 19900, 20100, 20300, 20500)]
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("save", type=Path)
    parser.add_argument("inputs", type=Path)
    parser.add_argument("--without-wing", action="store_true")
    parser.add_argument("--capture", action="store_true")
    args = parser.parse_args()
    fixture = hooh_fixture(args.source.read_bytes(), not args.without_wing)
    with args.save.open("xb") as output:
        output.write(fixture)
    with args.inputs.open("x") as output:
        json.dump(hooh_capture_inputs() if args.capture else hooh_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
