#!/usr/bin/env python3
"""Prepare a local single-fossil revival test at the Mining Museum."""

import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import (
    FIELD_OFFSET, FLAGS_OFFSET, PARTY_OFFSET, VARIABLE_COUNT, active_block_info, inspect_contents,
)
from make_hooh_test_fixture import add_test_item


FOSSILS = {
    "amber": (103, 142), "helix": (101, 138), "dome": (102, 140),
    "root": (99, 345), "claw": (100, 347), "armor": (104, 410),
    "skull": (105, 408),
}
EXPLORER_KIT = 428
RECEIVED_EXPLORER_KIT = 121
COMMUNICATION_CLUB_ACCESSIBLE = 2406
REVIVED_SPECIES_VAR = 16564
MINING_MUSEUM = 59


def fossil_fixture(source, fossil):
    item, _ = FOSSILS[fossil]
    contents = inspect_contents(source)
    if any(entry[0] in {value[0] for value in FOSSILS.values()} for entry in contents["bag"][0]):
        raise ValueError("The source bag must contain no fossils")
    data = bytearray(source)
    block = active_block_info(data, 0)
    start = block["start"]
    _, count = struct.unpack_from("<ii", data, start + PARTY_OFFSET)
    if not 1 <= count < 6:
        raise ValueError("A party with at least one free slot is required")
    struct.pack_into("<5i", data, start + FIELD_OFFSET + 0x3c, MINING_MUSEUM, -1, 6, 4, 0)
    for flag in (RECEIVED_EXPLORER_KIT, COMMUNICATION_CLUB_ACCESSIBLE):
        data[start + FLAGS_OFFSET + VARIABLE_COUNT * 2 + flag // 8] |= 1 << (flag % 8)
    struct.pack_into("<H", data, start + FLAGS_OFFSET + 2 * (REVIVED_SPECIES_VAR - 16384), 0)
    add_test_item(data, start, 0, item, 1)
    if not any(entry[0] == EXPLORER_KIT for entry in contents["bag"][1]):
        add_test_item(data, start, 1, EXPLORER_KIT, 1)
    checksum = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, checksum)
    return bytes(data)


def fossil_inputs():
    events = [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(4800, 6600, 120)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(7000, 9500, 160)]
    events += [{"start": f, "end": end, "buttons": [button]} for f, end, button in (
        (9700, 9740, "DOWN"), (9900, 9912, "LEFT"), (10100, 10300, "DOWN"),
        (10600, 10615, "UP"), (11000, 11075, "UP"), (11300, 11315, "RIGHT"),
        (11500, 11565, "UP"),
    )]
    events += [{"start": f, "end": f + 6, "buttons": ["A" if f < 12500 else "B"]}
               for f in range(11800, 14500, 120)]
    events += [{"start": f, "end": f + 6, "buttons": ["B"]} for f in range(14500, 17000, 100)]
    events += [{"start": f, "end": f + 6, "buttons": [button]} for f, button in (
        (17100, "X"), (17500, "DOWN"), (17800, "DOWN"), (18100, "DOWN"),
        (18400, "DOWN"), (18900, "A"), (19200, "A"), (19600, "A"), (20100, "A"), (20600, "A"),
    )]
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("save", type=Path)
    parser.add_argument("inputs", type=Path)
    parser.add_argument("--fossil", choices=FOSSILS, required=True)
    args = parser.parse_args()
    with args.save.open("xb") as output:
        output.write(fossil_fixture(args.source.read_bytes(), args.fossil))
    with args.inputs.open("x") as output:
        json.dump(fossil_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
