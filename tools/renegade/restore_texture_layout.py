#!/usr/bin/env python3
"""Pack a PNG sheet and restore the recorded NSBTX texture storage layout.

The layout lists texture names sharing each consecutive storage slot. Pixel
data is always generated from the sheet, including slots with identical data.
"""

import argparse
import json
from pathlib import Path
import struct
import subprocess
import tempfile


def restore_layout(data: bytes, slots: list[list[str]]) -> bytes:
    result = bytearray(data)
    if result[:4] != b"BTX0":
        raise ValueError("Expected a BTX0 file")
    chunk = struct.unpack_from("<I", result, 16)[0]
    if result[chunk:chunk + 4] != b"TEX0":
        raise ValueError("Expected a TEX0 chunk")
    dictionary = chunk + struct.unpack_from("<H", result, chunk + 14)[0]
    count = result[dictionary + 1]
    entries = dictionary + struct.unpack_from("<H", result, dictionary + 6)[0]
    entry_size, names_offset = struct.unpack_from("<HH", result, entries)
    if entry_size != 8:
        raise ValueError("Unexpected texture dictionary entry size")
    texture_start = chunk + struct.unpack_from("<I", result, chunk + 20)[0]
    texture_size = struct.unpack_from("<H", result, chunk + 12)[0] * 8
    textures = {}
    for i in range(count):
        name_start = entries + names_offset + i * 16
        name = bytes(result[name_start:name_start + 16]).split(b"\0")[0].decode("ascii")
        entry = entries + 4 + i * entry_size
        offset, flags, dimensions = struct.unpack_from("<HHI", result, entry)
        if (flags >> 10) & 7 != 3 or dimensions & 0x7ff != 32 or (dimensions >> 11) & 0x7ff != 32:
            raise ValueError("Layout restoration requires 32x32 4bpp textures")
        start = texture_start + offset * 8
        pixels = bytes(result[start:start + 512])
        if len(pixels) != 512 or name in textures:
            raise ValueError("Invalid texture dictionary")
        textures[name] = (entry, pixels)

    used = set()
    pixels = bytearray()
    for slot in slots:
        if not slot:
            raise ValueError("Empty texture slot")
        reference = textures[slot[0]][1]
        for name in slot:
            if name in used or textures[name][1] != reference:
                raise ValueError("Duplicate name or incompatible shared texture")
            used.add(name)
            struct.pack_into("<H", result, textures[name][0], len(pixels) // 8)
        pixels.extend(reference)
    if used != textures.keys() or len(pixels) // 8 > 65535:
        raise ValueError("Incomplete or oversized texture layout")

    delta = len(pixels) - texture_size
    for field in (36, 40, 56):
        offset = struct.unpack_from("<I", result, chunk + field)[0]
        if offset < texture_start - chunk + texture_size:
            raise ValueError("Unexpected data inside texture storage")
        struct.pack_into("<I", result, chunk + field, offset + delta)
    struct.pack_into("<H", result, chunk + 12, len(pixels) // 8)
    struct.pack_into("<I", result, chunk + 4, struct.unpack_from("<I", result, chunk + 4)[0] + delta)
    struct.pack_into("<I", result, 8, len(result) + delta)
    result[texture_start:texture_start + texture_size] = pixels
    return bytes(result)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("compiler")
    parser.add_argument("sheet", type=Path)
    parser.add_argument("layout", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    layout = json.loads(args.layout.read_text())
    with tempfile.TemporaryDirectory() as directory:
        packed = Path(directory) / "packed.nsbtx"
        subprocess.run([
            args.compiler, "pack", "--texture", str(args.sheet),
            "--name", layout["textureName"], "--spritesheet", "--num-frames", "16",
            "--format", "4bpp", "--extract-palette", str(packed),
        ], check=True)
        args.output.write_bytes(restore_layout(packed.read_bytes(), layout["slots"]))


if __name__ == "__main__":
    main()
