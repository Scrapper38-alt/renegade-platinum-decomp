#!/usr/bin/env python3
"""Compare the wander timer routine and its duration table in three ROMs."""

import argparse
import struct
import subprocess
from pathlib import Path

from verify_engine_reconstruction import arm9_image, thumb_call_targets


def symbol_table(elf, nm):
    output = subprocess.check_output([nm, "-n", "-S", str(elf)], text=True)
    symbols = {}
    for line in output.splitlines():
        fields = line.split()
        if len(fields) == 4:
            address, size, _, name = fields
            symbols[name] = (int(address, 16), int(size, 16))
    return symbols


def read_at(image, address, size):
    base, data = image
    offset = address - base
    if offset < 0 or offset + size > len(data):
        raise ValueError(f"Address outside ARM9: {address:#x}")
    return data[offset:offset + size]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("clean", type=Path)
    parser.add_argument("target", type=Path)
    parser.add_argument("build", type=Path)
    parser.add_argument("elf", type=Path)
    parser.add_argument("--nm", default="nm")
    args = parser.parse_args()
    symbols = symbol_table(args.elf, args.nm)
    routine, size = symbols["sub_02064690"]
    table, table_size = symbols["Unk_020EEA88"]
    clean = arm9_image(args.clean)
    target = arm9_image(args.target)
    build = arm9_image(args.build)
    original = read_at(target, 0x02064690, size)
    compiled = read_at(build, routine, size)
    literal = struct.pack("<I", table)
    offsets = [i for i in range(0, size - 3, 4)
               if compiled[i:i + 4] == literal]
    if len(offsets) != 1:
        raise ValueError(f"Expected one timer table pointer, found {offsets}")
    offset = offsets[0]
    target_pointer = struct.unpack_from("<I", original, offset)[0]
    relocated = bytearray(original)
    struct.pack_into("<I", relocated, offset, table)
    target_calls = list(thumb_call_targets(original, 0x02064690))
    build_calls = list(thumb_call_targets(compiled, routine))
    checks = {
        "target routine equals clean": original == read_at(clean, 0x02064690, size),
        "routine equals build after table relocation": bytes(relocated) == compiled,
        "call destinations equal": target_calls == build_calls,
        "duration tables equal": (
            table_size == 20
            and read_at(build, table, 20) == read_at(target, target_pointer, 20)
            == read_at(clean, 0x020EEA88, 20)
        ),
    }
    durations = struct.unpack("<5i", read_at(build, table, 20))
    print(f"Routine: {size} bytes, {len(target_calls)} calls")
    print(f"Duration table: {durations}")
    for name, passed in checks.items():
        print(f"{'PASS' if passed else 'FAIL'} {name}")
    return 0 if all(checks.values()) else 1


if __name__ == "__main__":
    raise SystemExit(main())
