#!/usr/bin/env python3
"""Execute the battle Hidden Power routine with a modeled battle context."""
import argparse
import json
from pathlib import Path
import re
import struct

from audit_engine_patches import read_overlays
from audit_symbol_relocations import symbols
from verify_engine_reconstruction import thumb_call_targets
from verify_hidden_power_field import expected

CONTEXT = 0x03000000
ATTACKER = 0x64
MONS = 0x2d40
MON_SIZE = 0xc0
IV_OFFSET = 0x14
POWER = 0x2154
TYPE = 0x2160


def execute(code, base, iterator, divide, ivs, attacker, *, ai_move=None, damage_path=False):
    """Execute battle or Trainer AI Hidden Power code with modeled inputs."""
    if not 0 <= attacker < 4 or len(ivs) != 6 or any(not 0 <= v < 32 for v in ivs):
        raise ValueError("Invalid battle inputs")
    if ai_move not in (None, 237):
        raise ValueError("Only the Hidden Power AI path is supported")
    if damage_path and ai_move is not None:
        raise ValueError("Choose one AI path")
    memory = {CONTEXT + ATTACKER: attacker}
    for index in range(4):
        # Distinct values catch reading the wrong battler.
        values = ivs if index == attacker else tuple(31 - v for v in ivs)
        memory[CONTEXT + MONS + index * MON_SIZE + IV_OFFSET] = sum(v << (5 * i) for i, v in enumerate(values))
    writable = {CONTEXT + POWER, CONTEXT + TYPE}
    r = [0] * 16
    r[0], r[1] = 0x03010000, CONTEXT
    if ai_move is not None:
        r[2], r[3] = attacker, ai_move
    calls = dict(thumb_call_targets(code, base))
    pc = 0
    stack, iv_pointer = 0x03010000, 0x03020000
    if damage_path:
        r[13] = stack
        memory[stack + 0x60] = iv_pointer
        pc = 0x164
    zero = negative = overflow = False
    iterated = False
    divisions = 0

    def signed(v):
        return v if v < 0x80000000 else v - 0x100000000

    def flags(v):
        nonlocal zero, negative, overflow
        v &= 0xffffffff
        zero, negative, overflow = v == 0, bool(v & 0x80000000), False
        return v

    def load(address):
        if address not in memory:
            raise ValueError(f"Unexpected read at {address:#x}")
        return memory[address]

    def store(address, value):
        if address not in writable and not (damage_path and stack <= address < stack + 0x4c):
            raise ValueError(f"Unexpected write at {address:#x}")
        memory[address] = value & 0xffffffff

    for _ in range(180):
        if damage_path and pc == 0x330:
            if iterated or divisions != 2:
                raise ValueError("Unexpected AI damage execution path")
            return r[4], r[7]
        if not 0 <= pc <= len(code) - 2:
            raise ValueError("Instruction outside routine")
        op = struct.unpack_from("<H", code, pc)[0]
        if pc in calls:
            dest = calls[pc]
            if dest == iterator:
                if iterated or r[0] != CONTEXT or r[1] != 1:
                    raise ValueError("Unexpected script iterator call")
                iterated = True
            elif dest == divide:
                divisions += 1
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
        if op & 0xfe00 == 0xb400:  # push, no stack accesses in this routine
            continue
        elif op & 0xff00 == 0xbd00:  # pop to pc
            if ai_move is not None:
                if iterated or divisions != 1:
                    raise ValueError("Unexpected AI execution path")
                return r[0]
            if not iterated or divisions != 2 or r[0] != 0:
                raise ValueError("Unexpected return")
            return load(CONTEXT + POWER), load(CONTEXT + TYPE)
        elif op & 0xfe00 in (0x1800, 0x1a00, 0x1c00, 0x1e00):
            a, b = r[(op >> 3) & 7], (op >> 6) & 7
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
            a, b, kind = r[dest], r[src], op & 0xffc0
            r[dest] = flags(a & b if kind == 0x4000 else a | b if kind == 0x4300 else a * b)
        elif op & 0xffc0 == 0x4280:  # cmp registers
            a, b = signed(r[op & 7]), signed(r[(op >> 3) & 7])
            flags(a - b)
            overflow = not -0x80000000 <= a - b <= 0x7fffffff
        elif op & 0xff00 == 0x4600:
            r[(op & 7) | ((op >> 4) & 8)] = r[(op >> 3) & 15]
        elif op & 0xf800 == 0x4800:
            literal = ((base + pc + 2) & ~3) + (op & 255) * 4 - base
            if not 0 <= literal <= len(code) - 4:
                raise ValueError("Literal outside routine")
            r[(op >> 8) & 7] = struct.unpack_from("<I", code, literal)[0]
        elif op & 0xf000 == 0x5000 and op & 0x0e00 in (0, 0x800):
            address, reg = r[(op >> 3) & 7] + r[(op >> 6) & 7], op & 7
            if op & 0x800:
                r[reg] = load(address)
            else:
                store(address, r[reg])
        elif op & 0xf000 == 0x6000:
            address, reg = r[(op >> 3) & 7] + ((op >> 6) & 31) * 4, op & 7
            if op & 0x800:
                r[reg] = load(address)
            else:
                store(address, r[reg])
        elif op & 0xf000 == 0x9000 and damage_path:  # sp-relative word access
            address, reg = r[13] + (op & 255) * 4, (op >> 8) & 7
            if op & 0x800:
                r[reg] = load(address)
            else:
                store(address, r[reg])
        elif op & 0xf800 == 0x7800 and damage_path:  # ldrb immediate
            address = r[(op >> 3) & 7] + ((op >> 6) & 31)
            if not iv_pointer <= address < iv_pointer + 6:
                raise ValueError(f"Unexpected IV byte read at {address:#x}")
            r[op & 7] = ivs[address - iv_pointer]
        elif op & 0xf000 == 0xd000:
            cond, displacement = (op >> 8) & 15, op & 255
            if cond not in (0, 1, 10, 11, 12):
                raise ValueError(f"Unexpected condition {cond}")
            taken = {0: zero, 1: not zero, 10: negative == overflow, 11: negative != overflow,
                     12: not zero and negative == overflow}[cond]
            if taken:
                pc += 2 + 2 * (displacement if displacement < 128 else displacement - 256)
        elif op & 0xf800 == 0xe000:  # unconditional branch
            displacement = op & 0x7ff
            pc += 2 + 2 * (displacement if displacement < 1024 else displacement - 2048)
        else:
            raise ValueError(f"Unexpected instruction {op:04x} at {base + pc - 2:#x}")
    raise ValueError("Routine did not return")


