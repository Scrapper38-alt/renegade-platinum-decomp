#!/usr/bin/env python3
"""Prepare the Veilstone warehouse guard encounter from a city save."""
import argparse
import json
from pathlib import Path

from compare_save_contents import inspect_contents
from make_jubilife_school_inputs import school_load_inputs, school_save_inputs
from make_player_position_fixture import position_fixture

MAP_ID = 132
GUARDS_STATE = 16509 - 0x4000
GUARDS_HIDDEN = 447


def make_fixture(source):
    contents = inspect_contents(source)
    flags = bytes.fromhex(contents["flags"])
    if (contents["location"][0] != MAP_ID or contents["variables"][GUARDS_STATE] != 0
            or flags[GUARDS_HIDDEN // 8] & (1 << (GUARDS_HIDDEN % 8))):
        raise ValueError("Expected Veilstone City with warehouse guards active")
    return position_fixture(source, MAP_ID, 697, 597, 0)


def inputs():
    events = school_load_inputs()
    events.append({"start": 7500, "end": 7520, "buttons": ["UP"]})
    events.extend({"start": f, "end": f + 6, "buttons": ["A"]} for f in range(7800, 9300, 150))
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
