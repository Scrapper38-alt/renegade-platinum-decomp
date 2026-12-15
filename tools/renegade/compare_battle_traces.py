#!/usr/bin/env python3
"""Compare sampled battle RNG traces from run_libretro.py."""

import argparse
import difflib
import json
from pathlib import Path


def rng_steps(seed, limit=1024):
    """Return successive battle RNG states, including the initial state."""
    states = {seed}
    for _ in range(limit):
        seed = (seed * 0x41c64e6d + 0x6073) & 0xffffffff
        states.add(seed)
    return states


def load_trace(path):
    observations = json.loads(path.read_text())["memory_observations"]
    return [(v["turns"], v["seed"]) for v in observations.values()
            if v.get("turns") is not None and v.get("seed") is not None]


def compare(left, right):
    """Classify differences between samples bounded by shared RNG states."""
    result = {"left_samples": len(left), "right_samples": len(right),
              "equal_samples": 0, "sampling_candidates": [], "unresolved": []}
    matcher = difflib.SequenceMatcher(a=left, b=right, autojunk=False)
    for tag, i, j, k, l in matcher.get_opcodes():
        if tag == "equal":
            result["equal_samples"] += j - i
            continue
        entry = {"left_range": [i, j], "right_range": [k, l]}
        before = left[i - 1] if i and k and left[i - 1] == right[k - 1] else None
        after = left[j] if j < len(left) and l < len(right) and left[j] == right[l] else None
        samples = left[i:j] + right[k:l]
        if before and after and before[0] == after[0] and all(t == before[0] for t, _ in samples):
            reachable = rng_steps(before[1])
            if after[1] in reachable and all(s in reachable for _, s in samples):
                result["sampling_candidates"].append(entry)
                continue
        result["unresolved"].append(entry)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("left", type=Path)
    parser.add_argument("right", type=Path)
    args = parser.parse_args()
    result = compare(load_trace(args.left), load_trace(args.right))
    print(json.dumps(result, indent=2))
    if not result["left_samples"] or not result["right_samples"] or result["unresolved"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
