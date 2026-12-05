#!/usr/bin/env python3
"""Verify every rebuilt species/form hatch-cycle value against the target ROM."""

from __future__ import annotations

import argparse
import struct
from pathlib import Path


def archive_members(path: Path) -> list[bytes]:
    blob = path.read_bytes()
    if blob[:4] != b"NARC":
        raise ValueError(f"not a NARC archive: {path}")
    declared, header, section_count = struct.unpack_from("<IHH", blob, 8)
    if declared != len(blob):
        raise ValueError(f"declared archive size does not match file size: {path}")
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
    result = []
    for i in range(count):
        start, end = struct.unpack_from("<II", fat, 4 + 8 * i)
        if start > end or end > len(fimg):
            raise ValueError(f"invalid NARC member {i} in {path}")
        result.append(fimg[start:end])
    return result


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("target_fs", type=Path, help="extracted official target NitroFS root")
    ap.add_argument("rebuilt_fs", type=Path, help="extracted rebuilt ROM NitroFS root")
    ap.add_argument("--member-offset", type=int, default=17, help="byte offset of hatchCycles in SpeciesData")
    args = ap.parse_args()
    name = Path("poketool/personal/pl_personal.narc")
    target = archive_members(args.target_fs / name)
    built = archive_members(args.rebuilt_fs / name)
    if len(target) != len(built):
        raise SystemExit(f"member count mismatch: target={len(target)}, rebuilt={len(built)}")
    if any(len(row) <= args.member_offset for row in target):
        raise SystemExit("target species record shorter than the hatch-cycle offset")
    if any(len(row) <= args.member_offset for row in built):
        raise SystemExit("species record shorter than the hatch-cycle offset")
    nonzero = [i for i, row in enumerate(built) if row[args.member_offset] != 0]
    target_nonzero = [i for i, row in enumerate(target) if row[args.member_offset] != 0]
    mismatched = [i for i, (a, b) in enumerate(zip(target, built)) if a[args.member_offset] != b[args.member_offset]]
    if nonzero or target_nonzero or mismatched:
        raise SystemExit(f"verification failed: rebuilt_nonzero={nonzero[:12]}, target_nonzero={target_nonzero[:12]}, mismatched={mismatched[:12]}")
    print(f"Verified {len(built)} species/form records: target and rebuilt hatchCycles are all zero at byte {args.member_offset}.")


if __name__ == "__main__":
    main()
