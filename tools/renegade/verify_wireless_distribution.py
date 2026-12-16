#!/usr/bin/env python3
"""Compare the wireless distribution state transition in both ROMs.

The reference state address is inferred from adjacent named BSS anchors.
Only the Thumb instructions used by this leaf routine are supported.
"""

import argparse
from pathlib import Path
import struct

from audit_engine_patches import read_overlays
from audit_named_overlay_functions import bounded_bss_objects
from audit_symbol_relocations import symbols


def execute(code, base, state_address, argument, state):
    registers = [0] * 16
    registers[0] = argument
    pc = base
    zero = carry = False

    def read(address, size):
        if address == state_address and size == 4:
            return state
        offset = address - base
        if not 0 <= offset <= len(code) - size:
            raise ValueError(f"Unexpected read at {address:#x}")
        return int.from_bytes(code[offset:offset + size], "little")

    for _ in range(64):
        op = read(pc, 2)
        next_pc = pc + 2
        if op == 0x4770:  # bx lr
            return state
        if op & 0xf800 == 0x2800:  # cmp immediate
            value, immediate = registers[(op >> 8) & 7], op & 255
            zero, carry = value == immediate, value >= immediate
        elif op & 0xf800 == 0x2000:  # mov immediate
            registers[(op >> 8) & 7] = op & 255
        elif op & 0xfe00 == 0x1800:  # adds register
            registers[op & 7] = (registers[(op >> 3) & 7] + registers[(op >> 6) & 7]) & 0xffffffff
        elif op & 0xf800 in (0x0000, 0x1000):  # lsl / asr immediate
            shift, src, dest = (op >> 6) & 31, (op >> 3) & 7, op & 7
            value = registers[src]
            if op & 0xf800 == 0:
                registers[dest] = (value << shift) & 0xffffffff
            else:
                signed = value if value < 0x80000000 else value - 0x100000000
                registers[dest] = (signed >> (shift or 32)) & 0xffffffff
        elif op & 0xff00 == 0x4400:  # high-register add, including PC
            dest, src = (op & 7) | ((op >> 4) & 8), (op >> 3) & 15
            a = pc + 4 if dest == 15 else registers[dest]
            b = pc + 4 if src == 15 else registers[src]
            value = (a + b) & 0xffffffff
            if dest == 15:
                next_pc = value & ~1
            else:
                registers[dest] = value
        elif op & 0xf800 == 0x4800:  # literal load
            registers[(op >> 8) & 7] = read(((pc + 4) & ~3) + (op & 255) * 4, 4)
        elif op & 0xf800 == 0x8800:  # ldrh immediate
            registers[op & 7] = read(registers[(op >> 3) & 7] + ((op >> 6) & 31) * 2, 2)
        elif op & 0xf800 in (0x6000, 0x6800):  # str / ldr immediate
            address = registers[(op >> 3) & 7] + ((op >> 6) & 31) * 4
            if address != state_address:
                raise ValueError(f"Unexpected state access at {address:#x}")
            if op & 0xf800 == 0x6000:
                state = registers[op & 7]
            else:
                registers[op & 7] = read(address, 4)
        elif op & 0xff00 in (0xd100, 0xd800):  # bne / bhi
            taken = not zero if op & 0xff00 == 0xd100 else carry and not zero
            displacement = op & 255
            if taken:
                next_pc = pc + 4 + 2 * (displacement if displacement < 128 else displacement - 256)
        else:
            raise ValueError(f"Unexpected Thumb instruction {op:04x} at {pc:#x}")
        pc = next_pc
    raise ValueError("Routine did not return")


def verify(build, target, map_path):
    group = symbols(map_path)
    functions = [row for row in group["main_menu"] if row[3] == "ov97_02230280"]
    states = [row for row in group["main_menu.bss"] if row[3] == "sWirelessDistribState"]
    if len(functions) != 1 or len(states) != 1:
        raise ValueError("Missing or ambiguous symbols")
    address, size = functions[0][:2]
    state_address = states[0][0]
    inferred = [original for source, original, length in bounded_bss_objects(group["main_menu.bss"], 97)
                if source == state_address and length == 4]
    if len(inferred) != 1:
        raise ValueError("Cannot infer reference state address from BSS anchors")
    original = int("02230280", 16)
    images = []
    for path, entry, state in ((build, address, state_address), (target, original, inferred[0])):
        base, _, _, data = read_overlays(path)[97]
        offset = entry - base
        if not 0 <= offset <= len(data) - size:
            raise ValueError("Function outside overlay")
        images.append((data[offset:offset + size], entry, state))

    cases = 0
    values = list(range(256)) + [0x80000000, 0xffffffff]
    for argument in values:
        for state in values:
            a = execute(*images[0], argument, state)
            b = execute(*images[1], argument, state)
            expected = {0: 40, 1: 41, 2: 42, 3: 44 if state == 42 else 47, 4: 48}.get(argument, state)
            if a != b or a != expected:
                raise ValueError(f"Mismatch for argument {argument:#x}, state {state:#x}")
            cases += 1
    return cases


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "target", "map"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    print(f"{verify(args.build, args.target, args.map)} matching state transitions (BSS address inferred)")


if __name__ == "__main__":
    main()
