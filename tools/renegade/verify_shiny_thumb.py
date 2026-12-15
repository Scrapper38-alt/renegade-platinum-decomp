#!/usr/bin/env python3
"""Compare the two ROMs' shiny predicates using their Thumb instructions."""

import argparse
import random
import struct
import subprocess
from pathlib import Path

from verify_engine_reconstruction import arm9_image


def run_predicate(image, start, trainer, personality):
    """Execute the small Thumb leaf routine. Reject unexpected instructions."""
    registers = [trainer, personality, 0, 0, 0, 0, 0, 0]
    pc = start
    carry = False
    for _ in range(32):
        instruction = struct.unpack_from("<H", image, pc)[0]
        pc += 2
        if instruction & 0xf800 in (0x0000, 0x0800):
            shift = (instruction >> 6) & 31
            source = registers[(instruction >> 3) & 7]
            dest = instruction & 7
            if instruction & 0xf800 == 0:
                registers[dest] = (source << shift) & 0xffffffff
            else:
                registers[dest] = source >> (shift or 32)
        elif instruction & 0xffc0 in (0x4000, 0x4040):
            dest = instruction & 7
            source = registers[(instruction >> 3) & 7]
            if instruction & 0xffc0 == 0x4000:
                registers[dest] &= source
            else:
                registers[dest] ^= source
        elif instruction & 0xf800 == 0x4800:
            literal = ((pc + 2) & ~3) + (instruction & 255) * 4
            registers[(instruction >> 8) & 7] = struct.unpack_from("<I", image, literal)[0]
        elif instruction & 0xf800 == 0x2800:
            carry = registers[(instruction >> 8) & 7] >= (instruction & 255)
        elif instruction & 0xf800 == 0x2000:
            registers[(instruction >> 8) & 7] = instruction & 255
        elif instruction & 0xff00 == 0xd200:
            if carry:
                displacement = instruction & 255
                pc += 2 + 2 * (displacement if displacement < 128 else displacement - 256)
        elif instruction & 0xf800 == 0xe000:
            displacement = instruction & 0x7ff
            pc += 2 + 2 * (displacement if displacement < 1024 else displacement - 2048)
        elif instruction == 0x4770:
            return registers[0]
        else:
            raise ValueError(f"Unexpected Thumb instruction {instruction:04x} at {pc - 2:x}")
    raise ValueError("Predicate did not return")


def verify(target, rebuilt, elf, nm):
    base, build = arm9_image(rebuilt)
    _, reference = arm9_image(target)
    symbols = subprocess.check_output([nm, "-S", str(elf)], text=True)
    matches = [line.split() for line in symbols.splitlines()
               if line.split()[-1:] == ["Pokemon_IsPersonalityShiny"]]
    if len(matches) != 1:
        raise ValueError("Missing or ambiguous shiny predicate symbol")
    start = (int(matches[0][0], 16) & ~1) - base
    # US Complete reference entry, including its PC-relative literal.
    target_start = 0x75e38
    rng = random.Random(512)
    cases = 0
    for xor_value in range(65536):
        trainer = rng.getrandbits(32)
        high = rng.getrandbits(16)
        low = xor_value ^ (trainer >> 16) ^ (trainer & 0xffff) ^ high
        personality = (high << 16) | low
        expected = int(xor_value < 128)
        actual = run_predicate(build, start, trainer, personality)
        original = run_predicate(reference, target_start, trainer, personality)
        if actual != expected or original != expected:
            raise ValueError(f"XOR {xor_value}: build={actual}, target={original}, expected={expected}")
        cases += 1
    return cases


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path)
    parser.add_argument("rebuilt", type=Path)
    parser.add_argument("elf", type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    args = parser.parse_args()
    print(f"Shiny XOR values matched: {verify(args.target, args.rebuilt, args.elf, args.nm)}/65536")


if __name__ == "__main__":
    main()
