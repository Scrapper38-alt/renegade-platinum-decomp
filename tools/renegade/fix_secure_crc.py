#!/usr/bin/env python3
"""Update the secure-area CRC for the unchanged US Platinum encryption prefix.

The first 0x800 bytes are encrypted when read from a card. For the verified
stock CPUE prefix, the difference between the decrypted and encrypted CRCs is
constant. The remaining 0x3800 bytes are covered without encryption.
"""
import argparse
import hashlib
from pathlib import Path
import struct

from verify_boot_header import crc16


PREFIX_SHA256 = "b46056d7d7c8d393067eb16b53128955a0a422655b1d184e0e61da183330218f"
# Original US Platinum: header's encrypted CRC and CRC of the decrypted area.
STOCK_ENCRYPTED_CRC = 0xf8b8
STOCK_DECRYPTED_CRC = 0xfa2a


def expected_secure_crc(rom):
    if len(rom) < 0x8000 or rom[0x0c:0x10] != b"CPUE":
        raise ValueError("Expected a US Platinum ROM with a complete secure area")
    if struct.unpack_from("<I", rom, 0x20)[0] != 0x4000:
        raise ValueError("Unexpected ARM9 ROM offset")
    if hashlib.sha256(rom[0x4000:0x4800]).hexdigest() != PREFIX_SHA256:
        raise ValueError("Secure encryption prefix changed; an encrypted CRC is required")
    return crc16(rom[0x4000:0x8000]) ^ STOCK_DECRYPTED_CRC ^ STOCK_ENCRYPTED_CRC


def fix(rom):
    result = bytearray(rom)
    struct.pack_into("<H", result, 0x6c, expected_secure_crc(result))
    struct.pack_into("<H", result, 0x15e, crc16(result[:0x15e]))
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    args.output.write_bytes(fix(args.input.read_bytes()))


if __name__ == "__main__":
    main()
