#!/usr/bin/env python3
"""Prepare Nincada evolution with or without a spare Poké Ball."""

import argparse
import binascii
import csv
import json
from pathlib import Path
import struct

from compare_save_contents import BLOCK_POSITIONS, PARTY_OFFSET, active_block_info, crypt_words
from make_hooh_test_fixture import add_test_item
from make_stone_evolution_fixture import stone_inputs
from make_trainer_test_fixture import level_turtwig_for_test, make_fixture
from make_trade_item_evolution_fixture import GROWTH_TABLE


def nincada_inputs():
    # Switch from the items pocket to the medicine pocket.
    events = stone_inputs()
    for event in events:
        if event["start"] == 7600:
            event["buttons"] = ["RIGHT"]
    return events


def nincada_fixture(source, with_ball=True, full_party=False):
    data = bytearray(make_fixture(source))
    block = active_block_info(data, 0)
    start = block["start"]
    pos = start + PARTY_OFFSET + 8
    mon = bytearray(level_turtwig_for_test(data[pos:pos + 0xec], 20, first_move=(57, 99)))
    personality, _, checksum = struct.unpack_from("<IHH", mon)
    plain = bytearray(crypt_words(mon[8:0x88], checksum))
    a = BLOCK_POSITIONS[((personality >> 13) & 31) % 24][0] * 32
    struct.pack_into("<H", plain, a, 290)  # Nincada
    plain[a + 13] = 14  # Compound Eyes
    with GROWTH_TABLE.open() as table:
        threshold = next(int(row["erratic"]) for row in csv.DictReader(table) if row["level"] == "21")
    struct.pack_into("<I", plain, a + 8, threshold - 1)
    checksum = sum(word for (word,) in struct.iter_unpack("<H", plain)) & 0xffff
    struct.pack_into("<H", mon, 6, checksum)
    mon[8:0x88] = crypt_words(plain, checksum)
    data[pos:pos + 0xec] = mon
    if full_party:
        _, count = struct.unpack_from("<ii", data, start + PARTY_OFFSET)
        if count != 1:
            raise ValueError("Full-party fixture requires exactly one starting Pokémon")
        # Preserve the original party member in the remaining slots.
        original = source[active_block_info(source, 0)["start"] + PARTY_OFFSET + 8:]
        for slot in range(1, 6):
            slot_pos = pos + slot * 0xec
            data[slot_pos:slot_pos + 0xec] = original[:0xec]
        struct.pack_into("<i", data, start + PARTY_OFFSET + 4, 6)
    if with_ball:
        add_test_item(data, start, 6, 4, 1)
    add_test_item(data, start, 4, 50, 1)
    crc = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, crc)
    return bytes(data)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "save", "inputs"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--without-ball", action="store_true")
    parser.add_argument("--full-party", action="store_true")
    args = parser.parse_args()
    with args.save.open("xb") as output:
        output.write(nincada_fixture(args.source.read_bytes(), not args.without_ball, args.full_party))
    with args.inputs.open("x") as output:
        json.dump(nincada_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
