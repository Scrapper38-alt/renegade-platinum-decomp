#!/usr/bin/env python3
"""Describe byte differences for each changed field script NARC member."""

from __future__ import annotations

import argparse
import json
import re
import struct
from pathlib import Path


def read_narc_members(path: Path) -> tuple[dict[int, bytes], list[int]]:
    blob = path.read_bytes()
    if len(blob) < 16 or blob[:4] != b"NARC":
        raise ValueError(f"{path}: not a NARC archive")

    cursor = struct.unpack_from("<H", blob, 0x0C)[0]
    section_count = struct.unpack_from("<H", blob, 0x0E)[0]
    fat = fimg = None
    for _ in range(section_count):
        tag = blob[cursor:cursor + 4]
        size = struct.unpack_from("<I", blob, cursor + 4)[0]
        if tag in (b"GMIF", b"FIMG") and size >= 8 and cursor + size > len(blob):
            # The target ROM's script archive declares trailing padding that
            # NitroFS omits. Keep the payload bytes actually present in FAT.
            fimg = blob[cursor + 8:]
            break
        if size < 8 or cursor + size > len(blob):
            raise ValueError(f"{path}: invalid NARC section at {cursor:#x}")
        if tag in (b"BTAF", b"FATB"):
            fat = blob[cursor + 8:cursor + size]
        elif tag in (b"GMIF", b"FIMG"):
            fimg = blob[cursor + 8:cursor + size]
        cursor += size

    if fat is None or fimg is None or len(fat) < 4:
        raise ValueError(f"{path}: missing FATB or FIMG section")

    count = struct.unpack_from("<H", fat, 0)[0]
    if 4 + 8 * count > len(fat):
        raise ValueError(f"{path}: truncated FATB")
    members = {}
    invalid = []
    for index in range(count):
        start, end = struct.unpack_from("<II", fat, 4 + 8 * index)
        if start > end or end > len(fimg):
            invalid.append(index)
            continue
        members[index] = fimg[start:end]
    return members, invalid


def read_member_names(path: Path) -> list[str]:
    records = path.read_bytes().decode("ascii", errors="replace").split("\x1e")
    names = []
    for record in records[1:]:
        fields = record.strip("\x00").split("\x1f")
        names.append(fields[-1] if fields else "")
    return names


