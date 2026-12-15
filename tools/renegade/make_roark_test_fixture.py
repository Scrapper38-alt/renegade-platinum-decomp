#!/usr/bin/env python3
"""Create a local diagnostic save and inputs for the Roark gym battle."""

import argparse
import binascii
import json
from pathlib import Path
import struct

from make_trainer_test_fixture import (
    FIELD_OFFSET, PARTY_OFFSET, active_block_info, level_turtwig_for_test, make_fixture,
    traded_party_mon_for_test,
)

# MAP_HEADER_OREBURGH_CITY_GYM in include/constants/fieldmap.h.
OREBURGH_CITY_GYM = 47


def roark_fixture(source, traded=False):
    data = bytearray(make_fixture(source))
    block = active_block_info(data, 0)
    start = block["start"]
    # The special return location puts the player south of Roark.
    struct.pack_into("<5i", data, start + FIELD_OFFSET + 0x3c,
                     OREBURGH_CITY_GYM, -1, 5, 4, 0)
    mon = start + PARTY_OFFSET + 8
    data[mon:mon + 0xec] = level_turtwig_for_test(data[mon:mon + 0xec], 60, True)
    if traded:
        data[mon:mon + 0xec] = traded_party_mon_for_test(data[mon:mon + 0xec])
    checksum = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, checksum)
    return bytes(data)


def roark_inputs():
    events = [{"start": f, "end": f + 6, "buttons": ["A"]}
              for f in range(4800, 6600, 120)]
    events += [{"start": 7000, "end": 7030, "buttons": ["UP"]},
               {"start": 7100, "end": 7106, "buttons": ["A"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in range(7300, 33500, 100)]
    events.append({"start": 33600, "end": 33606, "buttons": ["X"]})
    events += [{"start": f, "end": f + 6, "buttons": ["DOWN"]}
               for f in (33700, 33800, 33900, 34000)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in (34200, 34400, 34600, 34800, 35000, 35200, 35400, 35600)]
    return events


def roark_approach_fixture(source):
    """Start at the gym entrance without marking either trainer defeated."""
    data = bytearray(roark_fixture(source))
    block = active_block_info(data, 0)
    start = block["start"]
    struct.pack_into("<5i", data, start + FIELD_OFFSET + 0x3c, OREBURGH_CITY_GYM, -1, 5, 23, 0)
    checksum = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, checksum)
    return bytes(data)


def roark_approach_inputs():
    """Walk north twice, advance trainer battles, then save in the menu."""
    events = [{"start": f, "end": f + 6, "buttons": ["A"]}
              for f in range(4800, 6600, 120)]
    for start in (7000, 26000):
        events.append({"start": start, "end": start + 160, "buttons": ["UP"]})
        events += [{"start": f, "end": f + 6, "buttons": ["A"]}
                   for f in range(start + 200, min(start + 18700, 41000), 100)]
    events += [{"start": 42000, "end": 42006, "buttons": ["X"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["DOWN"]}
               for f in (42100, 42200, 42300, 42400)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(42600, 45000, 200)]
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("save", type=Path)
    parser.add_argument("inputs", type=Path)
    parser.add_argument("--approach", action="store_true", help="start at the entrance and battle the gym trainers")
    parser.add_argument("--traded", action="store_true", help="give the first Pokémon a different original trainer ID")
    args = parser.parse_args()
    if args.approach and args.traded:
        parser.error("--traded is supported for the direct Roark battle")
    fixture = (roark_approach_fixture(args.source.read_bytes()) if args.approach
               else roark_fixture(args.source.read_bytes(), args.traded))
    with args.save.open("xb") as output:
        output.write(fixture)
    with args.inputs.open("x") as output:
        json.dump(roark_approach_inputs() if args.approach else roark_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
