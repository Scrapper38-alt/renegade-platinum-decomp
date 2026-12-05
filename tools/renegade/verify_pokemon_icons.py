#!/usr/bin/env python3
"""Verify every native Pokémon icon NARC member against the target archive."""

from __future__ import annotations

import argparse
import json
from pathlib import Path

from import_encounters import narc_members


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path, help="target pl_poke_icon.narc")
    parser.add_argument("rebuilt", type=Path, help="rebuilt pl_poke_icon.narc")
    parser.add_argument("--mapping", type=Path, default=Path("tools/renegade/pokemon_icon_source_order.json"))
    args = parser.parse_args()

    target = narc_members(args.target.read_bytes())
    rebuilt = narc_members(args.rebuilt.read_bytes())
    mapping = json.loads(args.mapping.read_text())
    if len(target) != len(rebuilt):
        raise SystemExit(f"member counts differ: target={len(target)} rebuilt={len(rebuilt)}")
    if len(target) != 7 + len(mapping):
        raise SystemExit(f"member count {len(target)} does not match 7 shared + {len(mapping)} icon sources")

    differences = [i for i, (left, right) in enumerate(zip(target, rebuilt)) if left != right]
    if differences:
        raise SystemExit(f"{len(differences)} of {len(target)} raw members differ: {differences[:40]}")
    print(f"Exact target match: {len(target)} members ({len(mapping)} native icon sources and 7 shared resources).")


if __name__ == "__main__":
    main()
