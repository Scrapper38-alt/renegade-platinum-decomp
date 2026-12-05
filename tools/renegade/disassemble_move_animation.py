#!/usr/bin/env python3
"""Disassemble a target move-animation stream to readable native VM assembly."""
from __future__ import annotations
import argparse, re, struct
from pathlib import Path


def command_metadata() -> list[tuple[str, str, int]]:
    header = Path("include/data/scripts/btlanimcmd.h").read_text()
    commands = re.findall(r"ScriptCommand\((BTLANIMCMD_\w+),\s*(\w+)\)", header)
    files = "\n".join(Path(p).read_text() for p in ("asm/macros/btlanimcmd.inc", "asm/macros/btlanimfunc.inc"))
    macros = {name: body for name, body in re.findall(r"\.macro\s+(\w+)[^\n]*\n(.*?)\.endm", files, re.S)}
    result = []
    for index, (cmd, fn) in enumerate(commands):
        bodies = [body for body in macros.values() if re.search(r"\.long\s+" + re.escape(cmd) + r"\b", body)]
        if bodies:
            argc = len(re.findall(r"\.long\b", bodies[0])) - 1
        else:
            argc = 0
        result.append((cmd, fn, argc))
    return result


def disassemble(data: bytes) -> list[tuple[int, str, list[int]]]:
    if len(data) % 4:
        raise ValueError(f"animation stream is not 4-byte aligned: {len(data)} bytes")
    words = list(struct.unpack("<" + "I" * (len(data) // 4), data))
    commands = command_metadata()
    result, pos = [], 0
    while pos < len(words):
        start = pos
        opcode = words[pos]
        if opcode >= len(commands):
            raise ValueError(f"unknown opcode 0x{opcode:x} at word {pos}")
        name, fn, base_argc = commands[opcode]
        pos += 1
        if opcode == 45:  # CallFunc writes func ID, argument count, then args.
            if pos + 2 > len(words): raise ValueError(f"truncated CallFunc at {start}")
            argc = words[pos + 1]
            pos += 2 + argc
        elif opcode == 55:  # Emitter callback extra params are consumed by the emitter command.
            if pos >= len(words): raise ValueError(f"truncated SetExtraParams at {start}")
            argc = words[pos]
            pos += 1 + argc
        elif opcode == 78:  # AddSpriteWithFunc has 8 fixed args then a counted tail.
            if pos + 9 > len(words): raise ValueError(f"truncated AddSpriteWithFunc at {start}")
            argc = words[pos + 8]
            pos += 9 + argc
        else:
            pos += base_argc
        if pos > len(words): raise ValueError(f"command {name} overruns stream at word {start}")
        result.append((start, name, words[start + 1:pos]))
    return result


def emit(commands: list[tuple[int, str, list[int]]], out: Path) -> None:
    lines = ['#include "macros/btlanimcmd.inc"', '', 'L_0:']
    for offset, name, args in commands:
        lines.append(f"    // word {offset}: {name.removeprefix('BTLANIMCMD_')}")
        lines.append(f"    .long {name}")
        lines.extend(f"    .long 0x{x:08x}" for x in args)
    lines.append("")
    out.write_text("\n".join(lines), encoding="utf-8")


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("stream", type=Path, help="extracted animation member, e.g. 00239.bin")
    ap.add_argument("output", type=Path)
    args = ap.parse_args()
    commands = disassemble(args.stream.read_bytes())
    emit(commands, args.output)
    print(f"Decoded {len(commands)} commands from {args.stream} into {args.output}")

if __name__ == "__main__":
    main()
