#!/usr/bin/env python3
"""Compare the first observed battle DTO seeds in two libretro traces."""

import argparse
import json
from pathlib import Path


def first_seed(trace):
    observations = trace["memory_observations"]
    for frame, row in sorted(observations.items(), key=lambda item: int(item[0])):
        if row.get("overlay") == 16 and row.get("initial_seed") is not None:
            seed, vblank = row["initial_seed"], row.get("vblank")
            return {"frame": int(frame), "seed": seed, "vblank": vblank,
                    "seed_minus_sampled_vblank": ((seed - vblank) & 0xffffffff)
                    if vblank is not None else None}
    raise ValueError("No battle DTO seed was observed")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build", type=Path)
    parser.add_argument("reference", type=Path)
    args = parser.parse_args()
    build, reference = (first_seed(json.loads(path.read_text()))
                        for path in (args.build, args.reference))
    print(json.dumps({"build": build, "reference": reference,
                      "same_initial_seed": build["seed"] == reference["seed"],
                      "note": "The sampled VBlank can be later than DTO creation."}, indent=2))


if __name__ == "__main__":
    main()