def verify(build, target, map_path):
    groups = symbols(map_path)
    def symbol(group, name):
        rows = [r for r in groups[group] if r[3] == name]
        if len(rows) != 1:
            raise ValueError(f"Missing or ambiguous {name}")
        return rows[0]

    entry, size = symbol("battle", "BtlCmd_CalcHiddenPowerParams")[:2]
    iterator = symbol("battle", "BattleScript_Iter")[0]
    divs = re.findall(r'^\s*([0-9a-fA-F]{8})\s+[0-9a-fA-F]{8}\s+\.text\s+_s32_div_f\s',
                      map_path.read_text(), re.MULTILINE)
    if size != 236 or len(divs) != 1:
        raise ValueError("Unexpected routine size or division symbol")
    images = []
    for path, address, it, div in ((build, entry, iterator, int(divs[0], 16)),
                                   (target, None, 0x02248af0, 0x020e1f6c)):
        base, _, _, data = read_overlays(path)[16]
        if address is None:
            address = base + 0xa93c
        offset = address - base
        if not 0 <= offset <= len(data) - size:
            raise ValueError("Routine outside overlay")
        code = data[offset:offset + size]
        if list(dict(thumb_call_targets(code, address)).values()) != [it, div, div]:
            raise ValueError("Unexpected call destinations")
        images.append((code, address, it, div))

    cases = 0
    for bits in range(4096):
        ivs = tuple((bits >> (2 * i)) & 3 for i in range(6))
        result = expected(ivs, True, True)
        for attacker in range(4):
            for image in images:
                if execute(*image, ivs, attacker) != result:
                    raise ValueError(f"Hidden Power mismatch for {ivs}, attacker {attacker}")
            cases += 1
    return {"matching_cases": cases, "total_cases": 16384,
            "scope": "Battle routine, all low-two-bit IV combinations for each attacker. Script iteration and division are modeled."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "target", "map"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    print(json.dumps(verify(args.build, args.target, args.map), indent=2))


if __name__ == "__main__":
    main()
