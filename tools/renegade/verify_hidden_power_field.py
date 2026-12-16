#!/usr/bin/env python3
"""Execute the field Hidden Power routine with modeled IV reads and division."""
import argparse
import json
from pathlib import Path
import re
import struct

from audit_engine_patches import read_overlays
from audit_symbol_relocations import symbols
from verify_engine_reconstruction import thumb_call_targets


def execute(code, base, getter, divide, ivs, want_power=True, want_type=True):
    """Run only the Thumb instructions used by this routine. Reject others."""
    r = [0] * 16
    power, type_ = 0x03000000, 0x03000004
    r[0], r[1], r[2], r[13] = 0x03000008, power if want_power else 0, type_ if want_type else 0, 0x03001000
    memory = {power: None, type_: None}
    calls = dict(thumb_call_targets(code, base))
    read_ids = []
    pc = 0
    zero = negative = overflow = False

    def signed(value):
        return value if value < 0x80000000 else value - 0x100000000

    def store(address, value):
        if address not in (power, type_) and not 0x03000e00 <= address < 0x03001000:
            raise ValueError(f"Unexpected write at {address:#x}")
        memory[address] = value & 0xffffffff

    def load(address):
        if address not in memory or memory[address] is None:
            raise ValueError(f"Unexpected read at {address:#x}")
        return memory[address]

    def flags(value):
        nonlocal zero, negative, overflow
        value &= 0xffffffff
        zero, negative, overflow = value == 0, bool(value & 0x80000000), False
        return value

    for _ in range(160):
        if not 0 <= pc <= len(code) - 2:
            raise ValueError("Instruction outside routine")
        op = struct.unpack_from("<H", code, pc)[0]
        if pc in calls:
            dest = calls[pc]
            if dest == getter:
                if r[0] != 0x03000008 or r[2] != 0 or not 70 <= r[1] <= 75:
                    raise ValueError("Unexpected IV read")
                read_ids.append(r[1])
                r[0] = ivs[r[1] - 70]
            elif dest == divide:
                if r[1] != 63:
                    raise ValueError("Unexpected divisor")
                dividend = signed(r[0])
                quotient = abs(dividend) // 63
                r[0] = (-quotient if dividend < 0 else quotient) & 0xffffffff
            else:
                raise ValueError(f"Unexpected call to {dest:#x}")
            pc += 4
            continue
        pc += 2
        if op & 0xfe00 == 0xb400:  # push
            regs = [i for i in range(8) if op & (1 << i)]
            if op & 0x100:
                regs.append(14)
            r[13] -= 4 * len(regs)
            for i, reg in enumerate(regs):
                store(r[13] + 4 * i, r[reg])
        elif op & 0xff00 == 0xbd00:  # pop to pc
            if read_ids != list(range(70, 76)):
                raise ValueError("Unexpected IV read sequence")
            return memory[power], memory[type_]
        elif op & 0xff00 == 0xb000:  # add/sub sp
            amount = (op & 127) * 4
            r[13] += -amount if op & 128 else amount
        elif op & 0xfe00 in (0x1800, 0x1a00, 0x1c00, 0x1e00):
            a = r[(op >> 3) & 7]
            b = (op >> 6) & 7
            if not op & 0x400:
                b = r[b]
            r[op & 7] = flags(a - b if op & 0x200 else a + b)
        elif op & 0xf800 in (0x0000, 0x0800, 0x1000):
            shift, src, dest = (op >> 6) & 31, (op >> 3) & 7, op & 7
            kind, value = op & 0xf800, r[src]
            if kind == 0:
                value <<= shift
            elif kind == 0x0800:
                value >>= shift or 32
            else:
                value = signed(value) >> (shift or 32)
            r[dest] = flags(value)
        elif op & 0xf800 in (0x2000, 0x2800, 0x3000):
            dest, imm = (op >> 8) & 7, op & 255
            if op & 0xf800 == 0x2000:
                r[dest] = flags(imm)
            elif op & 0xf800 == 0x3000:
                r[dest] = flags(r[dest] + imm)
            else:
                a = signed(r[dest])
                flags(r[dest] - imm)
                overflow = not -0x80000000 <= a - imm <= 0x7fffffff
        elif op & 0xffc0 in (0x4000, 0x4300, 0x4340):
            dest, src = op & 7, (op >> 3) & 7
            a, b = r[dest], r[src]
            kind = op & 0xffc0
            r[dest] = flags(a & b if kind == 0x4000 else a | b if kind == 0x4300 else a * b)
        elif op & 0xff00 == 0x4600:  # high register move
            r[(op & 7) | ((op >> 4) & 8)] = r[(op >> 3) & 15]
        elif op & 0xf000 == 0x9000:  # sp-relative word access
            address, reg = r[13] + (op & 255) * 4, (op >> 8) & 7
            if op & 0x800:
                r[reg] = load(address)
            else:
                store(address, r[reg])
        elif op & 0xf000 == 0x6000:  # word access
            address, reg = r[(op >> 3) & 7] + ((op >> 6) & 31) * 4, op & 7
            if op & 0x800:
                r[reg] = load(address)
            else:
                store(address, r[reg])
        elif op & 0xf000 == 0xd000:  # conditional branch
            cond, displacement = (op >> 8) & 15, op & 255
            if cond not in (0, 1, 11):
                raise ValueError(f"Unexpected condition {cond}")
            taken = zero if cond == 0 else not zero if cond == 1 else negative != overflow
            if taken:
                pc += 2 + 2 * (displacement if displacement < 128 else displacement - 256)
        else:
            raise ValueError(f"Unexpected instruction {op:04x} at {base + pc - 2:#x}")
    raise ValueError("Routine did not return")


