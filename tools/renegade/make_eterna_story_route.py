#!/usr/bin/env python3
"""Generate the tested Eterna Galactic building paths and stair inputs."""
import argparse
import json
from pathlib import Path

PATHS = {
    "1f": [[14,6],[15,6],[16,6],[16,7],[16,8],[16,9],[16,10],[16,11],[16,12],[16,13],[17,13],[18,13],[19,13],[20,13],[21,13],[21,12],[21,11],[21,10],[21,9],[21,8],[21,7],[21,6],[20,6]],
    "2f": [[8,3],[8,4],[8,5],[9,5],[9,6],[9,7],[9,8],[9,9],[8,9],[8,10],[8,11],[8,12],[9,12],[10,12],[11,12],[12,12],[13,12],[14,12],[15,12],[15,11],[15,10],[15,9],[15,8],[15,7],[15,6],[15,5],[15,4],[15,3],[14,3]],
    "2f-exit": [[5,5],[4,5],[3,5],[2,5],[2,4],[2,3],[3,3]],
    "3f": [[2,3],[2,4],[2,5],[2,6],[2,7],[2,8],[2,9],[2,10],[2,11],
           [3,11],[4,11],[5,11],[6,11],[7,11],[8,11],[9,11],[10,11],
           [11,11],[12,11],[13,11],[14,11],[14,10],[14,9],[14,8],
           [15,8],[15,7],[15,6],[15,5],[15,4],[15,3],[14,3]],
    "4f": [[3,3],[3,4],[3,5],[3,6],[3,7],[3,8],[4,8],[5,8],[5,9],
           [5,10],[5,11],[6,11],[7,11],[8,11],[8,12],[9,12],[10,12],
           [11,12],[12,12],[13,12],[13,11],[13,10],[13,9],[13,8],
           [14,8],[14,7]],
}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=(*PATHS, "stair-east", "stair-west", "jupiter"))
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    if args.stage in PATHS:
        data = PATHS[args.stage]
    elif args.stage == "jupiter":
        data = [{"start": 10, "end": 30, "buttons": ["UP", "A"]}]
        data.extend({"start": f, "end": f + 5, "buttons": ["A"]}
                    for f in range(60, 14000, 20))
    else:
        first, second = (("LEFT", "RIGHT") if args.stage == "stair-east"
                         else ("RIGHT", "LEFT"))
        data = [{"start": 10, "end": 28, "buttons": [first]},
                {"start": 60, "end": 100, "buttons": [second]}]
    args.output.write_text(json.dumps(data) + "\n")


if __name__ == "__main__":
    main()
