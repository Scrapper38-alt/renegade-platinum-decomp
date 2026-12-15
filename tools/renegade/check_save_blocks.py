#!/usr/bin/env python3
"""Inspect Platinum save block footers and their CRC-16/CCITT checksums."""

import argparse
import binascii
import json
from pathlib import Path
import struct

SIGNATURE = bytes.fromhex("23060620")
FOOTER_SIZE = 20  # sizeof(SaveBlockFooter), including alignment padding


def inspect_blocks(data):
    blocks = []
    offset = 0
    while True:
        magic = data.find(SIGNATURE, offset)
        if magic < 0:
            break
        offset = magic + len(SIGNATURE)
        footer = magic - 12
        if footer < 0 or footer + FOOTER_SIZE > len(data):
            continue
        counter, block_counter, size = struct.unpack_from("<III", data, footer)
        block_id = data[footer + 16]
        start = footer + FOOTER_SIZE - size
        if size < FOOTER_SIZE or start < 0 or block_id > 1:
            continue
        stored = struct.unpack_from("<H", data, footer + 18)[0]
        calculated = binascii.crc_hqx(data[start:footer], 0xffff)
        blocks.append({"start": start, "footer": footer, "size": size,
                       "block_id": block_id, "save_counter": counter,
                       "block_counter": block_counter, "stored_crc": stored,
                       "calculated_crc": calculated, "crc_valid": stored == calculated})
    return blocks


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("save", type=Path)
    args = parser.parse_args()
    blocks = inspect_blocks(args.save.read_bytes())
    print(json.dumps({"blocks": blocks}, indent=2))
    if {block["block_id"] for block in blocks if block["crc_valid"]} != {0, 1} or any(
        not block["crc_valid"] for block in blocks
    ):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
