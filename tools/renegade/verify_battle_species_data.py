#!/usr/bin/env python3
"""Verify built species, move, and per-move script data against a target ROM."""

from __future__ import annotations

import argparse
import json
import shutil
import subprocess
from pathlib import Path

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


def compare_move_animations(target_fs: Path, build_dir: Path) -> dict:
    build_dir = build_dir.resolve()
    target_fs = target_fs.resolve()
    work = build_dir / "renegade_move_validation"
    if work.exists():
        shutil.rmtree(work)
    work.mkdir(parents=True)
    target_archive = work / "target_we.arc"
    built_archive = work / "built_we.narc"
    shutil.copy2(target_fs / "wazaeffect/we.arc", target_archive)
    shutil.copy2(build_dir / "res/moves/anim_scripts.narc", built_archive)
    nitroarc = (build_dir / "tools/nitroarc/nitroarc").resolve()
    subprocess.run([str(nitroarc), "-xf", target_archive.name], cwd=work, check=True, stdout=subprocess.DEVNULL)
    subprocess.run([str(nitroarc), "-xf", built_archive.name], cwd=work, check=True, stdout=subprocess.DEVNULL)
    target_dir, built_dir_local = work / "target_we.arc.d", work / "built_we.narc.d"
    target = sorted(target_dir.glob("*.bin"))
    built = sorted(built_dir_local.glob("*.bin"))
    diffs = []
    if len(target) == len(built):
        for i, (a, b) in enumerate(zip(target, built)):
            if a.read_bytes() != b.read_bytes():
                diffs.append(i)
    return {"category": "move animations", "target_records": len(target), "built_records": len(built), "different_records": len(diffs), "different_indices": diffs, "exact": len(target) == len(built) and not diffs}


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
