#!/usr/bin/env python3
"""Generate the prepared Trainers' School exit and Pokétch campaign inputs."""

import argparse
import json
from pathlib import Path

from make_jubilife_school_inputs import school_save_inputs


def inputs(stage):
    if stage == "exit-path":
        return [[7, z] for z in range(3, 12)]
    if stage == "leave":
        return [{"start": 10, "end": 120, "buttons": ["DOWN", "B"]}]
    if stage == "campaign-path":
        return [[x, 777] for x in range(168, 173)] + [[172, 776]]
    if stage == "scene-save":
        advance = [{"start": f, "end": f + 6, "buttons": ["A"]}
                   for f in range(100, 5000, 100)]
        return advance + [dict(event, start=event["start"] + 5000,
                               end=event["end"] + 5000)
                          for event in school_save_inputs()]
    raise ValueError(stage)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=("exit-path", "leave", "campaign-path", "scene-save"))
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    with args.output.open("x") as output:
        json.dump(inputs(args.stage), output)
        output.write("\n")


if __name__ == "__main__":
    main()
