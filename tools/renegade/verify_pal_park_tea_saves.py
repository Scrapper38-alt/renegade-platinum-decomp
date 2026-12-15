#!/usr/bin/env python3
"""Verify the prepared Pal Park battle and Tea reward in two cartridge saves."""

import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import inspect_contents
from make_pal_park_tea_fixture import TEA_RECEIVED


def verify(initial, build, reference):
    source, a, b = map(inspect_contents, (initial, build, reference))

    def received(contents):
        flags = bytes.fromhex(contents["flags"])
        return bool(flags[TEA_RECEIVED // 8] & (1 << (TEA_RECEIVED % 8)))

    def tea_count(contents):
        return sum(quantity for pocket in contents["bag"]
                   for item, quantity in pocket if item == 456)

    checks = {"initial_flag_clear": not received(source), "initial_tea_absent": tea_count(source) == 0}
    for label, contents, data in (("build", a, build), ("reference", b, reference)):
        blocks = inspect_blocks(data)
        checks[label + "_flag"] = received(contents)
        checks[label + "_tea"] = tea_count(contents) == 1
        checks[label + "_checksums"] = ({block["block_id"] for block in blocks} == {0, 1}
                                        and all(block["crc_valid"] for block in blocks))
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
