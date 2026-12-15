#!/usr/bin/env python3
"""Prepare an Eterna Gym trainer encounter and clock transition."""

import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import FLAGS_OFFSET
from make_gym_test_fixture import gym_fixture, PERSISTED_MAP_FEATURES_OFFSET
from make_trainer_test_fixture import active_block_info, FIELD_OFFSET


def eterna_clock_fixture(source, state):
    # Each position is immediately south of the next trainer.
    x, z = ((14, 23), (20, 18), (2, 8))[state]
    data = bytearray(gym_fixture(source, "gardenia"))
    block = active_block_info(data, 0)
    start = block["start"]
    struct.pack_into("<5i", data, start + FIELD_OFFSET + 0x3c, 67, -1, x, z, 0)
    pos = start + PERSISTED_MAP_FEATURES_OFFSET
    data[pos:pos + 36] = bytes(36)
    struct.pack_into("<II", data, pos, 8, state)
    # VAR_ETERNA_GYM_FLOWER_CLOCK_STATE and VAR_ETERNA_GYM_TRAINERS_BEATEN.
    for var in (16459, 16558):
        struct.pack_into("<H", data, start + FLAGS_OFFSET + (var - 16384) * 2, state)
    checksum = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, checksum)
    return bytes(data)



def eterna_entrance_fixture(source):
    """Start at the entrance with the clock in its initial state."""
    data = bytearray(eterna_clock_fixture(source, 0))
    block = active_block_info(data, 0)
    start = block["start"]
    struct.pack_into("<5i", data, start + FIELD_OFFSET + 0x3c, 67, -1, 11, 26, 0)
    checksum = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, checksum)
    return bytes(data)


def eterna_entrance_inputs():
    events = [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(4800, 6400, 120)]
    for start, end, key in ((6500, 6548, "RIGHT"), (6580, 6596, "LEFT"),
                            (6630, 6678, "UP"), (6710, 6726, "RIGHT")):
        events.append({"start": start, "end": end, "buttons": [key]})
    return events + [event for event in eterna_clock_inputs() if event["start"] >= 7000]

def eterna_clock_inputs():
    events = [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(4800, 6600, 120)]
    events += [{"start": 7000, "end": 7030, "buttons": ["UP"]},
               {"start": 7100, "end": 7106, "buttons": ["A"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(7300, 21000, 100)]
    events += [{"start": 22000, "end": 22006, "buttons": ["X"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["DOWN"]} for f in (22100, 22200, 22300, 22400)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(22600, 25000, 200)]
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("state", type=int, choices=range(3))
    parser.add_argument("source", type=Path)
    parser.add_argument("save", type=Path)
    parser.add_argument("inputs", type=Path)
    parser.add_argument("--entrance", action="store_true", help="walk from the entrance to Caroline")
    args = parser.parse_args()
    if args.entrance and args.state != 0:
        parser.error("--entrance requires state 0")
    source = args.source.read_bytes()
    fixture = eterna_entrance_fixture(source) if args.entrance else eterna_clock_fixture(source, args.state)
    with args.save.open("xb") as output:
        output.write(fixture)
    with args.inputs.open("x") as output:
        json.dump(eterna_entrance_inputs() if args.entrance else eterna_clock_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
