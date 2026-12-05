#!/usr/bin/env python3
"""Inventory and compare Nintendo DS ROM filesystem components.

This tool intentionally reports byte-level component differences only. NARC
members, compressed resources, and game semantics require category-specific
normalization before a difference can be called gameplay-relevant.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import struct
from pathlib import Path


def u16(data: bytes, pos: int) -> int:
    return struct.unpack_from("<H", data, pos)[0]


def u32(data: bytes, pos: int) -> int:
    return struct.unpack_from("<I", data, pos)[0]


def digest(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def parse_fnt(data: bytes, offset: int, size: int) -> dict[str, int]:
    """Return NitroFS path -> FAT ID by walking the directory name table."""
    fnt = data[offset : offset + size]
    if len(fnt) < 8:
        raise ValueError("ROM has a truncated FNT")
    directory_count = u16(fnt, 6)
    if directory_count == 0:
        raise ValueError("invalid FNT directory count: zero")
    directories = []
    for i in range(directory_count):
        pos = i * 8
        if pos + 8 > len(fnt):
            raise ValueError("FNT directory table extends past FNT")
        subtable, first_file, parent = struct.unpack_from("<IHH", fnt, pos)
        directories.append((subtable, first_file, parent))

    files: dict[str, int] = {}
    seen: set[int] = set()

    def walk(directory_id: int, prefix: str) -> None:
        if directory_id in seen:
            raise ValueError(f"cyclic or duplicated FNT directory 0x{directory_id:04x}")
        seen.add(directory_id)
        idx = directory_id - 0xF000
        subtable, next_file, _parent = directories[idx]
        cursor = subtable
        while cursor < len(fnt):
            tag = fnt[cursor]
            cursor += 1
            if tag == 0:
                break
            is_dir = bool(tag & 0x80)
            name_len = tag & 0x7F
            if cursor + name_len > len(fnt):
                raise ValueError("FNT name extends past FNT")
            name = fnt[cursor : cursor + name_len].decode("ascii", errors="replace")
            cursor += name_len
            path = f"{prefix}/{name}" if prefix else name
            if is_dir:
                if cursor + 2 > len(fnt):
                    raise ValueError("FNT child directory ID is truncated")
                child_id = u16(fnt, cursor)
                cursor += 2
                walk(child_id, path)
            else:
                if path in files:
                    raise ValueError(f"duplicate NitroFS path: {path}")
                files[path] = next_file
                next_file += 1
        else:
            raise ValueError(f"unterminated FNT directory {prefix!r}")

    walk(0xF000, "")
    return files


def rom_inventory(path: Path, extract: Path | None = None) -> dict:
    data = path.read_bytes()
    if len(data) < 0x200:
        raise ValueError(f"{path} is too short to be a Nintendo DS ROM")
    fnt_off, fnt_size = u32(data, 0x40), u32(data, 0x44)
    fat_off, fat_size = u32(data, 0x48), u32(data, 0x4C)
    if not fnt_off or not fnt_size or not fat_off or fat_size % 8:
        raise ValueError(f"{path} has invalid FNT/FAT bounds")
    if fnt_off + fnt_size > len(data) or fat_off + fat_size > len(data):
        raise ValueError(f"{path} has FNT/FAT data outside the image")
    paths = parse_fnt(data, fnt_off, fnt_size)
    count = fat_size // 8
    files = []
    for file_id in range(count):
        start, end = struct.unpack_from("<II", data, fat_off + file_id * 8)
        if start > end or end > len(data):
            raise ValueError(f"invalid FAT entry {file_id}: {start:#x}..{end:#x}")
        blob = data[start:end]
        files.append({
            "id": file_id,
            "path": next((p for p, fid in paths.items() if fid == file_id), None),
            "offset": start,
            "size": len(blob),
            "sha256": digest(blob),
        })
        if extract is not None:
            relpath = next((p for p, fid in paths.items() if fid == file_id), None)
            if relpath is not None:
                target = extract / relpath
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_bytes(blob)

    overlays = {}
    for name, table_off, table_size in (
        ("arm9", u32(data, 0x50), u32(data, 0x54)),
        ("arm7", u32(data, 0x58), u32(data, 0x5C)),
    ):
        rows = []
        if table_off and table_size:
            if table_size % 32 or table_off + table_size > len(data):
                raise ValueError(f"invalid {name} overlay table")
            for p in range(table_off, table_off + table_size, 32):
                overlay_id, ram_addr, ram_size, bss_size, init_start, init_end, file_id, flags = struct.unpack_from("<8I", data, p)
                rows.append({
                    "overlay_id": overlay_id,
                    "ram_address": ram_addr,
                    "ram_size": ram_size,
                    "bss_size": bss_size,
                    "init_start": init_start,
                    "init_end": init_end,
                    "file_id": file_id,
                    "flags": flags,
                    "file_sha256": files[file_id]["sha256"] if file_id < count else None,
                })
        overlays[name] = rows

    arm9_off, arm9_size = u32(data, 0x20), u32(data, 0x2C)
    arm7_off, arm7_size = u32(data, 0x30), u32(data, 0x3C)
    return {
        "rom": str(path),
        "size": len(data),
        "header": {
            "title": data[0:12].decode("ascii", errors="replace").rstrip("\0"),
            "game_code": data[0x0C:0x10].decode("ascii", errors="replace"),
            "revision": data[0x1E],
        },
        "arm9": {"offset": arm9_off, "size": arm9_size, "sha256": digest(data[arm9_off:arm9_off + arm9_size])},
        "arm7": {"offset": arm7_off, "size": arm7_size, "sha256": digest(data[arm7_off:arm7_off + arm7_size])},
        "overlays": overlays,
        "files": files,
    }


def compare(left: dict, right: dict) -> dict:
    lpaths = {row["path"]: row for row in left["files"] if row["path"] is not None}
    rpaths = {row["path"]: row for row in right["files"] if row["path"] is not None}
    lids = {row["id"]: row for row in left["files"]}
    rids = {row["id"]: row for row in right["files"]}
    paths = sorted(set(lpaths) | set(rpaths))
    changes = []
    for path in paths:
        a, b = lpaths.get(path), rpaths.get(path)
        if a is None or b is None or a["sha256"] != b["sha256"]:
            changes.append({"path": path, "left": a, "right": b})
    id_changes = []
    for file_id in sorted(set(lids) | set(rids)):
        a, b = lids.get(file_id), rids.get(file_id)
        if a is None or b is None or a["sha256"] != b["sha256"] or a["path"] != b["path"]:
            id_changes.append({"id": file_id, "left": a, "right": b})
    return {
        "left": left["rom"], "right": right["rom"],
        "summary": {
            "left_file_count": len(left["files"]),
            "right_file_count": len(right["files"]),
            "changed_named_paths": len(changes),
            "changed_fat_entries": len(id_changes),
            "arm9_equal": left["arm9"]["sha256"] == right["arm9"]["sha256"],
            "arm7_equal": left["arm7"]["sha256"] == right["arm7"]["sha256"],
            "overlays_equal": left["overlays"] == right["overlays"],
            "headers": {"left": left["header"], "right": right["header"]},
        },
        "changed_paths": changes,
        "changed_fat_entries": id_changes,
        "left_overlays": left["overlays"],
        "right_overlays": right["overlays"],
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("roms", nargs="+", type=Path, help="one ROM to inventory, or two ROMs to compare")
    parser.add_argument("--output", type=Path, help="write JSON output to this path")
    parser.add_argument("--extract", type=Path, help="extract named NitroFS files for a single ROM")
    args = parser.parse_args()
    if len(args.roms) not in (1, 2):
        parser.error("provide exactly one ROM for inventory or two ROMs for comparison")
    if args.extract and len(args.roms) != 1:
        parser.error("--extract requires exactly one input ROM")
    inventories = [rom_inventory(path, args.extract if index == 0 else None) for index, path in enumerate(args.roms)]
    result = inventories[0] if len(inventories) == 1 else compare(*inventories)
    encoded = json.dumps(result, indent=2, ensure_ascii=False) + "\n"
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(encoded, encoding="utf-8")
    else:
        print(encoded, end="")


if __name__ == "__main__":
    main()
