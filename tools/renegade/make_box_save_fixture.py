#!/usr/bin/env python3
"""Create a diagnostic save with a copy of a party Pokémon in a PC slot."""

import argparse
import binascii
from pathlib import Path
import struct

from compare_save_contents import (
    PARTY_OFFSET, active_block_info, decode_box_mon, inspect_contents,
)


def make_fixture(data, party_slot=1, box=1, slot=1):
    if not (1 <= party_slot <= 6 and 1 <= box <= 18 and 1 <= slot <= 30):
        raise ValueError("Invalid party, box or slot number")
    contents = inspect_contents(data)
    if party_slot > len(contents["party"]):
        raise ValueError("Party slot is empty")
    if f"{box}:{slot}" in contents["pc_boxes"]:
        raise ValueError("Destination PC slot is occupied")
    normal = active_block_info(data, 0)
    boxes = active_block_info(data, 1)
    source = normal["start"] + PARTY_OFFSET + 8 + (party_slot - 1) * 0xec
    destination = boxes["start"] + 4 + ((box - 1) * 30 + slot - 1) * 0x88
    result = bytearray(data)
    mon = result[source:source + 0x88]
    decode_box_mon(mon)
    result[destination:destination + 0x88] = mon
    checksum = binascii.crc_hqx(result[boxes["start"]:boxes["footer"]], 0xffff)
    struct.pack_into("<H", result, boxes["footer"] + 18, checksum)
    inspect_contents(result)
    return bytes(result)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--party-slot", type=int, default=1)
    parser.add_argument("--box", type=int, default=1)
    parser.add_argument("--slot", type=int, default=1)
    args = parser.parse_args()
    result = make_fixture(args.source.read_bytes(), args.party_slot, args.box, args.slot)
    with args.output.open("xb") as output:
        output.write(result)


if __name__ == "__main__":
    main()
