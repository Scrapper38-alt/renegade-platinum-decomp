#!/usr/bin/env python3
"""Prepare a local Oreburgh Gate Mewtwo capture test."""

import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import FIELD_OFFSET, FLAGS_OFFSET, VARIABLE_COUNT, active_block_info
from make_gym_test_fixture import gym_fixture
from make_hooh_test_fixture import add_test_item, hooh_capture_inputs, MASTER_BALL

OREBURGH_GATE_B1F = 259
PORTAL_HIDDEN = 0xa34
MAP_LOCAL_REMOVE = 0x8e
ODD_INVITATION = 463


def mewtwo_fixture(source, with_invitation=True):
    data = bytearray(gym_fixture(source, "gardenia", test_pp=15, test_move=242))
    block = active_block_info(data, 0)
    start = block["start"]
    struct.pack_into("<5i", data, start + FIELD_OFFSET + 0x3c, OREBURGH_GATE_B1F, -1, 8, 11, 0)
    for flag in (PORTAL_HIDDEN, MAP_LOCAL_REMOVE):
        pos = start + FLAGS_OFFSET + VARIABLE_COUNT * 2 + flag // 8
        data[pos] &= ~(1 << (flag % 8))
    if with_invitation:
        add_test_item(data, start, 1, ODD_INVITATION, 1)
    add_test_item(data, start, 6, MASTER_BALL, 1)
    struct.pack_into("<H", data, block["footer"] + 18,
                     binascii.crc_hqx(data[start:block["footer"]], 0xffff))
    return bytes(data)


def mewtwo_inputs():
    base = hooh_capture_inputs()
    events = [event for event in base if event["start"] < 12000]
    events += [{"start": f, "end": f + 6, "buttons": ["B"]}
               for f in range(12000, 15500, 100)]
    events += [{**event, "start": event["start"] + 3500, "end": event["end"] + 3500}
               for event in base if event["start"] >= 12300]
    return events


def no_invitation_inputs():
    events = [event for event in mewtwo_inputs() if event["start"] < 12000]
    events += [{"start": f, "end": f + 6, "buttons": ["B"]}
               for f in range(12000, 16000, 100)]
    events.append({"start": 16100, "end": 16106, "buttons": ["X"]})
    events += [{"start": f, "end": f + 6, "buttons": ["DOWN"]}
               for f in (16200, 16300, 16400, 16500)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in (16700, 16900, 17100, 17300, 17500)]
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "save", "inputs"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--without-invitation", action="store_true")
    args = parser.parse_args()
    data = mewtwo_fixture(args.source.read_bytes(), not args.without_invitation)
    with args.save.open("xb") as out:
        out.write(data)
    with args.inputs.open("x") as out:
        json.dump(no_invitation_inputs() if args.without_invitation else mewtwo_inputs(), out)
        out.write("\n")


if __name__ == "__main__":
    main()
