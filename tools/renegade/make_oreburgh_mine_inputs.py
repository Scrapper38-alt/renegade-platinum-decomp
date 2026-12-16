#!/usr/bin/env python3
"""Generate the tested Oreburgh arrival and mine visit inputs."""

import argparse
import json
from pathlib import Path

from make_jubilife_school_inputs import school_load_inputs, school_save_inputs
from make_route203_gate_inputs import inputs as gate_inputs

DIRECTIONS = {"U": (0, -1), "D": (0, 1), "L": (-1, 0), "R": (1, 0)}


def path_from_runs(start, runs):
    x, z = start
    path = [[x, z]]
    for direction, count in runs:
        dx, dz = DIRECTIONS[direction]
        for _ in range(count):
            x, z = x + dx, z + dz
            path.append([x, z])
    return path


def presses(pairs):
    return [{"start": f, "end": f + 6, "buttons": [button]} for f, button in pairs]


def inputs(stage):
    if stage == "city-path":
        return [[x, 749] for x in range(258, 267)]
    if stage == "city-load":
        return school_load_inputs()
    if stage == "city-scene":
        return presses((f, "A") for f in range(30, 5000, 100))
    if stage == "city-save":
        return presses((f, "B") for f in (20, 120, 220, 320)) + [
            dict(e, start=e["start"] + 500, end=e["end"] + 500)
            for e in school_save_inputs()]
    if stage == "mine-load":
        return gate_inputs("load")
    if stage == "city-mine-path":
        return path_from_runs((279, 759), (("D", 2), ("R", 1), ("D", 1), ("R", 20),
                                           ("D", 15), ("L", 1), ("D", 16), ("R", 1), ("D", 2)))
    if stage == "city-mine-enter":
        return [{"start": 10, "end": 25, "buttons": ["DOWN", "B"]},
                {"start": 60, "end": 95, "buttons": ["UP", "B"]}]
    if stage == "b1-path":
        return [[11, z] for z in range(2, 21)] + [[12, 20]]
    if stage == "b2-enter":
        return [{"start": 10, "end": 45, "buttons": ["DOWN", "B"]}]
    if stage == "repel":
        return presses(((100, "X"), (200, "DOWN"), (300, "DOWN"), (400, "A"),
                        (600, "A"), (800, "A"), (1000, "A"), (1200, "B"), (1400, "B")))
    if stage == "b2-path":
        return path_from_runs((15, 2), (("D", 7), ("R", 1), ("D", 2), ("L", 1),
                                       ("D", 6), ("R", 11), ("D", 2), ("R", 1),
                                       ("D", 2), ("R", 1), ("D", 6), ("L", 1),
                                       ("D", 2), ("L", 9)))
    if stage == "roark-talk":
        return [{"start": 10, "end": 20, "buttons": ["UP"]}] + presses(
            (f, "A") for f in range(40, 6000, 100))
    if stage == "roark-save":
        return presses(((20, "B"), (200, "X"), (350, "UP"), (450, "UP"),
                        (600, "DOWN"), (700, "DOWN"), (800, "DOWN"), (900, "DOWN"))) + presses(
            (f, "A") for f in range(1100, 3100, 200))
    raise ValueError(stage)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=("city-path", "city-load", "city-scene", "city-save",
        "mine-load", "city-mine-path", "city-mine-enter", "b1-path", "b2-enter",
        "repel", "b2-path", "roark-talk", "roark-save"))
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    with args.output.open("x") as output:
        json.dump(inputs(args.stage), output)
        output.write("\n")


if __name__ == "__main__":
    main()
