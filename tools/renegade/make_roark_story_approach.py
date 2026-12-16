#!/usr/bin/env python3
"""Prepare a healed, legal-move Turtwig at the Oreburgh Gym entrance for testing."""

import argparse
import binascii
from pathlib import Path
import struct

from make_trainer_test_fixture import COMMUNICATION_CLUB_ACCESSIBLE

from compare_save_contents import (
    BLOCK_POSITIONS, FIELD_OFFSET, FLAGS_OFFSET, VARIABLE_COUNT, PARTY_OFFSET, active_block_info,
    crypt_words, decode_party_mon,
)

OREBURGH_GYM = 47
RAZOR_LEAF = 75
RAZOR_LEAF_PP = 25


def story_approach_fixture(source):
    data = bytearray(source)
    block = active_block_info(data, 0)
    start = block["start"]
    pos = start + PARTY_OFFSET + 8
    mon = bytearray(data[pos:pos + 0xec])
    info = decode_party_mon(mon)
    if info["species"] != 387 or info["level"] < 8:
        raise ValueError("The first party Pokémon must be Turtwig at level 8 or above")
    personality, _, checksum = struct.unpack_from("<IHH", mon)
    plain = bytearray(crypt_words(mon[8:0x88], checksum))
    order = BLOCK_POSITIONS[((personality >> 13) & 31) % 24]
    move_block = order[1] * 32
    # Razor Leaf is learned at level 8 in the reconstructed Turtwig learnset.
    struct.pack_into("<H", plain, move_block, RAZOR_LEAF)
    plain[move_block + 8] = RAZOR_LEAF_PP
    plain[move_block + 12] &= ~3
    checksum = sum(word for (word,) in struct.iter_unpack("<H", plain)) & 0xffff
    struct.pack_into("<H", mon, 6, checksum)
    mon[8:0x88] = crypt_words(plain, checksum)
    party = bytearray(crypt_words(mon[0x88:], personality))
    max_hp = struct.unpack_from("<H", party, 8)[0]
    struct.pack_into("<H", party, 6, max_hp)
    mon[0x88:] = crypt_words(party, personality)
    data[pos:pos + 0xec] = mon
    struct.pack_into("<5i", data, start + FIELD_OFFSET + 0x3c, OREBURGH_GYM, -1, 5, 23, 0)
    flag = COMMUNICATION_CLUB_ACCESSIBLE
    data[start + FLAGS_OFFSET + VARIABLE_COUNT * 2 + flag // 8] |= 1 << (flag % 8)
    checksum = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, checksum)
    return bytes(data)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    with args.output.open("xb") as output:
        output.write(story_approach_fixture(args.source.read_bytes()))


if __name__ == "__main__":
    main()
