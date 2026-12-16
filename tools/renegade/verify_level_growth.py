#!/usr/bin/env python3
"""Execute SpeciesData_GetLevelAt with both ROMs' growth tables."""
import argparse
from bisect import bisect_right
import json
from pathlib import Path
import struct

from audit_overlay_relocations import thumb_call
from audit_symbol_relocations import symbols
from nds_diff import parse_fnt


def read_rom_file(path, name):
    with path.open("rb") as f:
        header = f.read(512)
        fnt, length, fat, fat_length = struct.unpack_from("<4I", header, 0x40)
        f.seek(fnt)
        names = parse_fnt(f.read(length), 0, length)
        index = names[name]
        if index * 8 + 8 > fat_length:
            raise ValueError("Invalid file ID")
        f.seek(fat + index * 8)
        start, end = struct.unpack("<II", f.read(8))
        if end < start:
            raise ValueError("Invalid file bounds")
        f.seek(start)
        return f.read(end - start)


def growth_tables(blob):
    if blob[:4] != b"NARC":
        raise ValueError("Missing growth NARC")
    pos = struct.unpack_from("<H", blob, 12)[0]
    fat = image = None
    for _ in range(struct.unpack_from("<H", blob, 14)[0]):
        tag, size = struct.unpack_from("<4sI", blob, pos)
        if size < 8 or pos + size > len(blob):
            raise ValueError("Invalid NARC section")
        if tag == b"BTAF":
            fat = blob[pos + 8:pos + size]
        if tag == b"GMIF":
            image = blob[pos + 8:pos + size]
        pos += size
    if fat is None or image is None:
        raise ValueError("Missing NARC sections")
    count = struct.unpack_from("<H", fat)[0]
    result = []
    for i in range(count):
        start, end = struct.unpack_from("<II", fat, 4 + 8 * i)
        if end - start != 404 or end > len(image):
            raise ValueError("Invalid growth table")
        result.append(struct.unpack_from("<101I", image, start))
    return result


def arm9(path):
    with path.open("rb") as f:
        header = f.read(512)
        offset, _, base, size = struct.unpack_from("<4I", header, 0x20)
        f.seek(offset)
        return base, f.read(size)


def locate(base, image, signature):
    pos = image.find(signature)
    if pos < 0 or image.find(signature, pos + 1) >= 0:
        raise ValueError("Missing or ambiguous level routine")
    return base + pos


def compare_callee(build_base, build, target_base, target, source, destination, size):
    """Require matching callee instructions and identical absolute call targets."""
    a, b = source - build_base, destination - target_base
    if not (0 <= a <= len(build) - size and 0 <= b <= len(target) - size):
        raise ValueError("Callee outside ARM9")
    left, right = build[a:a + size], target[b:b + size]
    offset = 0
    while offset < size:
        x = thumb_call(left, offset, source)
        y = thumb_call(right, offset, destination)
        if x is not None and y is not None:
            if x != y or left[offset + 3] & 0xf8 != right[offset + 3] & 0xf8:
                raise ValueError("Different callee call target")
            offset += 4
        else:
            if left[offset:offset + 2] != right[offset:offset + 2]:
                raise ValueError("Different callee instructions")
            offset += 2


