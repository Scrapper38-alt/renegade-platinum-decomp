#!/usr/bin/env python3
"""Edit RGB555 palette entries in an SPL particle resource."""

import argparse
import json
from pathlib import Path
import struct


def edit_palettes(data: bytes, edits: list[dict]) -> bytes:
    result = bytearray(data)
    if len(result) < 32 or result[:8] != b" APS12_1":
        raise ValueError("Invalid SPL file header")
    texture_count = struct.unpack_from("<H", result, 10)[0]
    offset = struct.unpack_from("<I", result, 24)[0]
    textures = []
    for _ in range(texture_count):
        if offset + 32 > len(result):
            raise ValueError("Truncated SPL texture header")
        palette_offset, palette_size = struct.unpack_from("<II", result, offset + 12)
        size = struct.unpack_from("<I", result, offset + 28)[0]
        if size < 32 or offset + size > len(result) or palette_offset + palette_size > size:
            raise ValueError("Invalid SPL texture bounds")
        textures.append((offset + palette_offset, palette_size))
        offset += size
    for edit in edits:
        texture, color = edit["texture"], edit["color"]
        if not 0 <= texture < len(textures):
            raise ValueError("Invalid texture index")
        start, size = textures[texture]
        if not 0 <= color < size // 2 or not 0 <= edit["value"] <= 0x7fff:
            raise ValueError("Invalid palette entry")
        pos = start + color * 2
        if struct.unpack_from("<H", result, pos)[0] != edit["expected"]:
            raise ValueError("Source palette entry differs from expected value")
        struct.pack_into("<H", result, pos, edit["value"])
    return bytes(result)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("edits", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    args.output.write_bytes(edit_palettes(args.source.read_bytes(), json.loads(args.edits.read_text())))


if __name__ == "__main__":
    main()
