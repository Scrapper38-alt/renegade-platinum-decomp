#!/usr/bin/env python3
"""Verify native hatch-cycle edits against a clean and rebuilt ROM NitroFS."""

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
    ap.add_argument("clean_fs", type=Path, help="extracted clean ROM NitroFS root")
    ap.add_argument("rebuilt_fs", type=Path, help="extracted rebuilt ROM NitroFS root")
    ap.add_argument("--member-offset", type=int, default=17, help="byte offset of hatchCycles in SpeciesData")
    args = ap.parse_args()
    name = Path("poketool/personal/pl_personal.narc")
    clean = archive_members(args.clean_fs / name)
    built = archive_members(args.rebuilt_fs / name)
    if len(clean) != len(built):
        raise SystemExit(f"member count mismatch: clean={len(clean)}, rebuilt={len(built)}")
    if any(len(row) <= args.member_offset for row in built):
        raise SystemExit("species record shorter than the hatch-cycle offset")
    nonzero = [i for i, row in enumerate(built) if row[args.member_offset] != 0]
    changed = []
    unexpected = []
    for i, (a, b) in enumerate(zip(clean, built)):
        if a == b:
            continue
        changed.append(i)
        if len(a) != len(b):
            unexpected.append((i, "record length changed"))
            continue
        offsets = [j for j, (x, y) in enumerate(zip(a, b)) if x != y]
        if offsets != [args.member_offset] or b[args.member_offset] != 0:
            unexpected.append((i, offsets))
    if nonzero or unexpected:
        raise SystemExit(f"verification failed: nonzero={nonzero[:12]}, unexpected={unexpected[:12]}")
    print(f"Verified {len(built)} species/form records: hatchCycles=0 in every record; {len(changed)} changed only at byte {args.member_offset}; all other bytes match clean ROM.")


if __name__ == "__main__":
    main()
