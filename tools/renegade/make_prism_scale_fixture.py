#!/usr/bin/env python3
"""Prepare a Feebas Prism Scale test in the in-game bag."""

import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import (
    BAG_OFFSET, BLOCK_POSITIONS, PARTY_OFFSET, active_block_info, crypt_words, inspect_contents,
)
from make_stone_evolution_fixture import FIRE_STONE, stone_fixture, stone_inputs

FEEBAS = 349
MILOTIC = 350
PRISM_SCALE = 429  # ITEM_LOOT_SACK in the original item ID table
SWIFT_SWIM = 33


def prism_fixture(source, prepared=False):
    if prepared:
        contents = inspect_contents(source)
        if (not contents["party"] or contents["party"][0]["species"] != 133
                or [FIRE_STONE, 1] not in contents["bag"][0]):
            raise ValueError("Prepared save must contain Eevee and one Fire Stone")
    data = bytearray(source if prepared else stone_fixture(source))
    block = active_block_info(data, 0)
    start = block["start"]
    pos = start + PARTY_OFFSET + 8
    personality, _, checksum = struct.unpack_from("<IHH", data, pos)
    plain = bytearray(crypt_words(data[pos + 8:pos + 0x88], checksum))
    order = BLOCK_POSITIONS[((personality >> 13) & 31) % 24]
    block_a = order[0] * 32
    struct.pack_into("<H", plain, block_a, FEEBAS)
    plain[block_a + 13] = SWIFT_SWIM
    # Level 19 has no Milotic level-up move. Match the erratic growth table.
    struct.pack_into("<I", plain, block_a + 8, 11111)
    party = bytearray(crypt_words(data[pos + 0x88:pos + 0xec], personality))
    party[4] = 19
    data[pos + 0x88:pos + 0xec] = crypt_words(party, personality)
    checksum = sum(word for (word,) in struct.iter_unpack("<H", plain)) & 0xffff
    struct.pack_into("<H", data, pos + 6, checksum)
    data[pos + 8:pos + 0x88] = crypt_words(plain, checksum)
    bag = start + BAG_OFFSET
    for i in range(165):
        item_pos = bag + i * 4
        if struct.unpack_from("<H", data, item_pos)[0] == FIRE_STONE:
            struct.pack_into("<H", data, item_pos, PRISM_SCALE)
            break
    else:
        raise ValueError("Missing test item")
    crc = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, crc)
    return bytes(data)


def prism_inputs():
    return stone_inputs()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "save", "inputs"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--prepared", action="store_true", help="Use an existing Eevee and Fire Stone test save")
    args = parser.parse_args()
    with args.save.open("xb") as output:
        output.write(prism_fixture(args.source.read_bytes(), args.prepared))
    with args.inputs.open("x") as output:
        json.dump(prism_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
