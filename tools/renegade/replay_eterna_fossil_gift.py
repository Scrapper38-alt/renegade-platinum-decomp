#!/usr/bin/env python3
"""Prepare and verify the Eterna fossil scientist's first gift in an emulator."""
import argparse
from collections import Counter
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import inspect_contents
from make_jubilife_school_inputs import school_load_inputs, school_save_inputs
from make_fossil_test_fixture import FOSSILS
from make_player_position_fixture import position_fixture

CITY_MAP = 65
GIFT_FLAG = 2213  # FLAG_DEFEATED_TRAINER_LEADER_CANDICE_REMATCH
MAYLENE_REMATCH_FLAG = 2214  # Also checked by the scientist's script
GIFTS = {item: (1 if name == "amber" else 3) for name, (item, _) in FOSSILS.items()}


def flag_set(contents, flag):
    flags = bytes.fromhex(contents["flags"])
    return bool(flags[flag // 8] & (1 << (flag % 8)))


def prepare(source):
    contents = inspect_contents(source)
    if flag_set(contents, GIFT_FLAG) or flag_set(contents, MAYLENE_REMATCH_FLAG):
        raise ValueError("The scientist's first gift is no longer available")
    if any(item in GIFTS for item, _ in contents["bag"][0]):
        raise ValueError("Use a source save without fossils")
    if contents["location"][0] != CITY_MAP:
        raise ValueError("Use a save in Eterna City")
    # Enter the house through its real warp so its map objects initialize.
    return position_fixture(source, CITY_MAP, 310, 531, 0)


def inputs():
    events = school_load_inputs()
    events += [{"start": 7000, "end": 7090, "buttons": ["UP", "B"]},
               {"start": 8200, "end": 8250, "buttons": ["LEFT", "B"]},
               {"start": 8400, "end": 8408, "buttons": ["UP"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in range(8600, 21000, 100)]
    events += [dict(e, start=e["start"] + 21500, end=e["end"] + 21500)
               for e in school_save_inputs()]
    return events


def verify(source, built, reference):
    before = inspect_contents(source)
    if flag_set(before, GIFT_FLAG):
        raise ValueError("Source already received the gift")
    results = []
    for data in (built, reference):
        contents = inspect_contents(data)
        bag = Counter(dict(contents["bag"][0]))
        if not flag_set(contents, GIFT_FLAG) or any(bag[item] != count for item, count in GIFTS.items()):
            raise ValueError("Fossil gift or completion flag missing")
        if not all(block["crc_valid"] for block in inspect_blocks(data)):
            raise ValueError("Invalid save checksum")
        results.append(contents)
    variables = [{"id": hex(16384 + i), "build": a, "reference": b}
                 for i, (a, b) in enumerate(zip(results[0]["variables"], results[1]["variables"]))
                 if a != b]
    return {"fossil_types_received_each": len(GIFTS), "fossil_types_expected": len(GIFTS),
            "matching_categories": [k for k in results[0] if results[0][k] == results[1][k]],
            "total_categories": len(results[0]), "variable_differences": variables}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="action", required=True)
    p = sub.add_parser("prepare")
    for name in ("source", "save", "inputs"):
        p.add_argument(name, type=Path)
    p = sub.add_parser("verify")
    for name in ("source", "built", "reference"):
        p.add_argument(name, type=Path)
    args = parser.parse_args()
    if args.action == "prepare":
        data = prepare(args.source.read_bytes())
        with args.save.open("xb") as f:
            f.write(data)
        with args.inputs.open("x") as f:
            json.dump(inputs(), f, indent=2)
    else:
        print(json.dumps(verify(args.source.read_bytes(), args.built.read_bytes(),
                                args.reference.read_bytes()), indent=2))


if __name__ == "__main__":
    main()
