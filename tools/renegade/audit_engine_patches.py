#!/usr/bin/env python3
"""Inventory clean-to-reference ARM9 overlays and verify known patch sites."""

import argparse
import hashlib
import json
from pathlib import Path
import struct


def read_overlays(path):
    rom = path.read_bytes()
    table, length = struct.unpack_from("<II", rom, 0x50)
    fat = struct.unpack_from("<I", rom, 0x48)[0]
    if length % 32 or table + length > len(rom):
        raise ValueError("Invalid ARM9 overlay table")
    overlays = {}
    for pos in range(table, table + length, 32):
        ident, address, size, _, _, _, file_id, flags = struct.unpack_from("<8I", rom, pos)
        start, end = struct.unpack_from("<II", rom, fat + file_id * 8)
        if end > len(rom) or start > end:
            raise ValueError("Invalid overlay file bounds")
        overlays[ident] = (address, size, flags, rom[start:end])
    return overlays


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("clean", type=Path)
    parser.add_argument("target", type=Path)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    clean, target = read_overlays(args.clean), read_overlays(args.target)
    changed = []
    for ident in sorted(clean.keys() | target.keys()):
        if ident not in clean or ident not in target:
            changed.append({"id": ident, "missing_in": "clean" if ident not in clean else "target"})
            continue
        a, b = clean[ident], target[ident]
        if a == b:
            continue
        changed.append({
            "id": ident, "clean_address": hex(a[0]), "target_address": hex(b[0]),
            "clean_size": len(a[3]), "target_size": len(b[3]),
            "same_offset_byte_differences": sum(x != y for x, y in zip(a[3], b[3])),
            "clean_sha256": hashlib.sha256(a[3]).hexdigest(),
            "target_sha256": hashlib.sha256(b[3]).hexdigest(),
        })

    battle = target[16][3]
    chart_start = target[21][0] + len(clean[21][3])
    checks = {
        "obedience_compare_immediate_zero": (
            clean[16][3][0x13090:0x13092] == bytes.fromhex("0828")
            and battle[0x13090:0x13092] == bytes.fromhex("0028")
        ),
        "type_chart_pointers": all(
            struct.unpack_from("<I", battle, offset)[0] == chart_start + delta
            for offset, delta in [(0x19e60, 1), (0x19e64, 2), (0x1a18c, 0),
                                  (0x1a2b4, 0), (0x1a300, 1), (0x1a304, 2),
                                  (0x1a780, 0), (0x1a784, 1), (0x1a788, 2), (0x1a7d4, 0)]
        ),
        "intro_species_literals": all(
            clean[73][3][offset:offset + 2] == bytes.fromhex("ab01")
            and target[73][3][offset:offset + 2] == bytes.fromhex("8500")
            for offset in (0xf54, 0x1588)
        ),
    }
    report = {
        "changed_overlays": changed, "known_target_patch_checks": checks,
        "note": "Compares raw overlay files. Byte counts include relocation and layout changes. "
                "This checks reference patch sites, not equivalence of the rebuilt engine.",
    }
    output = json.dumps(report, indent=2) + "\n"
    if args.output:
        args.output.write_text(output)
    else:
        print(output, end="")
    if not all(checks.values()):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
