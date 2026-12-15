#!/usr/bin/env python3
"""Verify the Route 218 gate result in prepared Build and reference saves."""

import argparse
import json
from pathlib import Path

from check_save_blocks import inspect_blocks
from compare_save_contents import inspect_contents
from make_canalave_gate_fixture import GATE_VAR, TICKET


def verify(initial, build, reference, with_ticket):
    source, a, b = map(inspect_contents, (initial, build, reference))

    def ticket_count(contents):
        return sum(quantity for pocket in contents["bag"]
                   for item, quantity in pocket if item == TICKET)

    checks = {
        "initial_gate_closed": source["variables"][GATE_VAR - 0x4000] == 0,
        "initial_ticket": ticket_count(source) == int(with_ticket),
        "build_gate": a["variables"][GATE_VAR - 0x4000] == int(with_ticket),
        "reference_gate": b["variables"][GATE_VAR - 0x4000] == int(with_ticket),
        "build_ticket": ticket_count(a) == 0,
        "reference_ticket": ticket_count(b) == 0,
    }
    for label, data in (("build", build), ("reference", reference)):
        blocks = inspect_blocks(data)
        checks[label + "_checksums"] = (
            {block["block_id"] for block in blocks} == {0, 1}
            and all(block["crc_valid"] for block in blocks)
        )
    checks.update({"category_" + key: a[key] == b[key] for key in a})
    return checks


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("initial", "build", "reference"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--without-ticket", action="store_true")
    args = parser.parse_args()
    checks = verify(*(path.read_bytes() for path in (args.initial, args.build, args.reference)),
                    not args.without_ticket)
    print(json.dumps({"checks": checks, "passed": sum(checks.values()), "total": len(checks)}, indent=2))
    if not all(checks.values()):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
