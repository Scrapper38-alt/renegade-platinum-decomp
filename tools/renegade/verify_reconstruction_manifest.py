#!/usr/bin/env python3
"""Check that the reconstruction manifest can be read without losing keys."""

import argparse
import json
from pathlib import Path


def unique_object(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError(f"Duplicate JSON key: {key}")
        result[key] = value
    return result


def read_manifest(path):
    manifest = json.loads(path.read_text(), object_pairs_hook=unique_object)
    required = {"project", "target_version", "base_repository", "base_commit", "categories", "current_validation"}
    if not isinstance(manifest, dict) or not required <= manifest.keys():
        raise ValueError("Missing required manifest fields")
    categories = manifest["categories"]
    if not isinstance(categories, list) or not all(isinstance(row, dict) and "id" in row for row in categories):
        raise ValueError("Invalid category entries")
    ids = [row["id"] for row in categories]
    if len(ids) != len(set(ids)):
        raise ValueError("Duplicate category IDs")
    return manifest


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("manifest", type=Path, nargs="?",
                        default=Path(__file__).resolve().parents[2] / "RECONSTRUCTION_MANIFEST.json")
    args = parser.parse_args()
    try:
        manifest = read_manifest(args.manifest)
    except (OSError, ValueError, TypeError) as error:
        parser.exit(1, f"{error}\n")
    print(f"Manifest has unique JSON keys and {len(manifest['categories'])} unique categories")


if __name__ == "__main__":
    main()
