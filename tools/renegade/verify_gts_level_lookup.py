#!/usr/bin/env python3
"""Execute the GTS level lookup in both ROMs over all level pairs 0–100."""

import argparse
from pathlib import Path
import struct

from audit_engine_patches import read_overlays
from audit_symbol_relocations import symbols


def execute(code, entry, tables, min_level, max_level, is_range):
    """Run only the Thumb instructions used by this leaf function."""
    r = [min_level & 0xffffffff, max_level & 0xffffffff, int(is_range)] + [0] * 13
    pc = entry
    stack = []
    n = z = c = v = False

    def read(address, size):
        for start, data in [(entry, code), *tables]:
            offset = address - start
            if 0 <= offset <= len(data) - size:
                return int.from_bytes(data[offset:offset + size], "little")
        raise ValueError(f"Unexpected read at {address:#x}")

    def write_byte(address, value):
        for start, data in tables:
            offset = address - start
            if isinstance(data, bytearray) and 0 <= offset < len(data):
                data[offset] = value & 255
                return
        raise ValueError(f"Unexpected write at {address:#x}")

    def compare(a, b):
        result = (a - b) & 0xffffffff
        return bool(result & 0x80000000), result == 0, a >= b, bool((a ^ b) & (a ^ result) & 0x80000000)

    for _ in range(256):
        op = read(pc, 2)
        next_pc = pc + 2
        if op == 0x4770:  # bx lr
            if stack:
                raise ValueError("Unbalanced stack")
            return r[0]
        if op & 0xfe00 == 0xb400:  # push low registers, optionally lr
            stack.append(([(i, r[i]) for i in range(8) if op & (1 << i)], bool(op & 0x100)))
        elif op & 0xfe00 == 0xbc00:  # pop low registers, optionally pc
            if not stack:
                raise ValueError("Empty stack")
            saved, has_lr = stack.pop()
            if ([i for i in range(8) if op & (1 << i)] != [i for i, _ in saved]
                    or bool(op & 0x100) != has_lr):
                raise ValueError("Mismatched register list")
            for i, value in saved:
                r[i] = value
            if op & 0x100:
                if stack:
                    raise ValueError("Unbalanced stack")
                return r[0]
        elif op & 0xf800 == 0x2800:  # cmp immediate
            n, z, c, v = compare(r[(op >> 8) & 7], op & 255)
        elif op & 0xffc0 == 0x4280:  # cmp registers
            n, z, c, v = compare(r[op & 7], r[(op >> 3) & 7])
        elif op & 0xf800 == 0x2000:  # movs immediate
            r[(op >> 8) & 7] = op & 255
        elif op & 0xf800 == 0x4800:  # ldr literal
            r[(op >> 8) & 7] = read(((pc + 4) & ~3) + (op & 255) * 4, 4)
        elif op & 0xfe00 == 0x5e00:  # ldrsh register offset
            value = read(r[(op >> 3) & 7] + r[(op >> 6) & 7], 2)
            r[op & 7] = (value if value < 0x8000 else value - 0x10000) & 0xffffffff
        elif op & 0xf800 == 0x0000:  # lsls immediate
            r[op & 7] = (r[(op >> 3) & 7] << ((op >> 6) & 31)) & 0xffffffff
        elif op & 0xfe00 == 0x1800:  # adds register
            r[op & 7] = (r[(op >> 3) & 7] + r[(op >> 6) & 7]) & 0xffffffff
        elif op & 0xf800 == 0x7000:  # strb immediate
            write_byte(r[(op >> 3) & 7] + ((op >> 6) & 31), r[op & 7])
        elif op & 0xfe00 == 0x1c00:  # adds register and immediate
            r[op & 7] = (r[(op >> 3) & 7] + ((op >> 6) & 7)) & 0xffffffff
        elif op & 0xf800 == 0x3000:  # adds immediate
            dest = (op >> 8) & 7
            r[dest] = (r[dest] + (op & 255)) & 0xffffffff
        elif op & 0xf000 == 0xd000:
            condition = (op >> 8) & 15
            conditions = {1: not z, 3: not c, 11: n != v, 13: z or n != v}
            if condition not in conditions:
                raise ValueError(f"Unsupported condition {condition}")
            if conditions[condition]:
                delta = op & 255
                next_pc = pc + 4 + 2 * (delta if delta < 128 else delta - 256)
        elif op & 0xf800 == 0xe000:
            delta = op & 0x7ff
            next_pc = pc + 4 + 2 * (delta if delta < 1024 else delta - 2048)
        else:
            raise ValueError(f"Unexpected instruction {op:04x} at {pc:#x}")
        pc = next_pc
    raise ValueError("Lookup did not return")


def verify(build, target, map_path):
    group = symbols(map_path)["gts_application"]
    names = ("GTS_FindLevelMessageIndex", "gtsLevelPreferenceMessages", "gtsLevelRangeMessages")
    records = []
    for name in names:
        matches = [row for row in group if row[3] == name]
        if len(matches) != 1:
            raise ValueError(f"Missing or ambiguous symbol {name}")
        records.append(matches[0][:2])
    (entry, size), *table_records = records
    base, _, _, data = read_overlays(build)[94]
    target_base, _, _, target_data = read_overlays(target)[94]
    offset = entry - base
    if not 0 <= offset <= len(data) - size or size != 0x44:
        raise ValueError("Unexpected lookup bounds")
    code = data[offset:offset + size]
    # The instruction prefix is unique in this overlay. The final words are
    # relocated table pointers and are checked against the actual table bytes.
    prefix = code[:0x3c]
    pos = target_data.find(prefix)
    if pos < 0 or target_data.find(prefix, pos + 1) != -1 or pos + size > len(target_data):
        raise ValueError("Reference lookup is missing or ambiguous")
    other_code = target_data[pos:pos + size]
    pointers = struct.unpack_from("<II", code, 0x3c)
    other_pointers = struct.unpack_from("<II", other_code, 0x3c)
    tables, other_tables = [], []
    for (address, length), pointer, other_pointer in zip(table_records, pointers, other_pointers):
        a, b = address - base, other_pointer - target_base
        if (pointer != address or length % 8 or not 0 <= a <= len(data) - length
                or not 0 <= b <= len(target_data) - length):
            raise ValueError("Invalid level table")
        left, right = data[a:a + length], target_data[b:b + length]
        if left != right:
            raise ValueError("Level table differs")
        tables.append((address, left))
        other_tables.append((other_pointer, right))
    cases = 0
    for mode in (0, 1):
        table = tables[mode][1]
        entries = [struct.unpack_from("<ihh", table, i) for i in range(0, len(table), 8)]
        # The final entry is the Cancel menu option and is not searched.
        for low in range(101):
            for high in range(101):
                expected = next((i for i, (_, a, b) in enumerate(entries[:-1])
                                 if (a, b) == (low, high)), 0)
                left = execute(code, entry, tables, low, high, mode)
                right = execute(other_code, target_base + pos, other_tables, low, high, mode)
                if left != expected or right != expected:
                    raise ValueError(f"Mismatch for {low}, {high}, {mode}: {left}, {right}, expected {expected}")
                cases += 1
    return cases


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "target", "map"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    print(f"{verify(args.build, args.target, args.map)} matching level lookups")


if __name__ == "__main__":
    main()
