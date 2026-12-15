#!/usr/bin/env python3
"""Account for clean-to-reference byte changes in US GTS overlay 94."""

import argparse
from collections import Counter
import json
from pathlib import Path
import struct

from audit_engine_patches import read_overlays
from verify_engine_reconstruction import thumb_call_targets


def map_offset(offset):
    """Map the known US Rev 0 layout after two removed Thumb halfwords."""
    if offset >= 0xb2c0 or offset < 0x32ce:
        return offset
    if 0x32ce <= offset < 0x32d0 or 0x32de <= offset < 0x32e0:
        return None
    return offset - (2 if offset < 0x32de else 4)


def halfword(data, offset):
    return struct.unpack_from("<H", data, offset)[0]


def word(data, offset):
    return struct.unpack_from("<I", data, offset)[0]


def audit(clean, target):
    base, _, _, original = clean
    target_base, _, _, rebuilt = target
    if base != target_base or len(original) != 0xb980 or len(rebuilt) != len(original):
        raise ValueError("Unexpected US overlay 94 layout")
    if original[0x32ce:0x32d0] != bytes.fromhex("1035"):
        raise ValueError("Expected clean GTS instruction is missing")
    if original[0x32de:0x32e0] != bytes.fromhex("c046"):
        raise ValueError("Expected clean alignment instruction is missing")
    if rebuilt[0xb2bc:0xb2c0] != bytes(4):
        raise ValueError("Expected target alignment padding is missing")

    def relocate(address):
        if base <= address < base + len(original):
            mapped = map_offset(address - base)
            return None if mapped is None else base + mapped
        return address

    def call_target(data, offset):
        if offset + 4 > len(data):
            return None
        return dict(thumb_call_targets(data[offset:offset + 4], base + offset)).get(0)

    counts = Counter()
    unknown = []
    i = 0
    while i + 2 <= len(original):
        j = map_offset(i)
        if j is None:
            counts["removed_halfwords"] += 2
            i += 2
            continue
        if j + 2 > len(rebuilt):
            raise ValueError("Mapped offset is outside target")
        if i % 4 == j % 4 == 0 and i + 4 <= len(original) and j + 4 <= len(rebuilt):
            a, b = word(original, i), word(rebuilt, j)
            if a != b and relocate(a) == b:
                counts["relocated_words"] += 4
                i += 4
                continue
        a, b = call_target(original, i), call_target(rebuilt, j)
        if a is not None and b is not None and relocate(a) == b:
            counts["matching_or_relocated_calls"] += 4
            i += 4
            continue
        u, v = halfword(original, i), halfword(rebuilt, j)
        if u == v:
            counts["equal_halfwords"] += 2
            i += 2
            continue
        if u & 0xf800 == v & 0xf800 == 0xe000:
            def destination(value, offset):
                delta = (value & 0x7ff) * 2
                return base + offset + 4 + (delta - 4096 if delta & 2048 else delta)
            if relocate(destination(u, i)) == destination(v, j):
                counts["relocated_branches"] += 2
                i += 2
                continue
        if u & 0xf800 == 0x4800 and v & 0xff00 == u & 0xff00:
            p = ((i + 4) & ~3) + (u & 255) * 4
            q = ((j + 4) & ~3) + (v & 255) * 4
            if map_offset(p) == q:
                counts["relocated_literal_loads"] += 2
                i += 2
                continue
        unknown.append({"clean_offset": hex(i), "target_offset": hex(j),
                        "clean": hex(u), "target": hex(v)})
        counts["unexplained_halfwords"] += 2
        i += 2
    return {"overlay": 94, "clean_bytes": len(original), "target_bytes": len(rebuilt),
            "classified_clean_bytes": dict(counts), "target_padding_bytes": 4,
            "unexplained": unknown,
            "note": "Layout and relocation diagnostics for this reference. Equal halfwords and "
                    "recognized relocations do not establish full semantic equivalence."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("clean", type=Path)
    parser.add_argument("target", type=Path)
    args = parser.parse_args()
    result = audit(read_overlays(args.clean)[94], read_overlays(args.target)[94])
    print(json.dumps(result, indent=2))
    if result["unexplained"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
