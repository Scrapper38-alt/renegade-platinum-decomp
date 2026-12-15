#!/usr/bin/env python3
"""Compare a saved Eterna Gym clock transition with the reference."""

import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import inspect_contents


def verify_clock(state, initial, build, reference):
    saves = (initial, build, reference)
    contents = [inspect_contents(data) for data in saves]
    # Indices correspond to VAR_ETERNA_GYM_FLOWER_CLOCK_STATE and TRAINERS_BEATEN.
    variables = [[c["variables"][i] for i in (75, 174)] for c in contents]
    matching = [key for key in contents[1] if contents[1][key] == contents[2][key]]
    checksums = [inspect_blocks(data) for data in saves]
    valid = [bool(blocks) and all(b["crc_valid"] for b in blocks) for blocks in checksums]
    passed = (state in range(3) and variables == [[state, state], [state + 1, state + 1], [state + 1, state + 1]]
              and all(valid) and len(matching) == len(contents[1]))
    return {"initial_state": state, "clock_and_trainers": variables, "valid_checksums": valid,
            "matching_categories": matching, "total_categories": len(contents[1]), "passed": passed}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("state", type=int, choices=range(3))
    for name in ("initial", "build", "reference"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    result = verify_clock(args.state, *(p.read_bytes() for p in (args.initial, args.build, args.reference)))
    print(json.dumps(result, indent=2))
    if not result["passed"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
