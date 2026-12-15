#!/usr/bin/env python3
"""Summarize local audit reports produced for the same ROM build."""

import argparse
import hashlib
import json
from pathlib import Path


def summarize(rom, narcs, changed, scripts, engine, whole):
    digest = hashlib.sha1()
    with rom.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    reports = [json.loads(path.read_text()) for path in (narcs, changed, scripts, engine, whole)]
    all_data, changed_data, script_data, engine_data, whole_data = reports
    all_summary, changed_summary, script_summary = (
        report["summary"] for report in (all_data, changed_data, script_data))
    checks = [
        ("valid_narc_members", all_summary["matched_members"],
         all_summary["target_valid_members_in_common_archives"]),
        ("changed_narc_members", changed_summary["matched_members"], changed_summary["comparable_members"]),
        ("changed_script_members", script_summary["matched_members"], script_summary["comparable_members"]),
        ("selected_engine_checks", engine_data["passed"], engine_data["total"]),
    ]
    coverage = {}
    for name, matched, total in checks:
        if not 0 <= matched <= total or total == 0:
            raise ValueError(f"Invalid coverage for {name}")
        coverage[name] = {"matched": matched, "compared": total,
                          "percent": round(100 * matched / total, 2)}
    return {
        "build_sha1": digest.hexdigest(),
        "coverage": coverage,
        "excluded_invalid_target_narc_entries": all_summary["invalid_target_entries_in_common_archives"],
        "missing_target_archives": len(all_summary["missing_archives"]),
        "whole_rom": {key: whole_data["summary"][key] for key in
                      ("changed_named_paths", "changed_fat_entries", "arm9_equal", "arm7_equal", "overlays_equal")},
        "overall_implementation_percent": None,
        "limitations": [
            "Coverage is scoped to the listed comparisons.",
            "Whole-ROM equivalence and complete engine behavior remain unverified.",
            "A natural full playthrough and physical DS hardware have not been tested.",
        ],
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("rom", "narcs", "changed", "scripts", "engine", "whole"):
        parser.add_argument("--" + name, required=True, type=Path)
    args = parser.parse_args()
    print(json.dumps(summarize(args.rom, args.narcs, args.changed, args.scripts,
                               args.engine, args.whole), indent=2))


if __name__ == "__main__":
    main()
