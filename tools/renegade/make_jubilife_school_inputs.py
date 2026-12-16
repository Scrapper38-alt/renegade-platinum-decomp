#!/usr/bin/env python3
"""Generate inputs for the prepared Jubilife to Trainers' School comparison."""

import argparse
import json
from pathlib import Path

from make_route202_tutorial_inputs import load_inputs


def school_path():
    """Adjacent tiles from the prepared Jubilife save at (175, 775)."""
    return [[175, 775], [174, 775], [173, 775], [172, 775],
            [172, 776], [171, 776], [171, 777], [170, 777],
            [169, 777], [168, 777], [168, 776]]


def school_load_inputs():
    events = load_inputs()
    events.extend({"start": frame, "end": frame + 6, "buttons": ["B"]}
                  for frame in range(6600, 7300, 100))
    return events


def rival_inputs():
    events = [{"start": 30, "end": 120, "buttons": ["UP", "B"]},
              {"start": 180, "end": 186, "buttons": ["LEFT"]}]
    events.extend({"start": frame, "end": frame + 6, "buttons": ["A"]}
                  for frame in range(220, 6500, 100))
    return events


def school_save_inputs():
    events = [{"start": 100, "end": 106, "buttons": ["X"]}]
    events.extend({"start": frame, "end": frame + 6, "buttons": ["DOWN"]}
                  for frame in (250, 350, 450, 550))
    events.extend({"start": frame, "end": frame + 6, "buttons": ["A"]}
                  for frame in (750, 950, 1150, 1350, 1550, 1750, 1950, 2150))
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=("path", "load", "rival", "save"))
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    generators = {"path": school_path, "load": school_load_inputs,
                  "rival": rival_inputs, "save": school_save_inputs}
    with args.output.open("x") as output:
        json.dump(generators[args.stage](), output)
        output.write("\n")


if __name__ == "__main__":
    main()
