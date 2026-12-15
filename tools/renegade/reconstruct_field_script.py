#!/usr/bin/env python3
"""Translate a fixed width field script and its movement data into native macros.

The input must contain a contiguous command region followed by movement actions.
Scripts with embedded data or commands absent from the macro table need manual
reconstruction. The generated source must be built and compared to the reference.
"""

import argparse
import json
import re
import struct
import subprocess
from pathlib import Path

from disassemble_field_script import command_table, command_widths, entry_offsets, read_narc_member, WIDTHS


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    parser.add_argument("member", type=int)
    parser.add_argument("source", type=Path, help="existing source with ScriptEntry declarations")
    parser.add_argument("output", type=Path, help="destination source file")
    parser.add_argument("--project-root", type=Path, default=Path(__file__).resolve().parents[2])
    parser.add_argument("--cpp", default="cc", help="C preprocessor driver")
    parser.add_argument("--labels", type=Path, help="JSON mapping of hexadecimal offsets to names")
    parser.add_argument("--entries", type=Path, help="JSON list of entry names in reference order")
    parser.add_argument("--code-end", type=lambda x: int(x, 0), help="end of commands when no movement is referenced")
    args = parser.parse_args()
    root = args.project_root.resolve()
    source = args.source.read_text()
    member = read_narc_member(args.archive, args.member)
    entries = entry_offsets(member)
    entry_names = re.findall(r"^\s*ScriptEntry\s+(\w+)", source, re.M)
    if args.entries:
        entry_names = json.loads(args.entries.read_text())
    if len(entry_names) != len(entries):
        raise ValueError("source and reference have different entry counts")
    includes = re.findall(r'^#include\s+"[^"]+"', source, re.M)
    local_defines = re.findall(r"^#define\s+\w+[^\n]*", source, re.M)
    prefix = re.sub(r"[^A-Za-z0-9]", "", args.source.parent.name.title())
    widths = command_widths(root / "asm/macros/scrcmd.inc", command_table(root / "include/data/scripts/scrcmd.h"))
    macro_text = (root / "asm/macros/scrcmd.inc").read_text()
    macros = {}
    for match in re.finditer(r"(?ms)^\s*\.macro\s+(\w+)([^\n]*)\n(.*?)^\s*\.endm", macro_text):
        name, params, body = match.groups()
        macros[name] = ([p.strip().split("=")[0] for p in params.split(",") if p.strip()], body)
    command = [args.cpp, "-E", "-dM", "-x", "assembler-with-cpp", "-Iinclude", "-Iasm", "-Ibuild", "-I.", str(args.source.resolve())]
    defines = subprocess.run(command, cwd=root, check=True, capture_output=True, text=True).stdout
    symbols = {name: int(value, 0) for name, value in re.findall(r"^#define\s+(\w+)\s+(0x[\da-fA-F]+|\d+)\s*$", defines, re.M)}
    movement_header = root / "build/generated/movement_actions.h"
    symbols.update({name: int(value) for name, value in re.findall(r"\b(MOVEMENT_ACTION_\w+)\s*=\s*(\d+)", movement_header.read_text())})
    text_prefixes = set(re.findall(r"\b(\w+_Text_)\w+", source))
    preferred = set(re.findall(r"\b\w+\b", source))
    symbols_by_value = {}
    for name, value in symbols.items():
        symbols_by_value.setdefault(value, []).append(name)

    def symbol(kind, value):
        prefixes = {"messageID": tuple(text_prefixes), "flagID": ("FLAG_",), "localID": ("LOCALID_",),
                    "varID": ("VAR_",), "destVarID": ("VAR_",), "destVar": ("VAR_",),
                    "countdownVarID": ("VAR_",), "valueOrVarID": ("VAR_",), "species": ("SPECIES_",),
                    "item": ("ITEM_",), "badgeID": ("BADGE_ID_",), "seqID": ("SE_", "SEQ_"),
                    "dir": ("DIR_",), "movementType": ("MOVEMENT_TYPE_",), "signpostType": ("SIGNPOST_TYPE_",),
                    "scriptID": ("CommonScript_",), "command": ("SIGNPOST_CMD_",),
                    "selectedOptionVar": ("VAR_",), "unused": ("VAR_",)}
        candidates = [s for s in symbols_by_value.get(value, []) if s.startswith(prefixes.get(kind, ()))]
        return min(candidates, key=lambda s: (s not in preferred, len(s), s)) if candidates else (str(value) if value < 256 else f"0x{value:04X}")

    labels = {}
    if args.labels:
        labels.update({int(offset, 0): name for offset, name in json.loads(args.labels.read_text()).items()})
    entry_aliases = {}
    for offset, name in zip(entries, entry_names):
        if offset in entry_aliases:
            entry_aliases[offset].append(name)
        else:
            entry_aliases[offset] = [name]
            labels[offset] = name
    code_targets, movement_targets = set(entries), set()
    records = []
    cursor = min(entries)
    limit = args.code_end if args.code_end is not None else len(member)
    while cursor < limit:
        if limit - cursor <= 3 and not any(member[cursor:limit]):
            break
        if cursor + 2 > limit:
            raise ValueError(f"truncated opcode at {cursor:#x}")
        opcode = struct.unpack_from("<H", member, cursor)[0]
        if opcode not in widths:
            raise ValueError(f"unknown opcode {opcode:#x} at {cursor:#x}")
        name, size, macro = widths[opcode]
        if cursor + size > limit:
            raise ValueError(f"truncated {macro} at {cursor:#x}")
        operands = []
        pos = cursor + 2
        if name in ("GOTO", "CALL", "GOTOIF", "CALLIF"):
            if name.endswith("IF"):
                operands.append(str(member[pos]))
                pos += 1
            target = cursor + size + struct.unpack_from("<i", member, pos)[0]
            code_targets.add(target)
            operands.append(target)
        elif name == "APPLYMOVEMENT":
            operands.append(symbol("localID", struct.unpack_from("<H", member, pos)[0]))
            target = cursor + size + struct.unpack_from("<i", member, pos + 2)[0]
            movement_targets.add(target)
            limit = min(limit, target)
            operands.append(target)
        else:
            params, body = macros[macro]
            fields = re.findall(r"^\s*\.(byte|short|long|4byte|word)\s+(?:\\(\w+)|(0x[\da-fA-F]+|\d+))\s*(?://[^\n]*)?$", body, re.M)
            if {param for _, param, _ in fields if param} != set(params):
                raise ValueError(f"unsupported operand layout for {macro} at {cursor:#x}")
            values = {}
            for directive, param, literal in fields:
                width = WIDTHS[directive]
                value = int.from_bytes(member[pos:pos + width], "little")
                if param:
                    kind = "localID" if macro == "AddObject" and param == "arg0" else param
                    values[param] = symbol(kind, value)
                elif value != int(literal, 0):
                    raise ValueError(f"unexpected fixed operand for {macro} at {pos:#x}")
                pos += width
            operands.extend(values[param] for param in params)
            if pos != cursor + size:
                raise ValueError(f"unexpected width for {macro} at {cursor:#x}")
        records.append((cursor, macro, operands))
        cursor += size
    if any(member[cursor:limit]) or limit % 4 and movement_targets:
        raise ValueError("unexpected data between commands and movements")
    boundaries = {record[0] for record in records}
    if not code_targets <= boundaries:
        raise ValueError("a branch points outside the decoded command boundaries")
    if movement_targets and (limit % 4 or any((offset - limit) % 4 for offset in movement_targets)):
        raise ValueError("unaligned movement target")
    for offset in sorted(code_targets):
        labels.setdefault(offset, f"{prefix}_Script_{offset:04X}")
    for offset in sorted(movement_targets):
        labels.setdefault(offset, f"{prefix}_Movement_{offset:04X}")
    actions = {}
    movement_text = (root / "asm/macros/movement.inc").read_text()
    for match in re.finditer(r"(?ms)^\s*\.macro\s+(\w+)[^\n]*\n(.*?)^\s*\.endm", movement_text):
        macro, body = match.groups()
        action = re.search(r"\.short\s+(MOVEMENT_ACTION_\w+)", body)
        if action and action.group(1) in symbols:
            actions.setdefault(symbols[action.group(1)], macro)
    lines = includes + ([""] + local_defines if local_defines else []) + [""] + [f"    ScriptEntry {name}" for name in entry_names] + ["    ScriptEntryEnd", ""]
    for offset, macro, operands in records:
        if offset in labels:
            lines.extend(["", labels[offset] + ":"])
            lines.extend(name + ":" for name in entry_aliases.get(offset, [])[1:])
        values = [labels[value] if isinstance(value, int) else value for value in operands]
        lines.append("    " + macro + (" " + ", ".join(values) if values else ""))
    if movement_targets:
        lines.extend(["", "    .balign 4, 0", ""])
        if (len(member) - limit) % 4:
            raise ValueError("incomplete movement action")
        for offset in range(limit, len(member), 4):
            if offset in labels:
                lines.extend(["", labels[offset] + ":"])
            action, count = struct.unpack_from("<HH", member, offset)
            if action not in actions:
                raise ValueError(f"unknown movement action {action:#x} at {offset:#x}")
            macro = actions[action]
            if macro == "EndMovement" and count != 0:
                raise ValueError(f"unexpected movement terminator at {offset:#x}")
            lines.append("    " + macro + (f" {count}" if macro != "EndMovement" and count != 1 else ""))
    args.output.write_text("\n".join(lines).rstrip() + "\n")


if __name__ == "__main__":
    main()
