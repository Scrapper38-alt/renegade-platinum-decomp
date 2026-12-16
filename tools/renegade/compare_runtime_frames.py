#!/usr/bin/env python3
"""Compare video hashes from two run_libretro.py runs."""

import argparse
import json
from pathlib import Path


def read_ppm(path):
    """Read the fixed P6 format emitted by run_libretro.py."""
    header = path.read_bytes().split(b"\n", 3)
    if len(header) != 4 or header[0] != b"P6" or header[2] != b"255":
        raise ValueError(f"Unexpected PPM format: {path}")
    width, height = map(int, header[1].split())
    pixels = header[3]
    if width <= 0 or height <= 0 or len(pixels) != width * height * 3:
        raise ValueError(f"Invalid PPM dimensions: {path}")
    return width, height, pixels


def pixel_difference(first, second):
    """Describe pixel differences without treating them as equivalent."""
    width, height, a = read_ppm(first)
    other_width, other_height, b = read_ppm(second)
    if (width, height) != (other_width, other_height):
        raise ValueError("Frame dimensions differ")
    count = over_four = maximum = 0
    bounds = None
    for offset in range(0, len(a), 3):
        if a[offset:offset + 3] == b[offset:offset + 3]:
            continue
        delta = max(abs(a[offset + i] - b[offset + i]) for i in range(3))
        count += 1
        over_four += delta > 4
        maximum = max(maximum, delta)
        x, y = offset // 3 % width, offset // 3 // width
        if bounds is None:
            bounds = [x, y, x, y]
        else:
            bounds = [min(bounds[0], x), min(bounds[1], y),
                      max(bounds[2], x), max(bounds[3], y)]
    return {"different_pixels": count, "total_pixels": width * height,
            "pixels_with_channel_delta_over_4": over_four,
            "maximum_channel_delta": maximum, "bounds": bounds}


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
    parser.add_argument("--images", action="store_true", help="describe differing PPM frames beside run.json")
    args = parser.parse_args()
    result = compare(json.loads(args.first.read_text()), json.loads(args.second.read_text()))
    if args.images:
        result["pixel_differences"] = {
            frame: pixel_difference(args.first.parent / f"frame-{int(frame):06}.ppm",
                                    args.second.parent / f"frame-{int(frame):06}.ppm")
            for frame in result["different"]
        }
    print(json.dumps(result, indent=2))
    if any(result[key] for key in ("different", "missing_from_first", "missing_from_second")):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
