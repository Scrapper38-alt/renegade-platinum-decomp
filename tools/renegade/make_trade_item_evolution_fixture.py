#!/usr/bin/env python3
"""Prepare item-use alternatives to held-item trade evolutions."""

import argparse
import binascii
import csv
import json
from pathlib import Path
import struct

from compare_save_contents import (
    BAG_OFFSET, BLOCK_POSITIONS, PARTY_OFFSET, active_block_info, crypt_words, inspect_contents,
)
from make_stone_evolution_fixture import FIRE_STONE, stone_fixture, stone_inputs

# Species, first ability, item, target, growth table column.
CASES = {
    "clamperl_huntail": (366, 75, 226, 367, "erratic"),
    "clamperl_gorebyss": (366, 75, 227, 368, "erratic"),
    "magmar": (126, 49, 323, 467, "medium_fast"),
    "electabuzz": (125, 9, 322, 466, "medium_fast"),
    "dusclops": (356, 119, 325, 477, "fast"),
    "onix": (95, 69, 233, 208, "medium_fast"),
    "poliwhirl": (61, 11, 221, 186, "medium_slow"),
    "porygon": (137, 36, 252, 233, "medium_fast"),
    "porygon2": (233, 36, 324, 474, "medium_fast"),
    "rhydon": (112, 69, 321, 464, "slow"),
    "scyther": (123, 101, 233, 212, "medium_fast"),
    "seadra": (117, 38, 235, 230, "medium_fast"),
    "slowpoke": (79, 12, 221, 199, "medium_fast"),
}
GROWTH_TABLE = Path(__file__).resolve().parents[2] / "res/pokemon/.shared/exp_tables.csv"


def trade_item_fixture(source, case, prepared=False):
    return item_fixture(source, CASES[case], prepared=prepared)


def item_fixture(source, case, prepared=False, level=18):
    species, ability, item, _, growth = case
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
    a = BLOCK_POSITIONS[((personality >> 13) & 31) % 24][0] * 32
    struct.pack_into("<H", plain, a, species)
    plain[a + 13] = ability
    with GROWTH_TABLE.open() as table:
        experience = next(int(row[growth]) for row in csv.DictReader(table) if int(row["level"]) == level)
    struct.pack_into("<I", plain, a + 8, experience)
    party = bytearray(crypt_words(data[pos + 0x88:pos + 0xec], personality))
    party[4] = level
    data[pos + 0x88:pos + 0xec] = crypt_words(party, personality)
    checksum = sum(word for (word,) in struct.iter_unpack("<H", plain)) & 0xffff
    struct.pack_into("<H", data, pos + 6, checksum)
    data[pos + 8:pos + 0x88] = crypt_words(plain, checksum)
    bag = start + BAG_OFFSET
    for i in range(165):
        item_pos = bag + i * 4
        if struct.unpack_from("<H", data, item_pos)[0] == FIRE_STONE:
            struct.pack_into("<H", data, item_pos, item)
            break
    else:
        raise ValueError("Missing test item")
    crc = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, crc)
    return bytes(data)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "save", "inputs"):
        parser.add_argument(name, type=Path)
    parser.add_argument("case", choices=CASES)
    parser.add_argument("--prepared", action="store_true", help="Use an Eevee and Fire Stone test save")
    args = parser.parse_args()
    with args.save.open("xb") as output:
        output.write(trade_item_fixture(args.source.read_bytes(), args.case, args.prepared))
    with args.inputs.open("x") as output:
        json.dump(stone_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
