#!/usr/bin/env python3
"""Prepare a local Eevee and evolution stone test for the in-game bag."""

import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import (
    BLOCK_POSITIONS, PARTY_OFFSET, active_block_info, crypt_words,
)
from make_hooh_test_fixture import add_test_item

FIRE_STONE = 82
EEVEE = 133
STONE_EVOLUTIONS = {
    "fire": (FIRE_STONE, 136), "sun": (80, 196), "moon": (81, 197),
    "thunder": (83, 135), "water": (84, 134), "leaf": (85, 470),
    "ice": (457, 471),
}


def stone_fixture(source, stone="fire"):
    item, _ = STONE_EVOLUTIONS[stone]
    data = bytearray(source)
    block = active_block_info(data, 0)
    start = block["start"]
    _, count = struct.unpack_from("<ii", data, start + PARTY_OFFSET)
    if not 1 <= count <= 6:
        raise ValueError("A nonempty party is required")
    pos = start + PARTY_OFFSET + 8
    personality, _, checksum = struct.unpack_from("<IHH", data, pos)
    plain = bytearray(crypt_words(data[pos + 8:pos + 0x88], checksum))
    order = BLOCK_POSITIONS[((personality >> 13) & 31) % 24]
    block_a = order[0] * 32
    block_b = order[1] * 32
    struct.pack_into("<H", plain, block_a, EEVEE)
    plain[block_a + 13] = 50
    # Leave room for the move offered after the evolution.
    struct.pack_into("<H", plain, block_b + 6, 0)
    plain[block_b + 11] = 0
    plain[block_b + 15] &= 0x3f
    checksum = sum(word for (word,) in struct.iter_unpack("<H", plain)) & 0xffff
    struct.pack_into("<H", data, pos + 6, checksum)
    data[pos + 8:pos + 0x88] = crypt_words(plain, checksum)
    add_test_item(data, start, 0, item, 1)
    checksum = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, checksum)
    return bytes(data)


def stone_inputs():
    events = [{"start": f, "end": f + 6, "buttons": ["A"]}
              for f in range(4800, 6600, 120)]
    for frame, button in ((7000, "X"), (7100, "DOWN"), (7200, "DOWN"), (7300, "A")):
        events.append({"start": frame, "end": frame + 6, "buttons": [button]})
    events.append({"start": 7600, "end": 7606, "buttons": ["DOWN"]})
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in range(7800, 8400, 100)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in (12500, 12800, 13100)]
    events += [{"start": f, "end": f + 6, "buttons": ["B"]}
               for f in range(13500, 14700, 100)]
    for frame, button in ((15000, "X"), (15500, "DOWN"), (15800, "DOWN"),
                          (16300, "A"), (16600, "A"), (17000, "A"),
                          (17500, "A"), (18000, "A"), (18500, "A"), (19000, "A")):
        events.append({"start": frame, "end": frame + 6, "buttons": [button]})
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("save", type=Path)
    parser.add_argument("inputs", type=Path)
    parser.add_argument("--stone", choices=STONE_EVOLUTIONS, default="fire")
    args = parser.parse_args()
    with args.save.open("xb") as output:
        output.write(stone_fixture(args.source.read_bytes(), args.stone))
    with args.inputs.open("x") as output:
        json.dump(stone_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
