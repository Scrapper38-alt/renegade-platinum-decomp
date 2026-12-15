#!/usr/bin/env python3
"""Fill all PC slots in a diagnostic copy using valid donor party Pokémon."""

import argparse
import binascii
from pathlib import Path
import struct

from compare_save_contents import (
    PARTY_OFFSET, active_block_info, decode_party_mon, inspect_contents,
)


def donor_boxes(saves):
    """Keep distinct, checksum-validated box records in donor order."""
    records = {}
    for data in saves:
        block = active_block_info(data, 0)
        capacity, count = struct.unpack_from("<ii", data, block["start"] + PARTY_OFFSET)
        if not 0 <= count <= capacity <= 6:
            raise ValueError("Invalid donor party")
        for index in range(count):
            start = block["start"] + PARTY_OFFSET + 8 + index * 0xec
            mon = data[start:start + 0xec]
            if decode_party_mon(mon)["species"]:
                records.setdefault(bytes(mon[:0x88]), None)
    if not records:
        raise ValueError("No valid donor Pokémon")
    return list(records)


def make_fixture(base, donors):
    """Overwrite the active PC block in a copy and repair its checksum."""
    records = donor_boxes(donors)
    block = active_block_info(base, 1)
    result = bytearray(base)
    start = block["start"] + 4
    for index in range(540):
        offset = start + index * 0x88
        result[offset:offset + 0x88] = records[index % len(records)]
    crc = binascii.crc_hqx(result[block["start"]:block["footer"]], 0xffff)
    struct.pack_into("<H", result, block["footer"] + 18, crc)
    if len(inspect_contents(result)["pc_boxes"]) != 540:
        raise ValueError("Not all PC slots were populated")
    return bytes(result), len(records)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("base", type=Path)
    parser.add_argument("output", type=Path, help="new diagnostic save; must not exist")
    parser.add_argument("donors", type=Path, nargs="+")
    args = parser.parse_args()
    result, count = make_fixture(args.base.read_bytes(), (p.read_bytes() for p in args.donors))
    with args.output.open("xb") as output:
        output.write(result)
    print(f"540 PC slots filled from {count} distinct donor records")


if __name__ == "__main__":
    main()
