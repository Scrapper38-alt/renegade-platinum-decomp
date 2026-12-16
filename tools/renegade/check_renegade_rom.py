#!/usr/bin/env python3
"""Check the structure of a Renegade build without a reference ROM."""
import argparse
from pathlib import Path
import struct

from make_header_template import EXTENDED_HEADER
from narc_diff import parse_narc
from nds_diff import rom_inventory
from verify_boot_header import inspect


def check(path):
    data = path.read_bytes()
    checks = inspect(data)
    checks.update({
        "title": data[:12] == b"POKEMON PL\0\0",
        "game_code": data[12:16] == b"CPUE",
        "header_revision": data[0x1e] == 1,
        "secure_crc_field": struct.unpack_from("<H", data, 0x6c)[0] == 0xf8b8,
        "extended_header": data[0x180:0x200] == EXTENDED_HEADER,
    })
    inventory = rom_inventory(path)
    checks["arm9_overlay_count"] = len(inventory["overlays"]["arm9"]) == 122
    checks["overlay_file_ids"] = all(
        row["file_sha256"] is not None
        for rows in inventory["overlays"].values() for row in rows)
    archives = members = 0
    invalid = []
    for row in inventory["files"]:
        blob = data[row["offset"]:row["offset"] + row["size"]]
        if blob[:4] != b"NARC":
            continue
        parsed, bad, _ = parse_narc(blob, use_file_bounds=True)
        archives += 1
        members += len(parsed)
        if bad:
            invalid.append(row["path"])
    checks["archive_count"] = archives == 214
    checks["member_count"] = members == 53301
    checks["archive_member_bounds"] = not invalid
    return checks, archives, members, invalid


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("rom", type=Path)
    args = parser.parse_args()
    checks, archives, members, invalid = check(args.rom)
    print(f"{sum(checks.values())}/{len(checks)} checks, {archives} archives, {members} members")
    for name, passed in checks.items():
        if not passed:
            print(f"FAIL {name}")
    for path in invalid:
        print(f"Invalid archive: {path}")
    return int(not all(checks.values()))


if __name__ == "__main__":
    raise SystemExit(main())
