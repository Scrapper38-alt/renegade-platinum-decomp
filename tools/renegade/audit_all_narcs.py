#!/usr/bin/env python3
"""Compare all valid target NARC members with a rebuilt NitroFS tree."""

import argparse
import json
from pathlib import Path

from audit_narc_coverage import member_hashes


def is_narc(path):
    if not path.is_file():
        return False
    with path.open("rb") as stream:
        return stream.read(4) == b"NARC"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path)
    parser.add_argument("rebuilt", type=Path)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    archives = []
    missing_archives = []
    total = matched = missing = invalid = 0
    for path in sorted(args.target.rglob("*")):
        if not is_narc(path):
            continue
        rel = path.relative_to(args.target)
        other = args.rebuilt / rel
        if not is_narc(other):
            missing_archives.append(str(rel))
            continue
        target_hashes, target_invalid = member_hashes(path)
        rebuilt_hashes, rebuilt_invalid = member_hashes(other)
        absent = sorted(set(target_hashes) - set(rebuilt_hashes))
        different = sorted(i for i in target_hashes.keys() & rebuilt_hashes.keys()
                           if target_hashes[i] != rebuilt_hashes[i])
        extra = sorted(set(rebuilt_hashes) - set(target_hashes))
        count = len(target_hashes)
        matches = count - len(absent) - len(different)
        total += count
        matched += matches
        missing += len(absent)
        invalid += len(target_invalid)
        archives.append({
            "path": str(rel), "target_valid_members": count, "matched_members": matches,
            "missing_indices": absent, "different_indices": different,
            "extra_rebuilt_indices": extra, "target_invalid_entries": target_invalid,
            "rebuilt_invalid_entries": rebuilt_invalid,
        })
    report = {
        "target": str(args.target), "rebuilt": str(args.rebuilt),
        "summary": {
            "common_archives": len(archives), "missing_archives": missing_archives,
            "target_valid_members_in_common_archives": total, "matched_members": matched,
            "missing_members": missing, "different_members": total - matched - missing,
            "invalid_target_entries_in_common_archives": invalid,
            "percent": round(100 * matched / total, 2) if total else 0,
        },
        "archives": archives,
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n")
    print(json.dumps(report["summary"], ensure_ascii=False))


if __name__ == "__main__":
    main()
