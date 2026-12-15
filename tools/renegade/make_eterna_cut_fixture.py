#!/usr/bin/env python3
"""Prepare the Eterna City Cut scene from a post-Gardenia save."""
import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import FLAGS_OFFSET, active_block_info

ETERNA_CITY_STATE = 16506


def cut_fixture(source):
    """Set the city story state to the value reached after the statue scene."""
    data = bytearray(source)
    block = active_block_info(data, 0)
    start = block["start"]
    struct.pack_into("<H", data, start + FLAGS_OFFSET + 2 * (ETERNA_CITY_STATE - 16384), 1)
    crc = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, crc)
    return bytes(data)


def cut_inputs():
    events = [{"start": f, "end": f + 6, "buttons": ["A"]} for f in (4800, 4920, 5040, 5160)]
    events += [{"start": f, "end": f + 5, "buttons": ["B"]} for f in range(5280, 6400, 20)]
    moves = ((6500, 6950, "DOWN"), (7250, 7346, "LEFT"), (7450, 7530, "DOWN"),
             (7650, 7682, "LEFT"), (7800, 8536, "UP"), (8700, 8764, "LEFT"),
             (8850, 9010, "UP"), (9100, 9148, "RIGHT"), (9200, 9248, "DOWN"),
             (9350, 9414, "RIGHT"))
    events += [{"start": a, "end": b, "buttons": [key]} for a, b, key in moves]
    events += [{"start": f, "end": f + 5, "buttons": ["B"]} for f in range(9600, 22000, 20)]
    events += [{"start": 22000, "end": 22006, "buttons": ["X"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["DOWN"]} for f in (22100, 22200, 22300, 22400)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(22600, 25000, 100)]
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "save", "inputs"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    with args.save.open("xb") as output:
        output.write(cut_fixture(args.source.read_bytes()))
    with args.inputs.open("x") as output:
        json.dump(cut_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
