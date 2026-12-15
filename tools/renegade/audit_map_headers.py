#!/usr/bin/env python3
"""Compare native map headers in an uncompressed ARM9 build and reference ROM."""

import argparse
import json
import re
import struct
import subprocess
from pathlib import Path


FIELDS = (
    "areaData", "preloadedObjects", "mapMatrix", "scripts", "initScripts",
    "textBank", "musicDay", "musicNight", "encounters", "events",
    "locationName", "popupStyle", "weather", "cameraType", "flags",
)


def arm9_region(rom):
    offset, _, address, size = struct.unpack_from("<4I", rom, 0x20)
    if offset + size > len(rom):
        raise ValueError("invalid ARM9 bounds")
    return offset, address, size


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("reference", type=Path)
    parser.add_argument("rebuilt", type=Path)
    parser.add_argument("elf", type=Path, help="linked main.nef with sMapHeaders symbol")
    parser.add_argument("names", type=Path, help="generated/map_headers.txt")
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    parser.add_argument("--target-table-offset", type=lambda value: int(value, 0))
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    reference, rebuilt = args.reference.read_bytes(), args.rebuilt.read_bytes()
    roff, raddr, rsize = arm9_region(rebuilt)
    toff, _, tsize = arm9_region(reference)
    symbols = subprocess.run([args.nm, "-n", str(args.elf)], check=True,
                             capture_output=True, text=True).stdout
    match = re.search(r"^([0-9a-fA-F]+)\s+\w\s+sMapHeaders$", symbols, re.M)
    if not match:
        raise ValueError("sMapHeaders symbol not found")
    start = roff + int(match[1], 16) - raddr
    names = args.names.read_text().splitlines()
    size = 24 * len(names)
    if start < roff or start + size > roff + rsize:
        raise ValueError("rebuilt map header table outside ARM9")
    target_start = args.target_table_offset
    if target_start is None:
        signature = rebuilt[start:start + 96]
        target_start = reference.find(signature, toff, toff + tsize)
        if target_start < 0 or reference.find(signature, target_start + 1, toff + tsize) >= 0:
            raise ValueError("map header signature is absent or ambiguous; supply --target-table-offset")
    if target_start < toff or target_start + size > toff + tsize:
        raise ValueError("reference map header table outside ARM9")
    differences = []
    for i, name in enumerate(names):
        left = struct.unpack_from("<BB8H4BH", reference, target_start + 24 * i)
        right = struct.unpack_from("<BB8H4BH", rebuilt, start + 24 * i)
        fields = {field: {"reference": a, "rebuilt": b}
                  for field, a, b in zip(FIELDS, left, right) if a != b}
        if fields:
            differences.append({"index": i, "name": name, "fields": fields})
    report = {"total": len(names), "matching": len(names) - len(differences),
              "mismatches": differences}
    encoded = json.dumps(report, indent=2) + "\n"
    if args.output:
        args.output.write_text(encoded)
    else:
        print(encoded, end="")


if __name__ == "__main__":
    main()
