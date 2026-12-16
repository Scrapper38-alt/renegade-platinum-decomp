#!/usr/bin/env python3
"""Generate the inputs for the prepared Oreburgh Gym approach and Roark battle."""

import argparse
import json
from pathlib import Path

from make_jubilife_school_inputs import school_load_inputs
from make_oreburgh_mine_inputs import path_from_runs, presses


def inputs(stage):
    if stage == "return-b2":
        from make_oreburgh_mine_inputs import inputs as mine_inputs
        return list(reversed(mine_inputs("b2-path")))
    if stage == "return-b1":
        from make_oreburgh_mine_inputs import inputs as mine_inputs
        return [[12, 21]] + list(reversed(mine_inputs("b1-path")))
    if stage == "return-exit":
        return [{"start": 10, "end": 45, "buttons": ["UP", "B"]}]
    if stage == "city-gym":
        return path_from_runs((301, 795), (("U", 1), ("L", 1), ("U", 1), ("L", 1),
                                            ("U", 16), ("R", 1), ("U", 15),
                                            ("L", 18), ("U", 5)))
    if stage == "gym-enter":
        return [{"start": 10, "end": 45, "buttons": ["UP", "B"]}]
    if stage == "load":
        return school_load_inputs()
    if stage == "gym-path":
        return [[5, z] for z in range(23, 3, -1)]
    if stage == "battle":
        return [{"start": 10, "end": 20, "buttons": ["UP"]}] + presses(
            [(30, "A")] + [(f, "A") for f in range(150, 16000, 100)])
    if stage == "continue":
        return presses((f, "A") for f in range(30, 12000, 100))
    if stage == "save":
        return presses([(f, "B") for f in range(20, 1900, 100)]
                       + [(2000, "X"), (2100, "DOWN"), (2200, "DOWN"),
                          (2300, "DOWN"), (2400, "DOWN")]
                       + [(f, "A") for f in range(2600, 4200, 200)])
    raise ValueError(stage)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=("return-b2", "return-b1", "return-exit", "city-gym",
        "gym-enter", "load", "gym-path", "battle", "continue", "save"))
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    with args.output.open("x") as output:
        json.dump(inputs(args.stage), output)
        output.write("\n")


if __name__ == "__main__":
    main()
