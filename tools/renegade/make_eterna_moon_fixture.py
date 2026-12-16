#!/usr/bin/env python3
"""Prepare a Moon Stone pickup test from an Eterna City cartridge save."""
import argparse
import json
from pathlib import Path

from compare_save_contents import inspect_contents
from make_jubilife_school_inputs import school_load_inputs, school_save_inputs
from make_player_position_fixture import position_fixture

ETERNA_MAP = 65
MOON_FLAG = 958


def make_fixture(source):
    contents = inspect_contents(source)
    if contents["location"][0] != ETERNA_MAP:
        raise ValueError("Source must be saved in Eterna City")
    flags = bytes.fromhex(contents["flags"])
    if flags[MOON_FLAG // 8] & (1 << (MOON_FLAG % 8)):
        raise ValueError("Moon Stone has already been collected")
    return position_fixture(source, ETERNA_MAP, 347, 518, 0)


def inputs():
    events = school_load_inputs()
    events.extend({"start": f, "end": f + 6, "buttons": ["A"]} for f in range(7500, 9300, 150))
    events.extend(dict(e, start=e["start"] + 9500, end=e["end"] + 9500) for e in school_save_inputs())
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "fixture", "inputs"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    fixture = make_fixture(args.source.read_bytes())
    with args.fixture.open("xb") as output:
        output.write(fixture)
    with args.inputs.open("x") as output:
        json.dump(inputs(), output, indent=2)
        output.write("\n")


if __name__ == "__main__":
    main()
