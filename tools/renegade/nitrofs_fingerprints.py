#!/usr/bin/env python3
"""Export reference NitroFS fingerprints without storing ROM contents."""
import argparse
import hashlib
import json
from pathlib import Path

from nds_diff import rom_inventory

REFERENCE_SHA1 = "d4ee068b7e0a19a848436369f145e3154afe13ca"


def fingerprints(inventory):
    overlays = sorted({row["file_id"] for rows in inventory["overlays"].values() for row in rows})
    excluded = set(overlays)
    files = [{key: row[key] for key in ("id", "path", "size", "sha256")}
             for row in inventory["files"] if row["id"] not in excluded]
    return {"overlay_file_ids": overlays, "files": files}


def differences(actual, expected):
    a = {row["id"]: row for row in actual["files"]}
    b = {row["id"]: row for row in expected["files"]}
    return [i for i in sorted(a.keys() | b.keys()) if a.get(i) != b.get(i)]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("reference", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    digest = hashlib.sha1(args.reference.read_bytes()).hexdigest()
    if digest != REFERENCE_SHA1:
        parser.error(f"Unexpected reference SHA-1: {digest}")
    result = {"reference_sha1": digest, **fingerprints(rom_inventory(args.reference))}
    with args.output.open("x") as output:
        json.dump(result, output, indent=2)
        output.write("\n")


if __name__ == "__main__":
    main()
