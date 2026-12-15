#!/usr/bin/env python3
"""Prepare a Kadabra level-evolution battle against Logan."""

import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import BLOCK_POSITIONS, PARTY_OFFSET, active_block_info, crypt_words
from make_trainer_test_fixture import evolution_save_inputs, level_turtwig_for_test, make_fixture

KADABRA = 64
MAGIC_GUARD = 98


def kadabra_fixture(source):
    data = bytearray(make_fixture(source))
    block = active_block_info(data, 0)
    start = block["start"]
    pos = start + PARTY_OFFSET + 8
    mon = bytearray(level_turtwig_for_test(data[pos:pos + 0xec], 35, first_move=(57, 99)))
    personality, _, checksum = struct.unpack_from("<IHH", mon)
    plain = bytearray(crypt_words(mon[8:0x88], checksum))
    order = BLOCK_POSITIONS[((personality >> 13) & 31) % 24]
    a = order[0] * 32
    struct.pack_into("<H", plain, a, KADABRA)
    plain[a + 13] = MAGIC_GUARD
    # One point below level 36 on the shared medium-slow growth curve.
    level = 36
    experience = (6 * level ** 3) // 5 - 15 * level ** 2 + 100 * level - 140 - 1
    struct.pack_into("<I", plain, a + 8, experience)
    checksum = sum(word for (word,) in struct.iter_unpack("<H", plain)) & 0xffff
    struct.pack_into("<H", mon, 6, checksum)
    mon[8:0x88] = crypt_words(plain, checksum)
    data[pos:pos + 0xec] = mon
    crc = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, crc)
    return bytes(data)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "save", "inputs"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    with args.save.open("xb") as output:
        output.write(kadabra_fixture(args.source.read_bytes()))
    with args.inputs.open("x") as output:
        json.dump(evolution_save_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
