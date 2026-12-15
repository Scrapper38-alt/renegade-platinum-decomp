#!/usr/bin/env python3
"""Compare fresh saves in the Twinleaf player bedroom, reporting random fields separately."""

import argparse
import json
from pathlib import Path

from compare_save_contents import VARIABLE_COUNT, inspect_contents

TWINLEAF_PLAYER_HOUSE_2F = 415
LOTTERY_TRAINER_ID_LOW = 0x403c
DAILY_RANDOM_LEVEL = 0x4041
# PlayerSave starts with four bytes of options, followed by TrainerInfo's name and ID.
TRAINER_ID_OFFSET = 0x14


def compare_new_game_contents(first, second):
    """Allow only the documented random fields at this specific new-game checkpoint."""
    for contents in (first, second):
        if (contents["location"][0] != TWINLEAF_PLAYER_HOUSE_2F or contents["party"]
                or len(contents["variables"]) != VARIABLE_COUNT
                or len(bytes.fromhex(contents["player"])) != 0x26):
            raise ValueError("Expected a fresh save in the Twinleaf player bedroom")
        level = contents["variables"][DAILY_RANDOM_LEVEL - 0x4000]
        if not 2 <= level <= 99:
            raise ValueError("Daily random level outside the native range")
    if first.keys() != second.keys():
        raise ValueError("Save category sets differ")
    strict = [key for key in first if first[key] == second[key]]
    accepted = []
    unexpected = []
    for key in first:
        if first[key] == second[key]:
            continue
        if key == "variables":
            for i, (a, b) in enumerate(zip(first[key], second[key])):
                if a == b:
                    continue
                variable = 0x4000 + i
                detail = {"category": key, "variable": hex(variable), "first": a, "second": b}
                if variable in (LOTTERY_TRAINER_ID_LOW, DAILY_RANDOM_LEVEL):
                    accepted.append(detail)
                else:
                    unexpected.append(detail)
        elif key == "player":
            a, b = bytes.fromhex(first[key]), bytes.fromhex(second[key])
            if a[TRAINER_ID_OFFSET:TRAINER_ID_OFFSET + 4] != b[TRAINER_ID_OFFSET:TRAINER_ID_OFFSET + 4]:
                accepted.append({"category": key, "field": "trainer_id",
                                 "first": int.from_bytes(a[0x14:0x18], "little"),
                                 "second": int.from_bytes(b[0x14:0x18], "little")})
            offsets = [i for i in range(len(a)) if a[i] != b[i]
                       and not TRAINER_ID_OFFSET <= i < TRAINER_ID_OFFSET + 4]
            if offsets:
                unexpected.append({"category": key, "byte_offsets": offsets})
        else:
            unexpected.append({"category": key})
    return {"strict_matching_categories": len(strict), "total_categories": len(first),
            "matching_after_random_fields": len(first) - len({d["category"] for d in unexpected}),
            "expected_random_differences": accepted, "unexpected_differences": unexpected}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("first", type=Path)
    parser.add_argument("second", type=Path)
    args = parser.parse_args()
    result = compare_new_game_contents(*(inspect_contents(p.read_bytes()) for p in (args.first, args.second)))
    print(json.dumps(result, indent=2))
    if result["unexpected_differences"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
