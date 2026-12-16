#!/usr/bin/env python3
"""Identify relocated Thumb literals in the battle helper inventory.

A match establishes instruction and literal provenance. BSS contents and
runtime behavior are outside the scope of this check.
"""
import argparse
import json
from pathlib import Path
import re
import struct

from verify_engine_reconstruction import arm9_image, normalize_thumb_calls


def audit(built, reference, clean, map_text, inventory):
    images = [arm9_image(path) for path in (built, reference, clean)]
    names = {}
    for address, size, name in re.findall(
            r'^\s*([0-9a-fA-F]{8})\s+([0-9a-fA-F]{8})\s+\.\w+\s+(\w+)\s',
            map_text, re.MULTILINE):
        if int(size, 16):
            names.setdefault(int(address, 16), []).append((name, int(size, 16)))

    def read(image, address, size):
        base, data = image
        offset = address - base
        return data[offset:offset + size] if 0 <= offset <= len(data) - size else b""

    def overlay_end(path, ident):
        data = path.read_bytes()
        table, length = struct.unpack_from("<II", data, 0x50)
        for pos in range(table, table + length, 32):
            index, address, size, bss = struct.unpack_from("<4I", data, pos)
            if index == ident:
                return address + size + bss
        raise ValueError(f"Missing overlay {ident}")

    battle_ends = [overlay_end(path, 16) for path in (built, reference, clean)]
    result = {}
    for row in inventory["build_reference_comparison"]["targets"]:
        if row["comparison"] != "different_after_call_normalization":
            continue
        a, b = int(row["build"], 16), int(row["target"], 16)
        size = row["bytes"]
        if not size:
            continue
        left, right = read(images[0], a, size), read(images[1], b, size)
        if len(left) != size or len(right) != size:
            continue
        if row["symbol"] in {"OS_SetIrqFunction", "OS_GetInitArenaHi", "OS_GetInitArenaLo",
                             "OS_ResetSystem", "FS_ReadFile"}:
            x, y = bytearray(left), bytearray(right)
            changes = {}
            for i in range(0, size - 3, 4):
                op, other = struct.unpack_from("<I", left, i)[0], struct.unpack_from("<I", right, i)[0]
                if op != other:
                    continue
                # ARM LDR from PC, immediate offset, pre-indexed.
                if op & 0x0f7f0000 != 0x051f0000:
                    continue
                delta = (op & 0xfff) * (1 if op & (1 << 23) else -1)
                j = i + 8 + delta
                if j < 0 or j + 4 > size or left[j:j+4] == right[j:j+4]:
                    continue
                p, q = struct.unpack_from("<I", left, j)[0], struct.unpack_from("<I", right, j)[0]
                symbols = [name for start, entries in names.items() for name, length in entries
                           if start <= p < start + length]
                clean_literal = read(images[2], b + j, 4) == right[j:j+4]
                if symbols and clean_literal:
                    x[j:j+4] = y[j:j+4]
                    changes[hex(j)] = {"build_symbol": symbols, "reference": hex(q)}
                elif clean_literal and [p, q, q] == battle_ends:
                    x[j:j+4] = y[j:j+4]
                    changes[hex(j)] = {"overlay_16_end": [hex(v) for v in battle_ends]}
            for i in range(0, size - 3, 4):
                op, other = struct.unpack_from("<I", left, i)[0], struct.unpack_from("<I", right, i)[0]
                if op == other or op & 0xff000000 != 0xeb000000 or other & 0xff000000 != 0xeb000000:
                    continue
                def destination(address, word):
                    value = word & 0xffffff
                    if value & 0x800000:
                        value -= 0x1000000
                    return address + 8 + value * 4
                target = destination(a + i, op)
                if (target == destination(b + i, other)
                        and read(images[2], b + i, 4) == right[i:i+4]):
                    x[i:i+4] = y[i:i+4]
                    changes[hex(i)] = {"branch_target": hex(target)}
            result[row["symbol"]] = {"explained": bool(changes) and x == y, "literals": changes}
            continue
        x, y = bytearray(normalize_thumb_calls(left)), bytearray(normalize_thumb_calls(right))
        literals = {}
        for i in range(0, size - 1, 2):
            op = struct.unpack_from("<H", left, i)[0]
            if op & 0xf800 != 0x4800 or left[i:i+2] != right[i:i+2]:
                continue
            j = ((a + i + 4) & ~3) + (op & 255) * 4 - a
            k = ((b + i + 4) & ~3) + (op & 255) * 4 - b
            if j != k or j < 0 or j + 4 > size or left[j:j+4] == right[j:j+4]:
                continue
            p, q = struct.unpack_from("<I", left, j)[0], struct.unpack_from("<I", right, k)[0]
            symbols = [name + (f"+{p - start:#x}" if p != start else "")
                       for start, entries in names.items() for name, length in entries
                       if start <= p < start + length]
            if not symbols or read(images[2], b + k, 4) != right[k:k+4]:
                continue
            x[j:j+4] = y[j:j+4]
            literals[hex(j)] = {"build_symbol": symbols, "build": hex(p), "reference": hex(q)}
        result[row["symbol"]] = {"explained": bool(literals) and x == y, "literals": literals}
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("built", "reference", "clean", "map", "inventory"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    result = audit(args.built, args.reference, args.clean, args.map.read_text(),
                   json.loads(args.inventory.read_text()))
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
