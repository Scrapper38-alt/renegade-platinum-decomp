#!/usr/bin/env python3
"""Compare NitroFS file slots and overlay file IDs against the reference."""

import argparse
import json
from pathlib import Path

from nds_diff import rom_inventory


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path)
    parser.add_argument("rebuilt", type=Path)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    target, rebuilt = rom_inventory(args.target), rom_inventory(args.rebuilt)
    left = {row["id"]: row["path"] for row in target["files"]}
    right = {row["id"]: row["path"] for row in rebuilt["files"]}
    files = [{"id": i, "target": left.get(i), "rebuilt": right.get(i)}
             for i in sorted(left.keys() | right.keys())
             if i not in left or i not in right or left[i] != right[i]]
    overlays = {}
    for cpu in ("arm9", "arm7"):
        a = {row["overlay_id"]: row["file_id"] for row in target["overlays"][cpu]}
        b = {row["overlay_id"]: row["file_id"] for row in rebuilt["overlays"][cpu]}
        mismatches = [{"overlay": i, "target": a.get(i), "rebuilt": b.get(i)}
                      for i in sorted(a.keys() | b.keys()) if a.get(i) != b.get(i)]
        overlays[cpu] = {"target_count": len(a), "matching": len(a) - len(mismatches),
                         "mismatches": mismatches}
    report = {"target_file_slots": len(left), "rebuilt_file_slots": len(right),
              "matching_file_slots": len(left) - len(files), "file_mismatches": files,
              "overlays": overlays,
              "note": "Compares file IDs and paths, including unnamed slots. Payload equality is checked separately."}
    encoded = json.dumps(report, indent=2) + "\n"
    if args.output:
        args.output.write_text(encoded)
    else:
        print(encoded, end="")
    if files or any(row["mismatches"] for row in overlays.values()):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
