#!/usr/bin/env python3
"""Compare NARC archive members by index after ignoring container padding."""

from __future__ import annotations

import argparse
import hashlib
import json
import struct
from pathlib import Path


def parse_narc(blob: bytes, use_file_bounds: bool = False) -> tuple[list[dict], list[dict], list[dict]]:
    """Return member hashes and invalid FAT entries.

    The game seeks from the final GMIF header using the FAT offsets without
    checking the GMIF size. In that mode, use the actual NitroFS file bounds.
    """
    if len(blob) < 16 or blob[:4] != b"NARC":
        raise ValueError("not a standard NARC archive")
    declared = struct.unpack_from("<I", blob, 8)[0]
    cursor = struct.unpack_from("<H", blob, 0x0C)[0]
    fat = fimg = None
    issues = []
    section_count = struct.unpack_from("<H", blob, 0x0E)[0]
    for section_index in range(section_count):
        tag = blob[cursor:cursor + 4]
        size = struct.unpack_from("<I", blob, cursor + 4)[0]
        if tag in (b"GMIF", b"FIMG") and size >= 8 and cursor + size > len(blob) and cursor + 8 <= len(blob):
            # Some target ROM archives declare trailing zero padding that the
            # ROM's NitroFS FAT omits. Keep the available payload and report
            # the malformed section; the member FAT is validated below.
            fimg = blob[cursor + 8:]
            issues.append({
                "section": tag.decode("ascii"),
                "declared_size": size,
                "available_size": len(blob) - cursor,
            })
            cursor = len(blob)
            break
        if size < 8 or cursor + size > len(blob):
            raise ValueError("invalid NARC section size")
        if tag in (b"BTAF", b"FATB"):
            fat = blob[cursor + 8:cursor + size]
        elif tag in (b"GMIF", b"FIMG"):
            fimg = blob[cursor + 8:cursor + size]
            if use_file_bounds and cursor + size < len(blob) and section_index == section_count - 1:
                issues.append({"section": tag.decode("ascii"), "declared_size": size,
                               "available_size": len(blob) - cursor})
                fimg = blob[cursor + 8:]
        cursor += size
    if fat is None or fimg is None or len(fat) < 4:
        raise ValueError("NARC lacks FATB or FIMG")
    count = struct.unpack_from("<H", fat, 0)[0]
    if 4 + 8 * count > len(fat):
        raise ValueError("truncated NARC FATB")
    parsed, invalid = [], []
    for i in range(count):
        start, end = struct.unpack_from("<II", fat, 4 + 8 * i)
        if start > end or end > len(fimg):
            invalid.append({"index": i, "start": start, "end": end, "fimg_size": len(fimg)})
            continue
        data = fimg[start:end]
        parsed.append({"index": i, "size": len(data), "sha256": hashlib.sha256(data).hexdigest()})
    if declared != len(blob):
        issues.append({"declared_size": declared, "actual_size": len(blob)})
    return parsed, invalid, issues


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("left", type=Path, help="extracted clean ROM NitroFS root")
    ap.add_argument("right", type=Path, help="extracted modified ROM NitroFS root")
    ap.add_argument("paths", type=Path, help="JSON ROM diff with changed_paths")
    ap.add_argument("--output", type=Path)
    args = ap.parse_args()
    source = json.loads(args.paths.read_text(encoding="utf-8"))
    reports = []
    for row in source["changed_paths"]:
        path = row["path"]
        lp, rp = args.left / path, args.right / path
        if not lp.exists() or not rp.exists():
            continue
        lb, rb = lp.read_bytes(), rp.read_bytes()
        if not (lb.startswith(b"NARC") and rb.startswith(b"NARC")):
            continue
        try:
            left_files, left_invalid, left_issues = parse_narc(lb)
            right_files, right_invalid, right_issues = parse_narc(rb)
        except ValueError as exc:
            reports.append({"path": path, "parse_error": str(exc)})
            continue
        lhash = {r["index"]: r["sha256"] for r in left_files}
        rhash = {r["index"]: r["sha256"] for r in right_files}
        changed = [i for i in sorted(set(lhash) | set(rhash)) if lhash.get(i) != rhash.get(i)]
        reports.append({
            "path": path,
            "left_archive_size": len(lb), "right_archive_size": len(rb),
            "left_member_count": len(left_files), "right_member_count": len(right_files),
            "changed_member_count": len(changed),
            "changed_member_indices": changed,
            "left_invalid_entries": left_invalid,
            "right_invalid_entries": right_invalid,
            "left_archive_issues": left_issues,
            "right_archive_issues": right_issues,
            "left_members": left_files,
            "right_members": right_files,
        })
    result = {
        "left": str(args.left), "right": str(args.right),
        "summary": {
            "changed_archives_parsed": sum("parse_error" not in r for r in reports),
            "archives_not_parsed": sum("parse_error" in r for r in reports),
            "archives_with_member_changes": sum(bool(r.get("changed_member_count", 0)) for r in reports),
            "changed_members_total": sum(r.get("changed_member_count", 0) for r in reports),
        },
        "archives": reports,
    }
    text = json.dumps(result, indent=2) + "\n"
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(text, encoding="utf-8")
    else:
        print(text, end="")


if __name__ == "__main__":
    main()
