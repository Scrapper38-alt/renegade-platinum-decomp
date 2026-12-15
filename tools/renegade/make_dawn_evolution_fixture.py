#!/usr/bin/env python3
"""Prepare gender-dependent Dawn Stone tests using a local save."""

import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import (
    BAG_OFFSET, BLOCK_POSITIONS, PARTY_OFFSET, active_block_info, crypt_words,
)
from make_stone_evolution_fixture import FIRE_STONE, stone_fixture, stone_inputs

DAWN_STONE = 109
# Species and first ability IDs from the native game data.
SPECIES = {"snorunt": (361, 39), "kirlia": (281, 28)}


def dawn_fixture(source, species, gender):
    if species not in SPECIES or gender not in ("male", "female"):
        raise ValueError("Invalid species or gender")
    data = bytearray(stone_fixture(source))
    block = active_block_info(data, 0)
    start = block["start"]
    pos = start + PARTY_OFFSET + 8
    personality, _, checksum = struct.unpack_from("<IHH", data, pos)
    plain = bytearray(crypt_words(data[pos + 8:pos + 0x88], checksum))
    order = BLOCK_POSITIONS[((personality >> 13) & 31) % 24]
    a = order[0] * 32
    species_id, ability = SPECIES[species]
    struct.pack_into("<H", plain, a, species_id)
    plain[a + 13] = ability
    new_personality = (personality & ~0xff) | (0xc8 if gender == "male" else 0x60)
    party = crypt_words(data[pos + 0x88:pos + 0xec], personality)
    checksum = sum(word for (word,) in struct.iter_unpack("<H", plain)) & 0xffff
    struct.pack_into("<I", data, pos, new_personality)
    struct.pack_into("<H", data, pos + 6, checksum)
    data[pos + 8:pos + 0x88] = crypt_words(plain, checksum)
    data[pos + 0x88:pos + 0xec] = crypt_words(party, new_personality)
    bag = start + BAG_OFFSET
    for i in range(165):
        item_pos = bag + i * 4
        if struct.unpack_from("<H", data, item_pos)[0] == FIRE_STONE:
            struct.pack_into("<H", data, item_pos, DAWN_STONE)
            break
    else:
        raise ValueError("Missing test stone")
    crc = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, crc)
    return bytes(data)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("save", type=Path)
    parser.add_argument("inputs", type=Path)
    parser.add_argument("species", choices=SPECIES)
    parser.add_argument("gender", choices=("male", "female"))
    args = parser.parse_args()
    with args.save.open("xb") as output:
        output.write(dawn_fixture(args.source.read_bytes(), args.species, args.gender))
    with args.inputs.open("x") as output:
        json.dump(stone_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
