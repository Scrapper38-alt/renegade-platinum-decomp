#!/usr/bin/env python3
"""Prüft die gespeicherten Grundbedingungen der Fangvorführung auf Route 202."""
import argparse
import json
from pathlib import Path
import struct

from compare_save_contents import (
    FIELD_OFFSET, FLAGS_OFFSET, VARIABLE_COUNT, active_block,
)


def check_block(block):
    flags = FLAGS_OFFSET + VARIABLE_COUNT * 2

    def flag(number):
        return bool(block[flags + number // 8] & (1 << (number % 8)))

    route_state = struct.unpack_from("<H", block, FLAGS_OFFSET + (16519 - 16384) * 2)[0]
    map_id = struct.unpack_from("<i", block, FIELD_OFFSET)[0]
    return {
        "route_202": map_id == 343,
        "parcel_received": flag(143),
        "pokedex_received": flag(144),
        "route_state_zero": route_state == 0,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("save", type=Path)
    args = parser.parse_args()
    checks = check_block(active_block(args.save.read_bytes(), 0))
    print(json.dumps(checks, indent=2))
    if not all(checks.values()):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
