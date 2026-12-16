#!/usr/bin/env python3
"""Prüft Geschenk und gespeicherten Fortschritt nach der Route-202-Vorführung."""
import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import active_block_info, inspect_contents, newer_counter

ROUTE_STATE = 16519 - 16384
POKE_BALL = 4


def verify(initial, built, reference):
    source, a, b = map(inspect_contents, (initial, built, reference))

    def balls(contents):
        return sum(quantity for pocket in contents["bag"]
                   for item, quantity in pocket if item == POKE_BALL)

    before = active_block_info(initial, 0)
    checks = {
        "initial_state": source["variables"][ROUTE_STATE] == 0,
        "initial_balls": balls(source) == 0,
    }
    for label, data, contents in (("build", built, a), ("reference", reference, b)):
        after = active_block_info(data, 0)
        blocks = inspect_blocks(data)
        checks[label + "_checksums"] = (
            {block["block_id"] for block in blocks} == {0, 1}
            and all(block["crc_valid"] for block in blocks)
        )
        checks[label + "_resaved"] = (
            newer_counter(after["save_counter"], before["save_counter"])
            or (after["save_counter"] == before["save_counter"]
                and newer_counter(after["block_counter"], before["block_counter"]))
        )
        checks[label + "_state"] = contents["variables"][ROUTE_STATE] == 1
        checks[label + "_balls"] = balls(contents) == 30
    checks.update({"category_" + key: a[key] == b[key] for key in a})
    return checks


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("initial", "build", "reference"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    checks = verify(*(path.read_bytes() for path in (args.initial, args.build, args.reference)))
    print(json.dumps({"checks": checks, "passed": sum(checks.values()), "total": len(checks)}, indent=2))
    if not all(checks.values()):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
