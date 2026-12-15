#!/usr/bin/env python3
"""Compare specialty shop inventories and Game Corner prizes with v1.3.0 Complete."""

import argparse
import json
from pathlib import Path
import re
import struct
import subprocess


def arm9(path):
    rom = path.read_bytes()
    offset, _, base, size = struct.unpack_from("<4I", rom, 0x20)
    if offset + size > len(rom):
        raise ValueError("Invalid ARM9 bounds")
    return rom[offset:offset + size], base


def read(data, base, address, fmt):
    offset = address - base
    if offset < 0 or offset + struct.calcsize(fmt) > len(data):
        raise ValueError(f"Address outside ARM9: {address:#x}")
    return struct.unpack_from(fmt, data, offset)


def inventory(data, base, address):
    pointer, = read(data, base, address, "<I")
    items = []
    for i in range(64):
        item, = read(data, base, pointer + 2 * i, "<H")
        if item == 0xffff:
            return items
        items.append(item)
    raise ValueError("Unterminated inventory")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path)
    parser.add_argument("rebuilt", type=Path)
    parser.add_argument("elf", type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    target, target_base = arm9(args.target)
    rebuilt, rebuilt_base = arm9(args.rebuilt)
    symbols = subprocess.check_output([args.nm, "-S", "-a", str(args.elf)], text=True)

    def symbol(pattern):
        match = re.search(r"^([0-9a-fA-F]+)\s+([0-9a-fA-F]+)\s+\w\s+" + pattern + r"$", symbols, re.M)
        if not match:
            raise ValueError(f"Missing symbol {pattern}")
        return int(match[1], 16), int(match[2], 16)

    shops, size = symbol("PokeMartSpecialties")
    names = (Path(__file__).resolve().parents[2] / "generated/mart_specialties_id.txt").read_text().splitlines()
    if size != len(names) * 4:
        raise ValueError("Unexpected specialty table size")
    # Fixed addresses refer to the US v1.3.0 Complete reference only.
    target_shops = target_base + 0x100b1c
    differences = []
    for i, name in enumerate(names):
        expected = inventory(target, target_base, target_shops + 4 * i)
        actual = inventory(rebuilt, rebuilt_base, shops + 4 * i)
        if expected != actual:
            differences.append({"shop": name, "target": expected, "rebuilt": actual})
    prizes, prize_size = symbol(r"sGameCornerPrizeData\$[0-9]+")
    if prize_size != 19 * 4:
        raise ValueError("Unexpected Game Corner prize table size")
    prize_differences = []
    for i in range(19):
        expected = read(target, target_base, 0x020ec018 + i * 4, "<HH")
        actual = read(rebuilt, rebuilt_base, prizes + i * 4, "<HH")
        if expected != actual:
            prize_differences.append({"index": i, "target": expected, "rebuilt": actual})
    common, common_size = symbol("PokeMartCommonItems")
    if common_size % 4:
        raise ValueError("Unexpected common item table size")
    common_differences = []
    for i in range(common_size // 4):
        expected = read(target, target_base, target_base + 0xebafc + 4 * i, "<HH")
        actual = read(rebuilt, rebuilt_base, common + 4 * i, "<HH")
        if expected != actual:
            common_differences.append({"index": i, "target": expected, "rebuilt": actual})
    extra_stocks = {}
    for name, count, target_offset in [
        ("VeilstoneDeptStoreDecorationStocks", 2, 0x100af8),
        ("SunyshoreMarketDailyStocks", 7, 0x100b00),
    ]:
        table, table_size = symbol(name)
        if table_size != count * 4:
            raise ValueError(f"Unexpected table size: {name}")
        mismatches = []
        for i in range(count):
            expected = inventory(target, target_base, target_base + target_offset + 4 * i)
            actual = inventory(rebuilt, rebuilt_base, table + 4 * i)
            if expected != actual:
                mismatches.append({"index": i, "target": expected, "rebuilt": actual})
        extra_stocks[name] = {"total": count, "matching": count - len(mismatches),
                              "mismatches": mismatches}
    report = {"shops": len(names), "matching_shops": len(names) - len(differences),
              "shop_mismatches": differences, "prizes": 19,
              "matching_prizes": 19 - len(prize_differences), "prize_mismatches": prize_differences, "common_items": common_size // 4,
              "common_item_mismatches": common_differences, "extra_stocks": extra_stocks}
    encoded = json.dumps(report, indent=2) + "\n"
    if args.output:
        args.output.write_text(encoded)
    else:
        print(encoded, end="")
    if differences or prize_differences or common_differences or any(x["mismatches"] for x in extra_stocks.values()):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
