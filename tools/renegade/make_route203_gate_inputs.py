#!/usr/bin/env python3
"""Generate the tested Route 203 path and inputs from the rival's saved battle."""

import argparse
import json
from pathlib import Path

from make_jubilife_school_inputs import school_load_inputs, school_save_inputs


def gate_path():
    # The crossing avoids a height obstruction at (222, 758).
    runs = (("U", 2), ("R", 11), ("U", 1), ("R", 8), ("U", 4),
            ("R", 10), ("D", 3), ("R", 20), ("U", 7), ("R", 1))
    delta = {"U": (0, -1), "D": (0, 1), "L": (-1, 0), "R": (1, 0)}
    x, z = 196, 760
    path = [[x, z]]
    for direction, count in runs:
        dx, dz = delta[direction]
        for _ in range(count):
            x, z = x + dx, z + dz
            path.append([x, z])
    assert (x, z) == (246, 749)
    return path


def inputs(stage):
    if stage == "path":
        return gate_path()
    if stage == "load":
        events = school_load_inputs()
        events.extend({"start": frame, "end": frame + 6, "buttons": [button]}
                      for frame, button in ((7000, "X"), (7100, "DOWN"), (7200, "DOWN"),
                                            (7300, "A"), (7500, "A"), (7700, "A"),
                                            (7900, "A"), (8100, "B"), (8250, "B")))
        return events
    if stage == "enter":
        return [{"start": 10, "end": 120, "buttons": ["RIGHT", "B"]}]
    if stage == "save":
        return school_save_inputs()
    raise ValueError(stage)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=("path", "load", "enter", "save"))
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    with args.output.open("x") as output:
        json.dump(inputs(args.stage), output)
        output.write("\n")


if __name__ == "__main__":
    main()
