#!/usr/bin/env python3
"""Extract trainer NARCs from a Nintendo DS ROM using its FNT/FAT tables."""
from __future__ import annotations
import argparse
import struct
from pathlib import Path

TARGETS = {
    "/poketool/trainer/trdata.narc": "trdata.narc",
    "/poketool/trainer/trpoke.narc": "trpoke.narc",
}

def files_in_rom(rom: bytes) -> dict[str, tuple[int, int]]:
    fnt_off, fnt_size = struct.unpack_from("<II", rom, 0x40)
    fat_off, fat_size = struct.unpack_from("<II", rom, 0x48)
    fnt = rom[fnt_off:fnt_off + fnt_size]
    fat = rom[fat_off:fat_off + fat_size]
    if len(fnt) != fnt_size or len(fat) != fat_size or fat_size % 8:
        raise ValueError("Invalid FNT/FAT bounds")
    found: dict[str, tuple[int, int]] = {}
    active: set[int] = set()
    def walk(directory_id: int, path: str) -> None:
        if directory_id in active:
            raise ValueError(f"Directory loop at ID 0x{directory_id + 0xF000:04x}")
        active.add(directory_id)
        off, first_file_id, _parent = struct.unpack_from("<IHH", fnt, directory_id * 8)
        cursor, file_id = off, first_file_id
        while cursor < len(fnt):
            tag = fnt[cursor]
            cursor += 1
            if tag == 0:
                break
            is_dir, name_len = bool(tag & 0x80), tag & 0x7F
            name = fnt[cursor:cursor + name_len].decode("ascii")
            cursor += name_len
            child_path = path + "/" + name
            if is_dir:
                child_id = struct.unpack_from("<H", fnt, cursor)[0] - 0xF000
                cursor += 2
                walk(child_id, child_path)
            else:
                if file_id * 8 + 8 > len(fat):
                    raise ValueError(f"FAT entry {file_id} out of bounds")
                start, end = struct.unpack_from("<II", fat, file_id * 8)
                found[child_path] = (start, end)
                file_id += 1
        else:
            raise ValueError(f"Unterminated FNT directory {path}")
        active.remove(directory_id)
    walk(0, "")
    return found

def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("rom", type=Path)
    parser.add_argument("out_dir", type=Path)
    args = parser.parse_args()
    rom = args.rom.read_bytes()
    table = files_in_rom(rom)
    args.out_dir.mkdir(parents=True, exist_ok=True)
    for internal, filename in TARGETS.items():
        try:
            start, end = table[internal]
        except KeyError:
            raise SystemExit(f"Missing {internal} in {args.rom}")
        if end < start or end > len(rom):
            raise SystemExit(f"Invalid FAT range for {internal}: 0x{start:x}..0x{end:x}")
        payload = rom[start:end]
        if not payload.startswith(b"NARC"):
            raise SystemExit(f"{internal} does not begin with a NARC header")
        output = args.out_dir / filename
        output.write_bytes(payload)
        print(f"{internal}: {len(payload)} bytes -> {output}")

if __name__ == "__main__":
    main()
