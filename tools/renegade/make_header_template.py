#!/usr/bin/env python3
"""Set the Renegade release's extended NTR header bytes in a build template."""

import argparse
from pathlib import Path


# Extended header bytes from the official v1.3.0 Complete patch on US 3541.
# The standard header fields and checksums are still written by nitrorom.
EXTENDED_HEADER = bytes.fromhex(
    "00000000000000000001010101000101"
    "01010100010000000100010001000100"
    "01000000000000000100000001000000"
    "00000000010000000100000000000000"
    "01000000010000000000000001000000"
    "01000000010000000100000000010101"
    "00000001010100000000000000000000"
    "00000000000000000000000000000000"
)


def make_template(data):
    if len(data) < 0x200 or len(EXTENDED_HEADER) != 0x80:
        raise ValueError("Invalid DS header template")
    result = bytearray(data)
    result[0x180:0x200] = EXTENDED_HEADER
    return bytes(result)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    args.output.write_bytes(make_template(args.source.read_bytes()))


if __name__ == "__main__":
    main()
