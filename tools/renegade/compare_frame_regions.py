#!/usr/bin/env python3
"""Compare RGB regions across deterministic Libretro PPM snapshots."""

import argparse
import hashlib
import json
from pathlib import Path


def region(path, box):
    magic, dimensions, maximum, pixels = path.read_bytes().split(b"\n", 3)
    width, height = map(int, dimensions.split())
    if magic != b"P6" or maximum != b"255" or len(pixels) != width * height * 3:
        raise ValueError(f"Unsupported PPM: {path}")
    x, y, w, h = box
    if min(x, y, w, h) < 0 or x + w > width or y + h > height:
        raise ValueError("Region outside image")
    return b"".join(pixels[(row * width + x) * 3:(row * width + x + w) * 3]
                    for row in range(y, y + h))


def snapshots(directory):
    """Use only frames from the recorded run when metadata is available."""
    metadata = directory / "run.json"
    if not metadata.exists():
        return {p.name: p for p in directory.glob("frame-*.ppm")}
    hashes = json.loads(metadata.read_text())["video_sha256"]
    result = {}
    for frame, digest in hashes.items():
        if digest is None:
            continue
        path = directory / f"frame-{int(frame):06}.ppm"
        if hashlib.sha256(path.read_bytes()).hexdigest() != digest:
            raise ValueError(f"Snapshot hash mismatch: {path}")
        result[path.name] = path
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("left", type=Path)
    parser.add_argument("right", type=Path)
    parser.add_argument("--region", type=int, nargs=4, required=True, metavar=("X", "Y", "W", "H"))
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    left = snapshots(args.left)
    right = snapshots(args.right)
    common = sorted(left.keys() & right.keys())
    if not common:
        raise SystemExit("No common snapshots")
    states = [set(), set()]
    frames = []
    for name in common:
        hashes = [hashlib.sha256(region(files[name], args.region)).hexdigest()
                  for files in (left, right)]
        for seen, digest in zip(states, hashes):
            seen.add(digest)
        frames.append({"frame": name, "region_equal": hashes[0] == hashes[1]})
    report = {"region": args.region, "frames": frames,
              "left_only": sorted(left.keys() - right.keys()),
              "right_only": sorted(right.keys() - left.keys()),
              "distinct_left_states": len(states[0]), "distinct_right_states": len(states[1]),
              "same_set_of_observed_states": states[0] == states[1]}
    encoded = json.dumps(report, indent=2) + "\n"
    if args.output:
        args.output.write_text(encoded)
    else:
        print(encoded, end="")


if __name__ == "__main__":
    main()
