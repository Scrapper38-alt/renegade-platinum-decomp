#!/usr/bin/env python3
"""Prepare local diagnostic saves for the Pokémon League battles."""

import argparse
import binascii
import json
from pathlib import Path
import struct

from make_gym_test_fixture import gym_fixture
from make_trainer_test_fixture import FIELD_OFFSET, active_block_info

# The first four positions face the respective opponent. Cynthia's scene
# approaches her from four tiles south of her object.
LEAGUE_ROOMS = {
    "aaron": (177, 8, 6),
    "bertha": (179, 8, 6),
    "flint": (181, 8, 6),
    "lucian": (183, 8, 6),
    "cynthia": (185, 8, 15),
}


def league_fixture(source, opponent, test_move=None):
    # Surf and Ice Beam avoid long resisted battles against Flint and Cynthia.
    move = test_move if test_move is not None else {"flint": 57, "cynthia": 58}.get(opponent, 242)
    data = bytearray(gym_fixture(source, "gardenia", test_pp=99, test_move=move))
    block = active_block_info(data, 0)
    start = block["start"]
    map_id, x, z = LEAGUE_ROOMS[opponent]
    struct.pack_into("<5i", data, start + FIELD_OFFSET + 0x3c, map_id, -1, x, z, 0)
    checksum = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, checksum)
    return bytes(data)


def league_inputs(opponent):
    events = [{"start": f, "end": f + 6, "buttons": ["A"]}
              for f in range(4800, 6600, 120)]
    if opponent == "cynthia":
        events.append({"start": 7000, "end": 7100, "buttons": ["UP"]})
    else:
        # The room-entry scene moves the player to the north side of the
        # opponent, so turn south before interacting.
        events += [{"start": 7000, "end": 7030, "buttons": ["DOWN"]},
                   {"start": 7100, "end": 7106, "buttons": ["A"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in range(7300, 36000, 100)]
    events += [{"start": f, "end": f + 6, "buttons": ["B"]}
               for f in range(36000, 44000, 100)]
    events.append({"start": 44100, "end": 44106, "buttons": ["X"]})
    events += [{"start": f, "end": f + 6, "buttons": ["DOWN"]}
               for f in (44200, 44300, 44400, 44500)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in (44700, 44900, 45100, 45300, 45500)]
    return events


def cynthia_fixed_clock_inputs():
    """Input sequence for the fixed-clock Cynthia save comparison."""
    original = league_inputs("cynthia")
    events = [event for event in original if event["start"] < 39500]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in range(39500, 52000, 100)]
    events += [{"start": f, "end": f + 6, "buttons": ["B"]}
               for f in range(52000, 64000, 100)]
    events += [dict(event, start=event["start"] + 20000, end=event["end"] + 20000)
               for event in original if event["start"] >= 44100]
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("opponent", choices=LEAGUE_ROOMS)
    parser.add_argument("source", type=Path)
    parser.add_argument("save", type=Path)
    parser.add_argument("inputs", type=Path)
    parser.add_argument("--move", type=int, help="Override the first move ID for a diagnostic battle")
    parser.add_argument("--cynthia-fixed-clock", action="store_true",
                        help="Use the input sequence tested with the fixed emulator clock")
    args = parser.parse_args()
    if args.move is not None and not 1 <= args.move <= 467:
        parser.error("--move must be a valid move ID")
    if args.cynthia_fixed_clock and args.opponent != "cynthia":
        parser.error("--cynthia-fixed-clock requires cynthia")
    fixture = league_fixture(args.source.read_bytes(), args.opponent, args.move)
    with args.save.open("xb") as output:
        output.write(fixture)
    with args.inputs.open("x") as output:
        json.dump(cynthia_fixed_clock_inputs() if args.cynthia_fixed_clock
                  else league_inputs(args.opponent), output)
        output.write("\n")


if __name__ == "__main__":
    main()
