#!/usr/bin/env python3
"""Prepare and compare the postgame Steven battle in Oreburgh City."""

import argparse
import binascii
import json
from pathlib import Path
import struct

from check_save_blocks import inspect_blocks
from compare_save_contents import (
    FIELD_OFFSET, FLAGS_OFFSET, VARIABLE_COUNT, active_block_info, inspect_contents,
)
from make_gym_test_fixture import gym_fixture

# US Platinum generated vars_flags and map_headers IDs.
GAME_COMPLETED = 2404
STEVEN_INTRO = 0x8d0
STEVEN_GIFT = 0x8d1
STEVEN_TRAINER = 1365
OREBURGH_SOUTH_HOUSE = 64


def prepare(source):
    data = bytearray(gym_fixture(source, "gardenia", test_pp=99, test_move=58))
    block = active_block_info(data, 0)
    start = block["start"]
    struct.pack_into("<5i", data, start + FIELD_OFFSET + 0x3c, OREBURGH_SOUTH_HOUSE, -1, 6, 5, 0)
    flags = start + FLAGS_OFFSET + VARIABLE_COUNT * 2
    for flag in (GAME_COMPLETED, STEVEN_INTRO, STEVEN_GIFT):
        data[flags + flag // 8] |= 1 << (flag % 8)
    data[flags + STEVEN_TRAINER // 8] &= ~(1 << (STEVEN_TRAINER % 8))
    struct.pack_into("<H", data, block["footer"] + 18,
                     binascii.crc_hqx(data[start:block["footer"]], 0xffff))
    return bytes(data)


def inputs():
    events = [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(4800, 6600, 120)]
    events += [{"start": 7000, "end": 7040, "buttons": ["LEFT"]},
               {"start": 7100, "end": 7106, "buttons": ["A"]},
               {"start": 7500, "end": 7506, "buttons": ["DOWN"]},
               {"start": 7600, "end": 7606, "buttons": ["DOWN"]},
               {"start": 7800, "end": 7806, "buttons": ["A"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(8100, 33000, 160)]
    events += [{"start": f, "end": f + 6, "buttons": ["B"]} for f in range(33000, 40000, 100)]
    events += [{"start": 40000, "end": 40006, "buttons": ["X"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["DOWN"]} for f in (40100, 40200, 40300, 40400)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in (40600, 40800, 41000, 41200, 41400, 41600, 41800)]
    return events


def compare(initial, build, reference, require_identical=False):
    saves = (initial, build, reference)
    contents = [inspect_contents(data) for data in saves]
    checksums = [bool(blocks := inspect_blocks(data)) and all(b["crc_valid"] for b in blocks)
                 for data in saves]
    if not all(checksums):
        raise ValueError("Invalid save checksums")
    if require_identical and build != reference:
        raise ValueError("The complete saved files differ")
    flags = bytes.fromhex(contents[0]["flags"])
    if not all(flags[f // 8] & (1 << (f % 8)) for f in (GAME_COMPLETED, STEVEN_INTRO, STEVEN_GIFT)):
        raise ValueError("Missing postgame prerequisites")
    counters = [active_block_info(data, 0)["block_counter"] for data in saves]
    if not all(c > counters[0] for c in counters[1:]):
        raise ValueError("Both runs must save after the battle")
    parties = [c["party"] for c in contents]
    if any(len(p) != 1 or p[0]["species"] != 387 for p in parties):
        raise ValueError("Expected the diagnostic Turtwig")
    used = [parties[0][0]["pp"][0] - p[0]["pp"][0] for p in parties[1:]]
    if any(n < 6 for n in used) or any(p[0]["hp"] <= 0 for p in parties[1:]):
        raise ValueError("Battle did not exercise the expected party")
    a, b = contents[1:]
    unexpected = [key for key in a if key not in ("party", "variables") and a[key] != b[key]]
    if unexpected:
        raise ValueError(f"Unexpected differences in {unexpected}")
    ignored = {"pp", "decrypted_box_sha256", "decrypted_party_sha256"}
    if ({k: v for k, v in parties[1][0].items() if k not in ignored}
            != {k: v for k, v in parties[2][0].items() if k not in ignored}):
        raise ValueError("Unexpected party differences beyond move PP")
    if parties[1][0]["pp"][1:] != parties[2][0]["pp"][1:]:
        raise ValueError("Unexpected PP changes in other moves")
    for i, (x, y) in enumerate(zip(a["variables"], b["variables"])):
        if x == y:
            continue
        flag = 0x4000 + i
        valid = ((flag == 0x4041 and all(2 <= n <= 99 for n in (x, y)))
                 or (flag == 0x404d and all(1 <= n <= 255 for n in (x, y)) and abs(x - y) <= 1)
                 or (flag == 0x404e and all(n == 255 or 0 <= n < 15 for n in (x, y))))
        if not valid:
            raise ValueError(f"Unexpected variable difference {flag:#x}: {x}, {y}")
    return {
        "matching_categories": [key for key in a if a[key] == b[key]],
        "total_categories": len(a),
        "complete_saves_identical": build == reference,
        "different_categories": [key for key in a if a[key] != b[key]],
        "move_pp_used": used,
        "block_counters": counters,
        "valid_checksums": checksums,
        "variable_differences": [
            {"id": hex(0x4000 + i), "build": x, "reference": y}
            for i, (x, y) in enumerate(zip(a["variables"], b["variables"])) if x != y
        ],
        "scope": "Prepared Steven battle and save; differing battle rolls may change PP and variables.",
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    prep = sub.add_parser("prepare")
    for name in ("source", "save", "inputs"):
        prep.add_argument(name, type=Path)
    check = sub.add_parser("compare")
    for name in ("initial", "build", "reference"):
        check.add_argument(name, type=Path)
    check.add_argument("--require-identical", action="store_true",
                       help="also require byte-identical complete cartridge saves")
    args = parser.parse_args()
    if args.command == "prepare":
        data = prepare(args.source.read_bytes())
        with args.save.open("xb") as out:
            out.write(data)
        with args.inputs.open("x") as out:
            json.dump(inputs(), out)
            out.write("\n")
    else:
        saves = [getattr(args, name).read_bytes() for name in ("initial", "build", "reference")]
        print(json.dumps(compare(*saves, require_identical=args.require_identical), indent=2))


if __name__ == "__main__":
    main()
