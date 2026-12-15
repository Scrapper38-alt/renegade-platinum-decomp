#!/usr/bin/env python3
"""Measure exact matches among NARC members changed by the target patch."""

from __future__ import annotations

import argparse
import json
from pathlib import Path

from narc_diff import parse_narc


def member_hashes(path: Path) -> tuple[dict[int, str], list[dict]]:
    members, invalid, _ = parse_narc(path.read_bytes(), use_file_bounds=True)
    return {entry["index"]: entry["sha256"] for entry in members}, invalid


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("clean", type=Path, help="extracted clean Platinum NitroFS root")
    parser.add_argument("target", type=Path, help="extracted Renegade target NitroFS root")
    parser.add_argument("rebuilt", type=Path, help="extracted reconstructed NitroFS root")
    parser.add_argument("paths", type=Path, help="clean-to-target ROM diff JSON with changed_paths")
    parser.add_argument("--output", type=Path, help="write a JSON report to this path")
    args = parser.parse_args()

    path_diff = json.loads(args.paths.read_text(encoding="utf-8"))
    archives = []
    changed_indices_total = 0
    target_valid_changed = 0
    comparable = 0
    matched = 0
    unavailable_target = 0
    unavailable_rebuilt = 0

    for row in path_diff["changed_paths"]:
        rel = row["path"]
        clean_path, target_path, rebuilt_path = (root / rel for root in (args.clean, args.target, args.rebuilt))
        if not (clean_path.is_file() and target_path.is_file() and rebuilt_path.is_file()):
            continue
        if not all(path.read_bytes().startswith(b"NARC") for path in (clean_path, target_path, rebuilt_path)):
            continue

        clean_hashes, clean_invalid = member_hashes(clean_path)
        target_hashes, target_invalid = member_hashes(target_path)
        rebuilt_hashes, rebuilt_invalid = member_hashes(rebuilt_path)
        changed = sorted(
            index
            for index in set(clean_hashes) | set(target_hashes)
            if clean_hashes.get(index) != target_hashes.get(index)
        )
        changed_indices_total += len(changed)
        target_changed_valid = [index for index in changed if index in target_hashes]
        target_valid_changed += len(target_changed_valid)
        comparable_indices = [index for index in target_changed_valid if index in rebuilt_hashes]
        comparable += len(comparable_indices)
        matched_indices = [index for index in comparable_indices if target_hashes[index] == rebuilt_hashes[index]]
        matched += len(matched_indices)
        unavailable_target_indices = [index for index in changed if index not in target_hashes]
        unavailable_rebuilt_indices = [index for index in target_changed_valid if index not in rebuilt_hashes]
        unavailable_target += len(unavailable_target_indices)
        unavailable_rebuilt += len(unavailable_rebuilt_indices)
        mismatches = [index for index in comparable_indices if target_hashes[index] != rebuilt_hashes[index]]

        archives.append(
            {
                "path": rel,
                "target_changed_members": len(changed),
                "target_valid_changed_members": len(target_changed_valid),
                "comparable_members": len(comparable_indices),
                "matched_members": len(matched_indices),
                "mismatched_indices": mismatches,
                "unavailable_target_indices": unavailable_target_indices,
                "unavailable_rebuilt_indices": unavailable_rebuilt_indices,
                "clean_invalid_entries": clean_invalid,
                "target_invalid_entries": target_invalid,
                "rebuilt_invalid_entries": rebuilt_invalid,
            }
        )

    report = {
        "clean_root": str(args.clean),
        "target_root": str(args.target),
        "rebuilt_root": str(args.rebuilt),
        "path_diff": str(args.paths),
        "summary": {
            "target_changed_members": changed_indices_total,
            "target_valid_changed_members": target_valid_changed,
            "comparable_members": comparable,
            "matched_members": matched,
            "mismatched_members": comparable - matched,
            "excluded_unavailable_target_members": unavailable_target,
            "excluded_unavailable_rebuilt_members": unavailable_rebuilt,
            "percent": round(100 * matched / comparable, 2) if comparable else 0,
        },
        "archives": archives,
    }
    encoded = json.dumps(report, indent=2, ensure_ascii=False) + "\n"
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(encoded, encoding="utf-8")
    else:
        print(encoded, end="")


if __name__ == "__main__":
    main()
