#!/usr/bin/env python3
"""Compare the native Pokémon icon palette table with the v1.3.0 reference."""

import argparse
import json
from pathlib import Path
import re
import struct
import subprocess


def arm9_data(path):
    rom = path.read_bytes()
    offset, _, base, size = struct.unpack_from("<4I", rom, 0x20)
    if offset + size > len(rom):
        raise ValueError("Invalid ARM9 bounds")
    return rom[offset:offset + size], base


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path)
    parser.add_argument("rebuilt", type=Path)
    parser.add_argument("elf", type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    parser.add_argument("--target-address", type=lambda x: int(x, 0), default=0x020F0780,
                        help="table address in the v1.3.0 US reference")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    target, target_base = arm9_data(args.target)
    rebuilt, rebuilt_base = arm9_data(args.rebuilt)
    symbols = subprocess.run([args.nm, "-S", "-a", str(args.elf)], check=True,
                             capture_output=True, text=True).stdout
    symbol = re.search(r"^([0-9a-fA-F]+)\s+([0-9a-fA-F]+)\s+\w\s+sPokemonIconPaletteIndex$", symbols, re.M)
    if not symbol:
        raise ValueError("sPokemonIconPaletteIndex symbol not found")
    size = int(symbol[2], 16)
    left = args.target_address - target_base
    right = int(symbol[1], 16) - rebuilt_base
    if min(left, right) < 0 or left + size > len(target) or right + size > len(rebuilt):
        raise ValueError("Palette table outside ARM9")
    mismatches = [{"index": i, "target": x, "rebuilt": y}
                  for i, (x, y) in enumerate(zip(target[left:left + size], rebuilt[right:right + size]))
                  if x != y]
    report = {"entries": size, "matching": size - len(mismatches), "mismatches": mismatches}
    encoded = json.dumps(report, indent=2) + "\n"
    if args.output:
        args.output.write_text(encoded)
    else:
        print(encoded, end="")
    if mismatches:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
