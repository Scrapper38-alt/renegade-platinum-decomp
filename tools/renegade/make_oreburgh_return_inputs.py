#!/usr/bin/env python3
"""Generate tested inputs for returning from Roark and the Oreburgh rival scene."""

import argparse
import json
from pathlib import Path

from make_jubilife_school_inputs import school_load_inputs, school_save_inputs
from make_oreburgh_mine_inputs import path_from_runs, presses


def inputs(stage):
    if stage == "load":
        return school_load_inputs()
    if stage == "gym-return":
        return [[5, z] for z in range(4, 24)]
    if stage == "gym-exit":
        return [{"start": 10, "end": 45, "buttons": ["DOWN", "B"]}]
    if stage == "rival-path":
        return path_from_runs((282, 757), (("L", 15), ("U", 6), ("L", 5)))
    if stage == "rival-scene":
        return presses((frame, "A") for frame in range(30, 5000, 100))
    if stage == "save":
        return presses([(20, "B")]) + school_save_inputs()
    raise ValueError(stage)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=("load", "gym-return", "gym-exit",
                                         "rival-path", "rival-scene", "save"))
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    with args.output.open("x") as output:
        json.dump(inputs(args.stage), output)
        output.write("\n")


if __name__ == "__main__":
    main()
