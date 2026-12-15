#!/usr/bin/env python3
"""Compare video hashes from two run_libretro.py runs."""

import argparse
import json
from pathlib import Path


def compare(first, second):
    a, b = first["video_sha256"], second["video_sha256"]
    frames = sorted(a.keys() | b.keys(), key=int)
    if not frames:
        raise ValueError("No captured frames to compare")
    return {
        "matched": [frame for frame in frames if frame in a and a.get(frame) == b.get(frame)],
        "different": [frame for frame in frames if frame in a and frame in b and a[frame] != b[frame]],
        "missing_from_first": [frame for frame in frames if frame not in a],
        "missing_from_second": [frame for frame in frames if frame not in b],
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("first", type=Path, help="first run.json")
    parser.add_argument("second", type=Path, help="second run.json")
    args = parser.parse_args()
    result = compare(json.loads(args.first.read_text()), json.loads(args.second.read_text()))
    print(json.dumps(result, indent=2))
    if any(result[key] for key in ("different", "missing_from_first", "missing_from_second")):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
