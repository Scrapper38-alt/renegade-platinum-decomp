#!/usr/bin/env python3
"""Generate the inputs used for the Jubilife to Route 203 rival comparison."""

import argparse
import json
from pathlib import Path

from make_jubilife_school_inputs import school_load_inputs, school_save_inputs


def inputs(stage):
    if stage == "city-path":
        return [[172, z] for z in range(776, 759, -1)] + [
            [x, 760] for x in range(173, 193)]
    if stage == "load":
        return school_load_inputs()
    if stage == "rival-path":
        return [[x, 760] for x in range(192, 197)]
    if stage == "battle":
        return [{"start": f, "end": f + 6, "buttons": ["A"]}
                for f in range(50, 18000, 100)]
    if stage == "save":
        return school_save_inputs()
    raise ValueError(stage)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=("city-path", "load", "rival-path", "battle", "save"))
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    with args.output.open("x") as output:
        json.dump(inputs(args.stage), output)
        output.write("\n")


if __name__ == "__main__":
    main()
