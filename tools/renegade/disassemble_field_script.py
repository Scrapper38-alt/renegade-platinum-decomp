#!/usr/bin/env python3
"""Disassemble fixed-width field-script commands from a script NARC member.

Opcode IDs and command widths are read from the repository's script command
table and assembler macros. Commands with variable-width or target-specific
encodings stop the linear decode at the first unknown opcode.
"""

from __future__ import annotations

import argparse
import re
import struct
from pathlib import Path


WIDTHS = {"byte": 1, "short": 2, "long": 4, "4byte": 4, "word": 4}


def read_narc_member(path: Path, index: int) -> bytes:
    blob = path.read_bytes()
    if len(blob) < 16 or blob[:4] != b"NARC":
        raise ValueError(f"{path}: not a NARC archive")

    cursor = struct.unpack_from("<H", blob, 0x0C)[0]
    section_count = struct.unpack_from("<H", blob, 0x0E)[0]
    fat = image = None
    for _ in range(section_count):
        tag = blob[cursor:cursor + 4]
        size = struct.unpack_from("<I", blob, cursor + 4)[0]
        if tag in (b"GMIF", b"FIMG") and cursor + size > len(blob) and cursor + 8 <= len(blob):
            # Some reference NARCs declare padding beyond NitroFS's FAT slice.
            image = blob[cursor + 8:]
            break
        if size < 8 or cursor + size > len(blob):
            raise ValueError(f"{path}: invalid NARC section at {cursor:#x}")
        if tag in (b"BTAF", b"FATB"):
            fat = blob[cursor + 8:cursor + size]
        elif tag in (b"GMIF", b"FIMG"):
            image = blob[cursor + 8:cursor + size]
        cursor += size

    if fat is None or image is None or len(fat) < 4:
        raise ValueError(f"{path}: missing FATB or FIMG")
    count = struct.unpack_from("<H", fat, 0)[0]
    if not 0 <= index < count:
        raise ValueError(f"member index {index} is outside archive (count {count})")
    start, end = struct.unpack_from("<II", fat, 4 + 8 * index)
    if start > end or end > len(image):
        raise ValueError(f"{path}: member {index} has invalid bounds")
    return image[start:end]


def command_table(header: Path) -> list[str]:
    pattern = re.compile(r"ScriptCommand\((SCRCMD_[A-Z0-9_]+),")
    return [match.group(1).removeprefix("SCRCMD_") for match in pattern.finditer(header.read_text())]


def command_widths(macros_path: Path, opcodes: list[str]) -> dict[int, tuple[str, int, str]]:
    lines = macros_path.read_text().splitlines()
    macro_pattern = re.compile(r"\.macro\s+(\w+)")
    directive_pattern = re.compile(r"\.(byte|short|long|4byte|word)\s*(.*)")
    command_pattern = re.compile(r"SCRCMD_([A-Z0-9_]+)")
    result: dict[int, tuple[str, int, str]] = {}

    cursor = 0
    while cursor < len(lines):
        match = macro_pattern.search(lines[cursor])
        if not match:
            cursor += 1
            continue

        macro_name = match.group(1)
        body: list[str] = []
        cursor += 1
        while cursor < len(lines) and not re.search(r"\.endm\b", lines[cursor]):
            body.append(lines[cursor].split("//", 1)[0].strip())
            cursor += 1
        cursor += 1

        command = None
        width = 2
        command_count = 0
        for line in body:
            directive = directive_pattern.match(line)
            if not directive:
                continue
            kind, operands = directive.groups()
            values = [value for value in operands.split(",") if value.strip()]
            command_match = command_pattern.fullmatch(values[0].strip()) if kind == "short" and len(values) == 1 else None
            if command_match:
                command_count += 1
                command = command_match.group(1)
                continue
            if command_count:
                width += len(values) * WIDTHS[kind]

        # Ignore aliases that expand to multiple commands and data-bearing
        # helpers whose width cannot be derived from one fixed opcode macro.
        if command_count != 1 or command not in opcodes:
            continue
        opcode = opcodes.index(command)
        result[opcode] = (command, width, macro_name)

    return result


def entry_offsets(member: bytes) -> list[int]:
    # ScriptEntryEnd is the halfword marker 0xFD13 immediately after the
    # relative-pointer table.
    for count in range(1, min(256, len(member) // 4) + 1):
        marker = count * 4
        if marker + 2 > len(member) or struct.unpack_from("<H", member, marker)[0] != 0xFD13:
            continue
        offsets = []
        for index in range(count):
            relative = struct.unpack_from("<i", member, index * 4)[0]
            offset = index * 4 + 4 + relative
            if offset < marker + 2 or offset >= len(member):
                break
            offsets.append(offset)
        if len(offsets) == count:
            return offsets
    raise ValueError("could not find a valid ScriptEntryEnd pointer table")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path, help="scr_seq.narc")
    parser.add_argument("member", type=int, help="zero-based NARC member index")
    parser.add_argument("--project-root", type=Path, default=Path(__file__).resolve().parents[2])
    parser.add_argument("--max-instructions", type=int, default=300)
    args = parser.parse_args()

    member = read_narc_member(args.archive, args.member)
    entries = entry_offsets(member)
    opcodes = command_table(args.project_root / "include/data/scripts/scrcmd.h")
    widths = command_widths(args.project_root / "asm/macros/scrcmd.inc", opcodes)

    print(f"member {args.member}: {len(member)} bytes")
    print("entry offsets:", entries)
    cursor = min(entries)
    seen: set[int] = set()
    for _ in range(args.max_instructions):
        if cursor in seen or cursor + 2 > len(member):
            break
        seen.add(cursor)
        opcode = struct.unpack_from("<H", member, cursor)[0]
        decoded = widths.get(opcode)
        if decoded is None:
            print(f"{cursor:04x}: unknown/data {opcode:#06x} {member[cursor:cursor + 16].hex(' ')}")
            break
        name, width, macro = decoded
        if cursor + width > len(member):
            print(f"{cursor:04x}: truncated {name} (expected {width} bytes)")
            break
        arguments = member[cursor + 2:cursor + width]
        suffix = f" [{macro}]" if macro != name.title().replace("_", "") else ""
        if name in {"GOTO", "CALL"} and len(arguments) == 4:
            relative = struct.unpack_from("<i", arguments)[0]
            suffix += f" -> {cursor + width + relative:#06x}"
        elif name in {"GOTOIF", "CALLIF"} and len(arguments) == 5:
            relative = struct.unpack_from("<i", arguments, 1)[0]
            suffix += f" -> {cursor + width + relative:#06x}"
        print(f"{cursor:04x}: {name:34} {arguments.hex(' ')}{suffix}")
        cursor += width


if __name__ == "__main__":
    main()
