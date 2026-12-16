#!/usr/bin/env python3
"""Verify a save loaded and resaved by the other ROM."""
import argparse
import json
from pathlib import Path

from compare_save_contents import active_block_info, inspect_contents


def verify(source, saved, require_box=False):
    before = active_block_info(source, 0)
    after = active_block_info(saved, 0)
    if (before["save_counter"], before["block_counter"]) == (after["save_counter"], after["block_counter"]):
        raise ValueError("The destination was not saved again")
    active_block_info(saved, 1)
    first, second = inspect_contents(source), inspect_contents(saved)
    if require_box and not first["pc_boxes"]:
        raise ValueError("The source must contain a boxed Pokémon")
    differences = [key for key in first if first[key] != second[key]]
    if differences:
        raise ValueError("Changed save categories: " + ", ".join(differences))
    return {"matching_categories": len(first), "total_categories": len(first),
            "normal_and_box_checksums_valid": True, "resaved": True}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("target_source", "build_resaved", "build_source", "target_resaved"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--require-box", action="store_true", help="Require a populated source PC")
    args = parser.parse_args()
    print(json.dumps({"target_to_build": verify(args.target_source.read_bytes(), args.build_resaved.read_bytes(), args.require_box),
                      "build_to_target": verify(args.build_source.read_bytes(), args.target_resaved.read_bytes(), args.require_box)}, indent=2))


if __name__ == "__main__":
    main()
