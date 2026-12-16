#!/usr/bin/env python3
"""Execute the compiled type multiplier with both ROMs' actual type charts."""
import argparse
import json
from pathlib import Path
import struct

from audit_changed_overlays import TYPE_POINTERS
from audit_engine_patches import read_overlays
from audit_overlay_relocations import thumb_call
from audit_symbol_relocations import symbols


def execute(code, base, chart, chart_address, divide, attack, first, second):
    """Run the routine's Thumb instructions, modeling signed division by ten."""
    registers = [0] * 16
    registers[:3] = [attack, first, second]
    registers[13] = 0x03001000
    stack = {}
    pc = 0
    zero = False
    for _ in range(12000):
        if not 0 <= pc <= len(code) - 2:
            raise ValueError("Instruction outside type multiplier")
        op = struct.unpack_from("<H", code, pc)[0]
        dest = thumb_call(code, pc, base)
        if dest is not None:
            if dest != divide or registers[1] != 10 or registers[0] >= 0x80000000:
                raise ValueError("Unexpected division")
            registers[0] //= 10
            pc += 4
            continue
        pc += 2
        if op == 0xb5f8:
            # The routine saves registers, but only its local stack slot is read.
            registers[13] -= 24
        elif op == 0xbdf8:
            return registers[0]
        elif op & 0xf800 == 0x4800:
            literal = (((base + pc + 2) & ~3) + (op & 255) * 4) - base
            if not 0 <= literal <= len(code) - 4:
                raise ValueError("Literal outside routine")
            registers[(op >> 8) & 7] = struct.unpack_from("<I", code, literal)[0]
        elif op & 0xfe00 == 0x1c00:
            value = (registers[(op >> 3) & 7] + ((op >> 6) & 7)) & 0xffffffff
            registers[op & 7] = value
            zero = value == 0
        elif op & 0xf800 == 0x2000:
            registers[(op >> 8) & 7] = op & 255
            zero = (op & 255) == 0
        elif op & 0xf800 == 0x2800:
            zero = registers[(op >> 8) & 7] == (op & 255)
        elif op & 0xffc0 == 0x4280:
            zero = registers[op & 7] == registers[(op >> 3) & 7]
        elif op & 0xffc0 == 0x4340:
            reg = op & 7
            registers[reg] = (registers[reg] * registers[(op >> 3) & 7]) & 0xffffffff
            zero = registers[reg] == 0
        elif op & 0xf800 == 0x7800:
            address = registers[(op >> 3) & 7] + ((op >> 6) & 31)
            offset = address - chart_address
            if not 0 <= offset < len(chart):
                raise ValueError("Read outside type chart")
            registers[op & 7] = chart[offset]
        elif op & 0xf800 == 0x9000:
            stack[registers[13] + (op & 255) * 4] = registers[(op >> 8) & 7]
        elif op & 0xf800 == 0x9800:
            address = registers[13] + (op & 255) * 4
            if address not in stack:
                raise ValueError("Uninitialized stack read")
            registers[(op >> 8) & 7] = stack[address]
        elif op & 0xf000 == 0xd000:
            condition, displacement = (op >> 8) & 15, op & 255
            if condition not in (0, 1):
                raise ValueError("Unexpected branch condition")
            if zero == (condition == 0):
                pc += 2 + 2 * (displacement if displacement < 128 else displacement - 256)
        else:
            raise ValueError(f"Unsupported instruction {op:#06x} at {base + pc - 2:#x}")
    raise ValueError("Type multiplier exceeded execution limit")


def verify(build_path, target_path, linkmap):
    build, target = read_overlays(build_path), read_overlays(target_path)
    rows = [r for r in symbols(linkmap)["battle"] if r[3] == "BattleSystem_TypeMatchupMultiplier"]
    if len(rows) != 1 or rows[0][1] != 0x4c:
        raise ValueError("Unexpected type multiplier symbol")
    address = rows[0][0]
    target_address = target[16][0] + TYPE_POINTERS[-1] - 0x48
    images = []
    for overlays, start, chart_overlay, chart_offset in (
        (build, address, 16, None), (target, target_address, 21, 0x19200)
    ):
        offset = start - overlays[16][0]
        if not 0 <= offset <= len(overlays[16][3]) - 0x4c:
            raise ValueError("Routine outside overlay")
        code = overlays[16][3][offset:offset + 0x4c]
        chart_address = struct.unpack_from("<I", code, 0x48)[0]
        chart_base, _, _, data = overlays[chart_overlay]
        chart_start = chart_address - chart_base
        if chart_offset is not None and chart_start != chart_offset:
            raise ValueError("Unexpected reference chart")
        if not 0 <= chart_start <= len(data) - 990:
            raise ValueError("Chart outside overlay")
        chart = data[chart_start:chart_start + 990]
        calls = [thumb_call(code, i, start) for i in range(0, 0x48, 2)]
        calls = [c for c in calls if c is not None]
        if len(calls) != 2 or calls[0] != calls[1]:
            raise ValueError("Unexpected division targets")
        images.append((code, start, chart, chart_address, calls[0]))
    if images[0][2] != images[1][2]:
        raise ValueError("Type charts differ")
    chart = images[0][2]
    entries = []
    for i in range(0, len(chart), 3):
        a, b, multiplier = chart[i:i + 3]
        if a == 255:
            break
        entries.append((a, b, multiplier))
    else:
        raise ValueError("Missing chart terminator")
    count = 0
    for attack in range(18):
        for first in range(18):
            for second in range(18):
                expected = 40
                for a, b, multiplier in entries:
                    if a == attack:
                        if b == first:
                            expected = expected * multiplier // 10
                        if b == second and first != second:
                            expected = expected * multiplier // 10
                for image in images:
                    if execute(*image, attack, first, second) != expected:
                        raise ValueError(f"Type multiplier mismatch: {attack}, {first}, {second}")
                count += 1
    return {"matching_cases": count, "total_cases": 18 ** 3,
            "scope": "Compiled type multiplier with actual charts for all 18 types; division modeled."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "target", "map"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    print(json.dumps(verify(args.build, args.target, args.map), indent=2))


if __name__ == "__main__":
    main()