def read_script_entry_offsets(name: str | None, member: bytes, source_root: Path) -> list[int] | None:
    """Read a script member's own entry table, terminated by ScriptEntryEnd."""
    if not name or not name.startswith("scripts_"):
        return None

    # ScriptEntry emits one 32-bit relative pointer; ScriptEntryEnd emits the
    # 16-bit marker 0xFD13. The target and rebuilt files can have different
    # entry counts, so the member itself is the authoritative source.
    max_entries = min(len(member) // 4, 256)
    for count in range(1, max_entries + 1):
        marker_position = count * 4
        if marker_position + 2 > len(member):
            break
        if struct.unpack_from("<H", member, marker_position)[0] != 0xFD13:
            continue
        offsets = []
        for index in range(count):
            pointer_position = index * 4
            relative_offset = struct.unpack_from("<i", member, pointer_position)[0]
            offset = pointer_position + 4 + relative_offset
            if offset < marker_position + 2 or offset >= len(member):
                break
            offsets.append(offset)
        if len(offsets) == count:
            return offsets

    # Keep useful diagnostics for legacy or malformed members without a
    # readable ScriptEntryEnd marker.
    map_name = name.removeprefix("scripts_")
    source_path = source_root / map_name / "scripts.s"
    if not source_path.is_file():
        return None
    count = len(re.findall(r"^\s*ScriptEntry\s+[A-Za-z_][A-Za-z0-9_]*", source_path.read_text(encoding="utf-8"), re.M))
    if count == 0 or count * 4 > len(member):
        return None
    return [index * 4 + 4 + struct.unpack_from("<i", member, index * 4)[0] for index in range(count)]


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("clean", type=Path, help="clean Platinum scr_seq.narc")
    parser.add_argument("target", type=Path, help="target Renegade scr_seq.narc")
    parser.add_argument("rebuilt", type=Path, help="rebuilt scr_seq.narc")
    parser.add_argument("records", type=Path, help="build/res/field/maps/scr_seq.recs")
    parser.add_argument(
        "--source-root",
        type=Path,
        default=Path("res/field/maps"),
        help="map source directory used to count ScriptEntry declarations",
    )
    parser.add_argument("--output", type=Path, help="write JSON report to this path")
    args = parser.parse_args()

    clean, clean_invalid = read_narc_members(args.clean)
    target, target_invalid = read_narc_members(args.target)
    rebuilt, rebuilt_invalid = read_narc_members(args.rebuilt)
    names = read_member_names(args.records)
    mismatches = []
    comparable = matched = 0
    target_changed = sorted(
        index for index in set(clean) | set(target)
        if clean.get(index) != target.get(index)
    )
    unavailable_target = [index for index in target_changed if index not in target]
    target_valid_changed = [index for index in target_changed if index in target]
    unavailable_rebuilt = [index for index in target_valid_changed if index not in rebuilt]
    for index in target_valid_changed:
        target_member, rebuilt_member = target[index], rebuilt.get(index)
        if rebuilt_member is None:
            mismatches.append({
                "index": index,
                "name": names[index] if index < len(names) else None,
                "target_bytes": len(target_member),
                "rebuilt_bytes": None,
                "differing_bytes": None,
                "common_prefix_bytes": None,
                "common_suffix_bytes": None,
                "missing_rebuilt_member": True,
            })
            continue

        comparable += 1
        if target_member == rebuilt_member:
            matched += 1
            continue
        common_prefix = 0
        for left, right in zip(target_member, rebuilt_member):
            if left != right:
                break
            common_prefix += 1
        common_suffix = 0
        max_suffix = min(len(target_member), len(rebuilt_member)) - common_prefix
        while common_suffix < max_suffix and target_member[-1 - common_suffix] == rebuilt_member[-1 - common_suffix]:
            common_suffix += 1
        differing = sum(left != right for left, right in zip(target_member, rebuilt_member))
        differing += abs(len(target_member) - len(rebuilt_member))
        mismatches.append({
            "index": index,
            "name": names[index] if index < len(names) else None,
            "target_bytes": len(target_member),
            "rebuilt_bytes": len(rebuilt_member),
            "differing_bytes": differing,
            "common_prefix_bytes": common_prefix,
            "common_suffix_bytes": common_suffix,
            "missing_member": False,
            "target_entry_offsets": read_script_entry_offsets(
                names[index] if index < len(names) else None,
                target_member,
                args.source_root,
            ),
            "rebuilt_entry_offsets": read_script_entry_offsets(
                names[index] if index < len(names) else None,
                rebuilt_member,
                args.source_root,
            ),
        })

    mismatches.sort(key=lambda row: (
        row["differing_bytes"] if row["differing_bytes"] is not None else -1,
        row["index"],
    ))
    report = {
        "clean_archive": str(args.clean),
        "target_archive": str(args.target),
        "rebuilt_archive": str(args.rebuilt),
        "member_names": str(args.records),
        "summary": {
            "matched_members": matched,
            "comparable_members": comparable,
            "percent": round(100 * matched / comparable, 2) if comparable else 0,
            "mismatched_members": comparable - matched,
            "unavailable_target_indices_excluded": len(unavailable_target),
            "unavailable_rebuilt_indices": unavailable_rebuilt,
            "invalid_member_counts": {
                "clean": len(clean_invalid),
                "target": len(target_invalid),
                "rebuilt": len(rebuilt_invalid),
            },
        },
        "mismatches_by_byte_difference": mismatches,
    }
    encoded = json.dumps(report, indent=2, ensure_ascii=False) + "\n"
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(encoded, encoding="utf-8")
    else:
        print(encoded, end="")


if __name__ == "__main__":
    main()
