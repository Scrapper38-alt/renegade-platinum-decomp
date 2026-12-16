#!/usr/bin/env python3
"""Generate tested return-route and Jubilife Galactic encounter inputs."""

import argparse
import json
from pathlib import Path

from make_oreburgh_mine_inputs import path_from_runs, presses
from make_oreburgh_return_inputs import inputs as oreburgh_inputs
from make_route203_gate_inputs import gate_path


def inputs(stage):
    if stage == "city-west":
        return path_from_runs((261, 751), (("L", 2), ("U", 2)))
    if stage == "west-exit":
        return [{"start": 10, "end": 45, "buttons": ["LEFT", "B"]}]
    if stage == "gate-west":
        return [[x, 22] for x in range(27, 4, -1)]
    if stage == "route-west":
        return list(reversed(gate_path()))
    if stage == "city-approach":
        return path_from_runs((196, 760), (("L", 21), ("U", 4), ("L", 1), ("U", 12)))
    if stage == "scene":
        return [{"start": 10, "end": 25, "buttons": ["UP"]}] + presses(
            (frame, "A") for frame in range(40, 18000, 100))
    if stage == "continue":
        return presses((frame, "A") for frame in range(30, 10000, 100))
    if stage == "save":
        return oreburgh_inputs("save")
    if stage == "load":
        return oreburgh_inputs("load")
    raise ValueError(stage)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=("city-west", "west-exit", "gate-west", "route-west",
                                         "city-approach", "scene", "continue", "save", "load"))
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    with args.output.open("x") as output:
        json.dump(inputs(args.stage), output)
        output.write("\n")


if __name__ == "__main__":
    main()
