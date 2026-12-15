#!/usr/bin/env python3
"""Generate the first-floor Galactic building stair route."""
import argparse
import json
from pathlib import Path


def floor_inputs():
    events = [{"start": f, "end": f + 6, "buttons": ["A"]} for f in (4800, 4920, 5040, 5160)]
    events += [{"start": f, "end": f + 5, "buttons": ["B"]} for f in range(5280, 6400, 20)]
    events += [{"start": 6500, "end": 6548, "buttons": ["LEFT"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(6800, 15000, 100)]
    events += [{"start": f, "end": f + 5, "buttons": ["B"]} for f in range(15000, 18000, 20)]
    events += [{"start": 18000, "end": 18006, "buttons": ["X"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["DOWN"]} for f in (18100, 18200, 18300, 18400)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(18600, 20500, 100)]
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "save", "inputs"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    with args.save.open("xb") as output:
        output.write(args.source.read_bytes())
    with args.inputs.open("x") as output:
        json.dump(floor_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
