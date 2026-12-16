#!/usr/bin/env python3
"""Check changed tracked binary files against the editable asset formats."""

import argparse
from pathlib import Path
import subprocess


def audit(root, base):
    rows = subprocess.check_output(
        ["git", "diff", "--no-renames", "--numstat", "-z", base, "--"], cwd=root
    ).split(b"\0")
    counts = {"png": 0, "sprite_key": 0, "removed": 0}
    unexpected = []
    for row in rows:
        if not row:
            continue
        added, removed, raw_path = row.split(b"\t", 2)
        if added != b"-" or removed != b"-":
            continue
        path = root / raw_path.decode()
        if not path.exists():
            counts["removed"] += 1
        elif path.suffix == ".png" and path.read_bytes()[:8] == b"\x89PNG\r\n\x1a\n":
            counts["png"] += 1
        elif (path.name.endswith(".png.key") and path.stat().st_size == 4
              and path.with_suffix("").is_file()):
            counts["sprite_key"] += 1
        else:
            unexpected.append(str(path.relative_to(root)))
    return counts, unexpected


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--base", default="79f40c44924565dc1e88a498db9728f633dabe01")
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[2]
    counts, unexpected = audit(root, args.base)
    print(f"PNG: {counts['png']}, sprite keys: {counts['sprite_key']}, removed: {counts['removed']}")
    for path in unexpected:
        print(f"Unexpected binary: {path}")
    if unexpected:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
