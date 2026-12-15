#!/usr/bin/env python3
"""Verify built species, move, and per-move script data against a target ROM."""

from __future__ import annotations

import argparse
import json
from pathlib import Path

from audit_narc_packing import layout
from import_battle_species_data import decode_move_text
from sync_personal_data import narc_members


def compare_narc(target_path: Path, built_path: Path, label: str) -> dict:
    target = narc_members(target_path)
    built = narc_members(built_path)
    if len(target) != len(built):
        return {"category": label, "target_records": len(target), "built_records": len(built), "exact": False}
    diffs = []
    for i, (a, b) in enumerate(zip(target, built)):
        if a != b:
            offset = next((j for j, (x, y) in enumerate(zip(a, b)) if x != y), min(len(a), len(b)))
            diffs.append({"record": i, "target_size": len(a), "built_size": len(b), "first_byte_difference": offset})
    return {"category": label, "target_records": len(target), "built_records": len(built), "different_records": len(diffs), "first_differences": diffs[:10], "exact": not diffs}


def compare_messages(target_fs: Path, build_dir: Path, bank_index: int, key: int, stem: str, built_rel: str) -> dict:
    target = decode_move_text(target_fs, bank_index, key, f"verify_{stem}")
    built_doc = json.loads((build_dir / built_rel).read_text(encoding="utf-8"))
    built = [row["en_US"] for row in built_doc["messages"]]
    diffs = [i for i in range(min(len(target), len(built))) if target[i] != built[i]]
    return {"category": stem, "target_records": len(target), "built_records": len(built), "different_records": len(diffs), "first_different_ids": diffs[:20], "exact": len(target) == len(built) and not diffs}


def compare_animation_archives(target: bytes, built: bytes) -> dict:
    """Compare FAT-addressed payloads, including bytes after the declared GMIF end.

    The reference archive can declare a shorter GMIF section than its physical
    file. The game reads members via FAT offsets. Keep container equality
    separate from member equality and reject out-of-file member ranges.
    """
    _, target_ranges = layout(target, use_file_bounds=True)
    _, built_ranges = layout(built, use_file_bounds=True)
    differences = []
    for index in range(max(len(target_ranges), len(built_ranges))):
        left = target_ranges[index] if index < len(target_ranges) else None
        right = built_ranges[index] if index < len(built_ranges) else None
        if left is None or right is None:
            differences.append(index)
        elif target[left[0]:left[1]] != built[right[0]:right[1]]:
            differences.append(index)
    return {"category": "move animations", "target_records": len(target_ranges),
            "built_records": len(built_ranges), "different_records": len(differences),
            "different_indices": differences, "container_equal": target == built,
            "exact": len(target_ranges) == len(built_ranges) and not differences}


def compare_move_animations(target_fs: Path, build_dir: Path) -> dict:
    target = (target_fs / "wazaeffect/we.arc").read_bytes()
    built = (build_dir / "res/moves/anim_scripts.narc").read_bytes()
    return compare_animation_archives(target, built)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target_fs", type=Path, help="extracted official Renegade NitroFS root")
    parser.add_argument("build_dir", type=Path, help="configured build directory, e.g. build")
    args = parser.parse_args()
    pairs = (
        ("poketool/personal/wotbl.narc", "res/pokemon/wotbl.narc", "species learnsets"),
        ("poketool/personal/evo.narc", "res/pokemon/evo.narc", "species evolutions"),
        ("poketool/waza/pl_waza_tbl.narc", "res/moves/move_data.narc", "move data"),
        ("battle/skill/waza_seq.narc", "res/battle/scripts/waza_seq.narc", "move effect scripts"),
    )
    reports = [compare_narc(args.target_fs / target_rel, args.build_dir / built_rel, label) for target_rel, built_rel, label in pairs]
    reports.append(compare_messages(args.target_fs, args.build_dir, 647, 63689, "move names", "res/moves/move_names.json"))
    reports.append(compare_messages(args.target_fs, args.build_dir, 646, 27800, "move descriptions", "res/moves/move_descriptions.json"))
    reports.append(compare_move_animations(args.target_fs, args.build_dir))
    print(json.dumps(reports, indent=2))
    if not all(row["exact"] for row in reports):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
