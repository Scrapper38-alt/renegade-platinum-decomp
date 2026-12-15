#!/usr/bin/env python3
"""Move the saved avatar within its current US Platinum map for diagnostics."""
import argparse
import binascii
from pathlib import Path
import struct

from compare_save_contents import FIELD_OFFSET, active_block_info

# US normal save block, FieldOverworldSave and its 0x50-byte MapObjectSave records.
OBJECTS_OFFSET = 0x2858
OBJECT_SIZE = 0x50
PLAYER_LOCAL_ID = 255


def position_fixture(source, map_id, x, z, direction):
    if direction not in range(4) or not 0 <= x <= 32767 or not 0 <= z <= 32767:
        raise ValueError("Invalid coordinates or direction")
    data = bytearray(source)
    block = active_block_info(data, 0)
    start = block["start"]
    location = start + FIELD_OFFSET
    if struct.unpack_from("<i", data, location)[0] != map_id:
        raise ValueError("The save is not on the requested map")
    records = [start + OBJECTS_OFFSET + i * OBJECT_SIZE for i in range(64)]
    players = [p for p in records if struct.unpack_from("<I", data, p)[0] & 1
               and data[p + 8] == PLAYER_LOCAL_ID]
    if len(players) != 1:
        raise ValueError("Expected exactly one saved player map object")
    player = players[0]
    # Loading a saved map restores the avatar from MapObjectSave.
    for offset in (0, 0x3c):
        struct.pack_into("<5i", data, location + offset, map_id, -1, x, z, direction)
    for offset, value in ((32, x), (36, z), (38, x), (42, z)):
        struct.pack_into("<h", data, player + offset, value)
    struct.pack_into("<bbb", data, player + 12, direction, direction, direction)
    crc = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, crc)
    return bytes(data)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("output", type=Path)
    for name in ("map_id", "x", "z", "direction"):
        parser.add_argument(name, type=int)
    args = parser.parse_args()
    result = position_fixture(args.source.read_bytes(), args.map_id, args.x, args.z, args.direction)
    with args.output.open("xb") as output:
        output.write(result)


if __name__ == "__main__":
    main()
