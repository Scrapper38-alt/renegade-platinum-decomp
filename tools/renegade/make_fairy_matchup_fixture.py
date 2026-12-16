#!/usr/bin/env python3
"""Prepare Dazzling Gleam tests against Giratina, Ho-Oh or Dialga."""
import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import FIELD_OFFSET, FLAGS_OFFSET, VARIABLE_COUNT, active_block_info
from make_giratina_test_fixture import giratina_fixture, giratina_inputs
from make_gym_test_fixture import gym_fixture
from make_hooh_test_fixture import hooh_fixture

DAZZLING_GLEAM = 295
SPEAR_PILLAR_DIALGA = 584
CAUGHT_DIALGA = 208


def dialga_fixture(source):
    data = bytearray(gym_fixture(source, "gardenia", test_pp=99, test_move=DAZZLING_GLEAM))
    block = active_block_info(data, 0)
    start = block["start"]
    struct.pack_into("<5i", data, start + FIELD_OFFSET + 0x3c, SPEAR_PILLAR_DIALGA, -1, 29, 18, 0)
    data[start + FLAGS_OFFSET + VARIABLE_COUNT * 2 + CAUGHT_DIALGA // 8] &= ~(1 << (CAUGHT_DIALGA % 8))
    # Clear VAR_SPEAR_PILLAR_DIALGA_STATE.
    struct.pack_into("<H", data, start + FLAGS_OFFSET + (16580 - 16384) * 2, 0)
    checksum = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, checksum)
    return bytes(data)


def matchup_inputs(matchup):
    if matchup == "giratina":
        events = [event for event in giratina_inputs() if event["start"] < 14500]
        events += [{"start": f, "end": f + 6, "buttons": ["B"]}
                   for f in range(14500, 22000, 100)]
    else:
        # The touch inputs dismiss the journal before the field interaction.
        events = [event for event in giratina_inputs() if event["start"] < 14500]
        if matchup == "dialga":
            events += [{"start": 16500, "end": 16520, "buttons": ["UP"]}]
        events += [{"start": f, "end": f + 6, "buttons": ["A"]}
                   for f in range(16800 if matchup == "dialga" else 14500, 22000, 100)]
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("save", type=Path)
    parser.add_argument("inputs", type=Path)
    parser.add_argument("--matchup", choices=("giratina", "hooh", "dialga"), default="giratina")
    args = parser.parse_args()
    source = args.source.read_bytes()
    if args.matchup == "giratina":
        save = giratina_fixture(source, DAZZLING_GLEAM)
    elif args.matchup == "hooh":
        save = hooh_fixture(source, test_move=DAZZLING_GLEAM)
    else:
        save = dialga_fixture(source)
    with args.save.open("xb") as output:
        output.write(save)
    with args.inputs.open("x") as output:
        json.dump(matchup_inputs(args.matchup), output)
        output.write("\n")


if __name__ == "__main__":
    main()
