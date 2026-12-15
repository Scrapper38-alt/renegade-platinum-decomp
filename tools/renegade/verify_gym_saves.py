#!/usr/bin/env python3
"""Compare saved Gym Leader rewards in a build and reference run."""

import argparse
import json
from pathlib import Path

from compare_save_contents import PLAYER_OFFSET, active_block, inspect_contents

# Badge bit, item ID, quantity and receipt flag from the native gym scripts
# and generated/{items,vars_flags}.h. Names follow the English target.
REWARDS = {
    "roark": (1, 403, 99, 117),
    "gardenia": (2, 413, 99, 116),
    "fantina": (16, 357, 99, 125),
    "maylene": (4, 387, 99, 157),
    "wake": (8, 426, 1, 156),
    "byron": (32, 418, 99, 146),
    "candice": (64, 399, 99, 158),
    "volkner": (128, 384, 99, 182),
}


def verify(leader, first, second):
    badge, item, quantity, flag = REWARDS[leader]
    contents = [inspect_contents(data) for data in (first, second)]
    checks = {}
    for label, data, content in zip(("build", "reference"), (first, second), contents):
        block = active_block(data, 0)
        flags = bytes.fromhex(content["flags"])
        count = sum(qty for pocket in content["bag"] for item_id, qty in pocket if item_id == item)
        checks[label] = {
            "badge": bool(block[PLAYER_OFFSET + 0x1e] & badge),
            "item_quantity": count,
            "item_received": count >= quantity,
            "receipt_flag": bool(flags[flag // 8] & (1 << (flag % 8))),
        }
    matching = [key for key in contents[0] if contents[0][key] == contents[1][key]]
    passed = (len(matching) == len(contents[0]) and all(
        check["badge"] and check["item_received"] and check["receipt_flag"]
        for check in checks.values()))
    return {"leader": leader, "checks": checks, "matching_categories": matching,
            "total_categories": len(contents[0]), "passed": passed}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("leader", choices=REWARDS)
    parser.add_argument("build_save", type=Path)
    parser.add_argument("reference_save", type=Path)
    args = parser.parse_args()
    report = verify(args.leader, args.build_save.read_bytes(), args.reference_save.read_bytes())
    print(json.dumps(report, indent=2))
    if not report["passed"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
