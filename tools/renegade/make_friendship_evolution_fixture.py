#!/usr/bin/env python3
"""Prepare a Budew friendship evolution test in the Logan battle."""

import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import BLOCK_POSITIONS, PARTY_OFFSET, active_block_info, crypt_words
from make_trainer_test_fixture import evolution_save_inputs, make_fixture


def friendship_fixture(source, friendship):
    if not 0 <= friendship <= 255:
        raise ValueError("Friendship must be between 0 and 255")
    data = bytearray(make_fixture(source, evolve=True))
    block = active_block_info(data, 0)
    start = block["start"]
    pos = start + PARTY_OFFSET + 8
    personality, _, checksum = struct.unpack_from("<IHH", data, pos)
    plain = bytearray(crypt_words(data[pos + 8:pos + 0x88], checksum))
    order = BLOCK_POSITIONS[((personality >> 13) & 31) % 24]
    a = order[0] * 32
    b = order[1] * 32
    # Budew shares Turtwig's medium-slow experience curve.
    struct.pack_into("<H", plain, a, 406)
    plain[a + 12] = friendship
    plain[a + 13] = 38  # Poison Point
    # Leave room for moves offered by Budew and Roselia during evolution.
    struct.pack_into("<3H", plain, b + 2, 0, 0, 0)
    plain[b + 9:b + 12] = bytes(3)
    plain[b + 15] &= 0x03
    checksum = sum(word for (word,) in struct.iter_unpack("<H", plain)) & 0xffff
    struct.pack_into("<H", data, pos + 6, checksum)
    data[pos + 8:pos + 0x88] = crypt_words(plain, checksum)
    crc = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, crc)
    return bytes(data)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("save", type=Path)
    parser.add_argument("inputs", type=Path)
    parser.add_argument("friendship", type=int)
    args = parser.parse_args()
    with args.save.open("xb") as output:
        output.write(friendship_fixture(args.source.read_bytes(), args.friendship))
    with args.inputs.open("x") as output:
        json.dump(evolution_save_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
