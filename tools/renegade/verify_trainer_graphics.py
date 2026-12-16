#!/usr/bin/env python3
"""Compare trainer graphics members with their generated symbolic names."""

import argparse
import json
from pathlib import Path
import re

from import_encounters import narc_members


def member_names(header):
    """Read the numeric member definitions produced by nitroarc."""
    names = {}
    for name, number in re.findall(r"^#define\s+(\w+)\s+(\d+)\s*$", header, re.MULTILINE):
        names.setdefault(int(number), []).append(name)
    return names


def compare(reference, rebuilt, names):
    differences = []
    for index in range(max(len(reference), len(rebuilt))):
        expected = reference[index] if index < len(reference) else None
        actual = rebuilt[index] if index < len(rebuilt) else None
        if expected != actual:
            differences.append({
                "index": index,
                "names": names.get(index, []),
                "reference_size": len(expected) if expected is not None else None,
                "build_size": len(actual) if actual is not None else None,
            })
    total = max(len(reference), len(rebuilt))
    return {"matching": total - len(differences), "total": total,
            "reference_members": len(reference), "build_members": len(rebuilt),
            "differences": differences}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("reference", type=Path, help="reference trfgra.narc")
    parser.add_argument("build", type=Path, help="rebuilt trfgra.narc")
    parser.add_argument("header", type=Path, help="generated trfgra.naix")
    args = parser.parse_args()
    result = compare(narc_members(args.reference.read_bytes()),
                     narc_members(args.build.read_bytes()),
                     member_names(args.header.read_text()))
    print(json.dumps(result, indent=2))
    if result["differences"] or not result["total"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
