#!/usr/bin/env python3
"""Generate inputs for the entrance grunt and Galactic building in Eterna City."""
import argparse
import json
from pathlib import Path


def galactic_inputs():
    events = [{"start": f, "end": f + 6, "buttons": ["A"]} for f in (4800, 4920, 5040, 5160)]
    events += [{"start": f, "end": f + 5, "buttons": ["B"]} for f in range(5280, 6400, 20)]
    events += [{"start": a, "end": b, "buttons": [key]} for a, b, key in
               ((6500, 6548, "UP"), (6650, 6666, "RIGHT"), (6800, 6864, "UP"))]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(7000, 18000, 100)]
    events += [{"start": 18500, "end": 18548, "buttons": ["UP"]}]
    events += [{"start": f, "end": f + 5, "buttons": ["B"]} for f in range(19000, 22000, 20)]
    events += [{"start": 22000, "end": 22006, "buttons": ["X"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["DOWN"]} for f in (22100, 22200, 22300, 22400)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(22600, 24500, 100)]
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "save", "inputs"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    with args.save.open("xb") as output:
        output.write(args.source.read_bytes())
    with args.inputs.open("x") as output:
        json.dump(galactic_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
