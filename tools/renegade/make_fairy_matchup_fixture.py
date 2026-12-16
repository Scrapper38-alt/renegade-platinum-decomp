#!/usr/bin/env python3
"""Prepare a Dazzling Gleam test against the Turnback Cave Giratina."""
import argparse
import json
from pathlib import Path

from make_giratina_test_fixture import giratina_fixture, giratina_inputs

# The native LUSTER_PURGE slot is Dazzling Gleam in Renegade.
DAZZLING_GLEAM = 295


def fairy_inputs():
    events = [event for event in giratina_inputs() if event["start"] < 14500]
    events += [{"start": f, "end": f + 6, "buttons": ["B"]}
               for f in range(14500, 22000, 100)]
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("save", type=Path)
    parser.add_argument("inputs", type=Path)
    args = parser.parse_args()
    with args.save.open("xb") as output:
        output.write(giratina_fixture(args.source.read_bytes(), DAZZLING_GLEAM))
    with args.inputs.open("x") as output:
        json.dump(fairy_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
