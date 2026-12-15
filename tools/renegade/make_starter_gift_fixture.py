#!/usr/bin/env python3
"""Prepare Rowan's postgame starter gifts for local comparative testing."""

import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import (
    FIELD_OFFSET, FLAGS_OFFSET, PARTY_OFFSET, VARIABLE_COUNT, active_block_info,
)

STARTERS = {"turtwig": 387, "chimchar": 390, "piplup": 393}
LAB = 422
PLAYER_STARTER_VAR = 16432
LAB_STATE_VAR = 16550
GIFT_INTRO_FLAG = 2247
GIFT_FINISHED_FLAG = 2248
FIRST_GIFT_FLAG = 2309
COMMUNICATION_CLUB_ACCESSIBLE = 2406


def starter_gift_fixture(source, starter="turtwig", party_count=1):
    if not 1 <= party_count <= 6:
        raise ValueError("Party count must be between 1 and 6")
    data = bytearray(source)
    block = active_block_info(data, 0)
    start = block["start"]
    _, count = struct.unpack_from("<ii", data, start + PARTY_OFFSET)
    if count != 1:
        raise ValueError("The source must contain exactly one party Pokémon")
    first = start + PARTY_OFFSET + 8
    mon = bytes(data[first:first + 0xec])
    for slot in range(1, party_count):
        pos = first + slot * 0xec
        data[pos:pos + 0xec] = mon
    struct.pack_into("<i", data, start + PARTY_OFFSET + 4, party_count)
    for location_offset in (0, 0x3c):
        struct.pack_into("<5i", data, start + FIELD_OFFSET + location_offset, LAB, -1, 18, 5, 0)
    for var, value in ((PLAYER_STARTER_VAR, STARTERS[starter]), (LAB_STATE_VAR, 1)):
        struct.pack_into("<H", data, start + FLAGS_OFFSET + 2 * (var - 16384), value)
    flags = start + FLAGS_OFFSET + VARIABLE_COUNT * 2
    for flag, enabled in ((GIFT_INTRO_FLAG, True), (GIFT_FINISHED_FLAG, False),
                          (FIRST_GIFT_FLAG, False), (COMMUNICATION_CLUB_ACCESSIBLE, True)):
        pos = flags + flag // 8
        if enabled:
            data[pos] |= 1 << (flag % 8)
        else:
            data[pos] &= ~(1 << (flag % 8))
    crc = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, crc)
    return bytes(data)


def starter_gift_inputs():
    events = [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(4800, 12000, 120)]
    events += [{"start": f, "end": f + 6, "buttons": ["B"]} for f in range(12000, 20500, 120)]
    events += [{"start": 21000, "end": 21006, "buttons": ["X"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["DOWN"]}
               for f in (21200, 21300, 21400, 21500)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(21700, 24500, 140)]
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "save", "inputs"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--starter", choices=STARTERS, default="turtwig")
    parser.add_argument("--party-count", type=int, default=1)
    args = parser.parse_args()
    with args.save.open("xb") as output:
        output.write(starter_gift_fixture(args.source.read_bytes(), args.starter, args.party_count))
    with args.inputs.open("x") as output:
        json.dump(starter_gift_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