def expected(ivs, want_power, want_type):
    low = sum((iv & 1) << i for i, iv in enumerate(ivs))
    high = sum(((iv >> 1) & 1) << i for i, iv in enumerate(ivs))
    type_ = low * 15 // 63 + 1
    return (high * 40 // 63 + 30 if want_power else None,
            type_ + int(type_ >= 9) if want_type else None)


def verify(build, target, map_path):
    groups = symbols(map_path)
    rows = [r for r in groups["overlay5"] if r[3] == "CalcHiddenPowerTypeAndPower"]
    getters = [r[0] for r in groups["main"] if r[3] == "Pokemon_GetValue"]
    # The SDK division entry has zero symbol size in the link map.
    divs = [int(a, 16) for a in re.findall(
        r'^\s*([0-9a-fA-F]{8})\s+[0-9a-fA-F]{8}\s+\.text\s+_s32_div_f\s',
        map_path.read_text(), re.MULTILINE)]
    if len(rows) != 1 or len(getters) != 1 or len(divs) != 1:
        raise ValueError("Missing or ambiguous symbols")
    entry, size = rows[0][:2]
    images = []
    for path, address, getter, divide in ((build, entry, getters[0], divs[0]),
                                          (target, None, 0x02074470, 0x020e1f6c)):
        base, _, _, data = read_overlays(path)[5]
        if address is None:
            address = base + 0x2634c
        offset = address - base
        if size != 234 or not 0 <= offset <= len(data) - size:
            raise ValueError("Unexpected routine range")
        code = data[offset:offset + size]
        destinations = list(dict(thumb_call_targets(code, address)).values())
        if destinations != [getter] * 6 + [divide] * 2:
            raise ValueError(f"Unexpected helper destinations: {destinations}")
        images.append((code, address, getter, divide))
    cases = 0
    for bits in range(4096):
        ivs = tuple((bits >> (2 * i)) & 3 for i in range(6))
        for want_power in (False, True):
            for want_type in (False, True):
                result = expected(ivs, want_power, want_type)
                for image in images:
                    if execute(*image, ivs, want_power, want_type) != result:
                        raise ValueError(f"Hidden Power mismatch for {ivs}")
                cases += 1
    return {"matching_cases": cases, "total_cases": 16384,
            "scope": "Field routine only, all six IV low-two-bit combinations and both optional outputs. IV reads and signed division are modeled."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "target", "map"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    print(json.dumps(verify(args.build, args.target, args.map), indent=2))


if __name__ == "__main__":
    main()