def execute(code, address, bss_start, bss_end, rate, exp, table):
    """Run the compiled Thumb loop, modeling only its two function calls."""
    r = [0] * 8
    r[0], r[2] = 0x03000000, exp
    memory = {}
    pc = 0
    calls = []
    carry = zero = negative = overflow = False

    def compare(a, b):
        value = (a - b) & 0xffffffff
        return a >= b, value == 0, bool(value & 0x80000000), bool((a ^ b) & (a ^ value) & 0x80000000)

    for _ in range(1500):
        if not 0 <= pc <= len(code) - 2:
            raise ValueError("Execution left level routine")
        op = struct.unpack_from("<H", code, pc)[0]
        dest = thumb_call(code, pc, address)
        if dest is not None:
            if pc == 6 and r[1] == 21:
                calls.append(dest)
                r[0] = rate
            elif pc == 12 and len(calls) == 1 and r[0] == rate:
                calls.append(dest)
                pointer = r[1]
                if not bss_start <= pointer <= bss_end - 404:
                    raise ValueError("Growth table outside static BSS")
                for i, value in enumerate(table):
                    memory[pointer + 4 * i] = value
            else:
                raise ValueError("Unexpected call")
            pc += 4
        elif op == 0xb510:
            pc += 2
        elif op == 0xbd10:
            if len(calls) != 2:
                raise ValueError("Missing calls")
            return r[0], calls
        elif op & 0xf800 == 0x2000:
            reg = (op >> 8) & 7
            r[reg] = op & 255
            pc += 2
        elif op & 0xfe00 == 0x1800:
            r[op & 7] = (r[(op >> 3) & 7] + r[(op >> 6) & 7]) & 0xffffffff
            pc += 2
        elif op & 0xfe00 == 0x1c00:
            r[op & 7] = (r[(op >> 3) & 7] + ((op >> 6) & 7)) & 0xffffffff
            pc += 2
        elif op & 0xfe00 == 0x1e00:
            r[op & 7] = (r[(op >> 3) & 7] - ((op >> 6) & 7)) & 0xffffffff
            pc += 2
        elif op & 0xf800 == 0x4800:
            literal = (((address + pc + 4) & ~3) + (op & 255) * 4) - address
            if not 0 <= literal <= len(code) - 4:
                raise ValueError("Literal outside routine")
            r[(op >> 8) & 7] = struct.unpack_from("<I", code, literal)[0]
            pc += 2
        elif op & 0xf800 == 0x6800:
            pointer = r[(op >> 3) & 7] + ((op >> 6) & 31) * 4
            if pointer not in memory:
                raise ValueError(f"Read outside growth table at {pointer:#x}, pc {pc:#x}")
            r[op & 7] = memory[pointer]
            pc += 2
        elif op & 0xffc0 == 0x4280:
            carry, zero, negative, overflow = compare(r[op & 7], r[(op >> 3) & 7])
            pc += 2
        elif op & 0xf800 == 0x2800:
            carry, zero, negative, overflow = compare(r[(op >> 8) & 7], op & 255)
            pc += 2
        elif op & 0xf000 == 0xd000:
            cond, offset = (op >> 8) & 15, op & 255
            if cond not in (8, 11):
                raise ValueError("Unexpected condition")
            taken = carry and not zero if cond == 8 else negative != overflow
            pc += 4 + 2 * (offset if offset < 128 else offset - 256) if taken else 2
        else:
            raise ValueError(f"Unsupported instruction {op:#06x} at {pc:#x}")
    raise ValueError("Execution limit exceeded")


def verify(build, target, linkmap):
    main = symbols(linkmap)["main"]
    rows = [s for s in main if s[3] == "SpeciesData_GetLevelAt"]
    if len(rows) != 1 or rows[0][1] != 48:
        raise ValueError("Unexpected level routine symbol")
    images, tables, binaries = [], [], []
    for path in (build, target):
        base, data = arm9(path)
        # Unique prologue and first two instructions, verified again by execution.
        address = rows[0][0] if path == build else locate(base, data, bytes.fromhex("10b51521141c"))
        code = data[address - base:address - base + 48]
        magic = data.find(struct.pack("<II", 0xdec00621, 0x2106c0de))
        if magic < 28:
            raise ValueError("Missing Nitro module parameters")
        bss_start, bss_end = struct.unpack_from("<II", data, magic - 16)
        images.append((code, address, bss_start, bss_end))
        tables.append(growth_tables(read_rom_file(path, "poketool/personal/pl_growtbl.narc")))
        binaries.append((base, data))
    for offset, name in ((6, "SpeciesData_GetValue"), (12, "Pokemon_LoadExperienceTableOf")):
        callee = [s for s in main if s[3] == name and s[2] == ".text"]
        if len(callee) != 1:
            raise ValueError(f"Missing callee {name}")
        source = thumb_call(images[0][0], offset, images[0][1])
        destination = thumb_call(images[1][0], offset, images[1][1])
        if source != callee[0][0] or destination is None:
            raise ValueError(f"Unexpected call to {name}")
        compare_callee(*binaries[0], *binaries[1], source, destination, callee[0][1])
    if tables[0] != tables[1] or len(tables[0]) != 8:
        raise ValueError("Growth tables differ")
    count = 0
    targets = [None, None]
    for rate, table in enumerate(tables[0]):
        if any(a > b for a, b in zip(table, table[1:])):
            raise ValueError("Unsorted growth table")
        cases = {0, 0xffffffff}
        for value in table:
            cases.update(x for x in (value - 1, value, value + 1) if 0 <= x <= 0xffffffff)
        for exp in sorted(cases):
            expected = max(0, min(100, bisect_right(table, exp) - 1))
            for i, image in enumerate(images):
                actual, calls = execute(*image, rate, exp, tables[i][rate])
                if targets[i] is None:
                    targets[i] = calls
                if calls != targets[i] or actual != expected:
                    raise ValueError(f"Level mismatch at growth {rate}, EXP {exp}: {actual} != {expected}")
            count += 1
    return {"matching_cases": count, "total_cases": count, "growth_tables": len(tables[0]),
            "scope": "Compiled level lookup at every growth threshold and neighbors. Species lookup and table loading are modeled."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "target", "map"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    print(json.dumps(verify(args.build, args.target, args.map), indent=2))


if __name__ == "__main__":
    main()
