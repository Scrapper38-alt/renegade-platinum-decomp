#!/usr/bin/env python3
"""Compare GTS level selection writes for all selectable entries in both ROMs."""

import argparse
from pathlib import Path
import struct

from audit_engine_patches import read_overlays
from audit_symbol_relocations import symbols
from verify_engine_reconstruction import normalize_thumb_calls
from verify_gts_level_lookup import execute


def verify(build, target, map_path):
    group = symbols(map_path)["gts_application"]

    def symbol(name):
        matches = [row for row in group if row[3] == name]
        if len(matches) != 1:
            raise ValueError(f"Missing or ambiguous symbol {name}")
        return matches[0][:2]

    base, _, _, data = read_overlays(build)[94]
    target_base, _, _, target_data = read_overlays(target)[94]
    address, size = symbol("GTS_SetLevelRequirement")
    offset = address - base
    if size != 0x3c or not 0 <= offset <= len(data) - size:
        raise ValueError("Invalid selection function bounds")
    code = data[offset:offset + size]
    pos = target_data.find(code[:16])
    if pos < 0 or target_data.find(code[:16], pos + 1) != -1 or pos + size > len(target_data):
        raise ValueError("Missing or ambiguous reference selection function")
    other_code = target_data[pos:pos + size]
    if normalize_thumb_calls(code[:0x34]) != normalize_thumb_calls(other_code[:0x34]):
        raise ValueError("Selection instructions differ")

    pointers = struct.unpack_from("<II", code, 0x34)
    other_pointers = struct.unpack_from("<II", other_code, 0x34)
    tables, other_tables = [], []
    for name, pointer, other_pointer in zip(
            ("gtsLevelPreferenceMessages", "gtsLevelRangeMessages"), pointers, other_pointers):
        start, length = symbol(name)
        a, b = start - base, other_pointer - target_base
        if (pointer != start or length % 8 or not 0 <= a <= len(data) - length
                or not 0 <= b <= len(target_data) - length):
            raise ValueError(f"Invalid table {name}")
        left, right = data[a:a + length], target_data[b:b + length]
        if left != right:
            raise ValueError(f"Different table {name}")
        tables.append((start, left))
        other_tables.append((other_pointer, right))

    lookup_address, lookup_size = symbol("GTS_FindLevelMessageIndex")
    lookup_offset = lookup_address - base
    if lookup_size != 0x44 or not 0 <= lookup_offset <= len(data) - lookup_size:
        raise ValueError("Invalid lookup bounds")
    lookup = data[lookup_offset:lookup_offset + lookup_size]
    lookup_pos = target_data.find(lookup[:0x3c])
    if (lookup_pos < 0 or target_data.find(lookup[:0x3c], lookup_pos + 1) != -1
            or lookup_pos + lookup_size > len(target_data)):
        raise ValueError("Missing or ambiguous reference lookup")
    other_lookup = target_data[lookup_pos:lookup_pos + lookup_size]
    if (struct.unpack_from("<II", lookup, 0x3c) != pointers
            or struct.unpack_from("<II", other_lookup, 0x3c) != other_pointers):
        raise ValueError("Selection and lookup tables differ")

    cases = 0
    destination = 0x02300000
    for mode, (_, table) in enumerate(tables):
        # The final entry is Cancel and is not passed to the setter.
        for index in range(len(table) // 8 - 1):
            _, low, high = struct.unpack_from("<ihh", table, index * 8)
            expected = bytearray(b"\xa5" * 8)
            expected[3:5] = bytes((low & 255, high & 255))
            outputs = []
            for routine, entry, memory in ((code, address, tables),
                                           (other_code, target_base + pos, other_tables)):
                output = bytearray(b"\xa5" * 8)
                execute(routine, entry, [*memory, (destination, output)], destination, index, mode)
                outputs.append(output)
            if outputs[0] != expected or outputs[1] != expected:
                raise ValueError(f"Selection mismatch for mode {mode}, index {index}")
            for routine, entry, memory in ((lookup, lookup_address, tables),
                                           (other_lookup, target_base + lookup_pos, other_tables)):
                if execute(routine, entry, memory, low, high, mode) != index:
                    raise ValueError(f"Round-trip mismatch for mode {mode}, index {index}")
            cases += 1
    return cases


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "target", "map"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    print(f"{verify(args.build, args.target, args.map)} matching level selections")


if __name__ == "__main__":
    main()
