#!/usr/bin/env python3
"""Compare personal species records between the target and rebuilt ROM."""

from __future__ import annotations

import argparse
import struct
from collections import Counter
from pathlib import Path


def archive_members(path: Path) -> list[bytes]:
    blob = path.read_bytes()
    if blob[:4] != b"NARC":
        raise ValueError(f"not a NARC archive: {path}")
    declared, header, section_count = struct.unpack_from("<IHH", blob, 8)
    if declared != len(blob):
        raise ValueError(f"NARC declared size does not match file size: {path}")
    cursor = header
    fat = fimg = None
    for _ in range(section_count):
        tag = blob[cursor:cursor + 4]
        size = struct.unpack_from("<I", blob, cursor + 4)[0]
        if size < 8 or cursor + size > len(blob):
            raise ValueError(f"invalid NARC section in {path}")
        if tag in (b"BTAF", b"FATB"):
            fat = blob[cursor + 8:cursor + size]
        elif tag in (b"GMIF", b"FIMG"):
            fimg = blob[cursor + 8:cursor + size]
        cursor += size
    if fat is None or fimg is None:
        raise ValueError(f"missing NARC allocation/image table: {path}")
    count = struct.unpack_from("<H", fat, 0)[0]
    out = []
    for i in range(count):
        start, end = struct.unpack_from("<II", fat, 4 + 8 * i)
        if start > end or end > len(fimg):
            raise ValueError(f"invalid NARC member {i} in {path}")
        out.append(fimg[start:end])
    return out


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("target_fs", type=Path, help="extracted official Renegade NitroFS root")
    ap.add_argument("rebuilt_fs", type=Path, help="extracted rebuilt NitroFS root")
    ap.add_argument("--allowed-offset", type=int, action="append", default=[],
                    help="byte offsets allowed to differ (repeatable)")
    ap.add_argument("--allow-type-differences", action="store_true",
                    help="allow the two species type bytes to differ")
    args = ap.parse_args()
    name = Path("poketool/personal/pl_personal.narc")
    target = archive_members(args.target_fs / name)
    built = archive_members(args.rebuilt_fs / name)
    if len(target) != len(built):
        raise SystemExit(f"species record count mismatch: target={len(target)}, rebuilt={len(built)}")
    allowed = set(args.allowed_offset)
    if args.allow_type_differences:
        allowed.update((6, 7))
    offsets = Counter()
    mismatches = []
    for i, (a, b) in enumerate(zip(target, built)):
        if len(a) != len(b):
            mismatches.append((i, "size", len(a), len(b)))
            continue
        for offset, (x, y) in enumerate(zip(a, b)):
            if x != y:
                offsets[offset] += 1
                if offset not in allowed:
                    mismatches.append((i, offset, x, y))
    print(f"Records compared: {len(target)}")
    print(f"Different byte positions: {dict(sorted(offsets.items()))}")
    if mismatches:
        raise SystemExit(f"Found {len(mismatches)} differences outside allowed offsets: {mismatches[:12]}")
    print(f"All records match at every byte outside allowed offsets {sorted(allowed)}.")


if __name__ == "__main__":
    main()
