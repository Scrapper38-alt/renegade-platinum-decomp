#!/usr/bin/env python3
"""Check DS boot configuration and header checksums against a reference ROM."""

import argparse
import json
from pathlib import Path
import struct


def crc16(data):
    crc = 0xffff
    for byte in data:
        crc ^= byte
        for _ in range(8):
            crc = (crc >> 1) ^ (0xa001 if crc & 1 else 0)
    return crc


def inspect(data):
    if len(data) < 0x200:
        raise ValueError("Truncated DS header")
    checks = {
        "logo_crc": crc16(data[0xc0:0x15c]) == struct.unpack_from("<H", data, 0x15c)[0],
        "header_crc": crc16(data[:0x15e]) == struct.unpack_from("<H", data, 0x15e)[0],
    }
    for name, offset in (("arm9", 0x20), ("arm7", 0x30)):
        rom, entry, ram, size = struct.unpack_from("<4I", data, offset)
        checks[name + "_rom_bounds"] = size > 0 and rom >= 0x200 and rom + size <= len(data)
        checks[name + "_entry_in_image"] = ram <= (entry & ~1) < ram + size
    for name, offset, alignment in (("fnt", 0x40, 1), ("fat", 0x48, 8),
                                     ("arm9_overlays", 0x50, 32), ("arm7_overlays", 0x58, 32)):
        start, size = struct.unpack_from("<II", data, offset)
        checks[name + "_bounds"] = start + size <= len(data) and size % alignment == 0
    banner = struct.unpack_from("<I", data, 0x68)[0]
    checks["banner_bounds"] = 0 < banner <= len(data) - 0x840
    return checks


def compare(build, reference):
    checks = {"build_" + k: v for k, v in inspect(build).items()}
    checks.update({"reference_" + k: v for k, v in inspect(reference).items()})
    # File offsets, compressed sizes and header CRCs can change with packing.
    for name, start, end in (
            ("identity", 0, 0x20), ("arm9_load", 0x24, 0x2c),
            ("arm7_load", 0x34, 0x3c), ("card_control", 0x60, 0x68),
            ("autoload", 0x6e, 0x80), ("header_size", 0x84, 0x88),
            ("logo", 0xc0, 0x15c), ("extended_header", 0x180, 0x200)):
        checks[name + "_matches"] = build[start:end] == reference[start:end]
    # The secure CRC can differ when the ARM9 code in the secure area changes.
    # Only use the stock-prefix calculation for the verified US Platinum prefix.
    from fix_secure_crc import expected_secure_crc
    try:
        checks["secure_crc_valid"] = all(
            struct.unpack_from("<H", image, 0x6c)[0] == expected_secure_crc(image)
            for image in (build, reference))
    except ValueError:
        checks["secure_crc_valid"] = False
    return checks


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build", type=Path)
    parser.add_argument("reference", type=Path)
    args = parser.parse_args()
    checks = compare(args.build.read_bytes(), args.reference.read_bytes())
    print(json.dumps({"checks": checks, "passed": sum(checks.values()), "total": len(checks)}, indent=2))
    if not all(checks.values()):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
