#!/usr/bin/env python3
"""Pack a NARC and reproduce the reference's shorter GMIF size field."""
from pathlib import Path
import struct
import subprocess
import sys


def shorten_image_size(path, reduction):
    data = bytearray(path.read_bytes())
    if data[:4] != b"NARC":
        raise ValueError("Expected NARC")
    cursor = struct.unpack_from("<H", data, 12)[0]
    sections = struct.unpack_from("<H", data, 14)[0]
    for _ in range(sections):
        tag = data[cursor:cursor + 4]
        size = struct.unpack_from("<I", data, cursor + 4)[0]
        if size < 8 or cursor + size > len(data):
            raise ValueError("Invalid NARC section")
        if tag in (b"GMIF", b"FIMG"):
            if reduction < 0 or reduction > size - 8:
                raise ValueError("Invalid GMIF size reduction")
            struct.pack_into("<I", data, cursor + 4, size - reduction)
            path.write_bytes(data)
            return
        cursor += size
    raise ValueError("Missing GMIF section")


def main():
    reduction, output = int(sys.argv[1]), Path(sys.argv[2])
    subprocess.run(sys.argv[3:], check=True)
    shorten_image_size(output, reduction)


if __name__ == "__main__":
    main()
