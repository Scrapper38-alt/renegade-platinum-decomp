#!/usr/bin/env python3
"""Verify a direct item evolution in two local test saves."""

import argparse
import json
from pathlib import Path

from make_direct_item_evolution_fixture import remaining_cases
from verify_trade_item_evolution_saves import verify_item


def main():
    cases = remaining_cases()
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "built", "reference"):
        parser.add_argument(name, type=Path)
    parser.add_argument("case", choices=cases)
    args = parser.parse_args()
    result = verify_item(*(getattr(args, name).read_bytes() for name in
                           ("source", "built", "reference")), cases[args.case][0])
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
