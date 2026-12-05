#!/usr/bin/env python3
"""Import target battle-sprite y offsets into native per-species JSON data."""

from __future__ import annotations

import argparse
import json
from pathlib import Path

from import_encounters import narc_members


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path, help="target poketool/pokegra/height.narc")
    parser.add_argument("baseline", type=Path, help="archive built from current source sprite offsets")
    parser.add_argument("--mapping", type=Path, default=Path("tools/renegade/pokemon_icon_source_order.json"))
    parser.add_argument("--root", type=Path, default=Path.cwd(), help="repository source root")
    args = parser.parse_args()

    root = args.root.resolve()
    mapping = json.loads(args.mapping.read_text())
    species_dirs = [root / Path(rel).parent for rel in mapping[:494]]
    target = narc_members(args.target.read_bytes())
    baseline = narc_members(args.baseline.read_bytes())
    if len(species_dirs) != 494 or len(target) != 494 * 4 or len(baseline) != len(target):
        raise SystemExit(f"unexpected sprite-offset archive sizes: target={len(target)}, baseline={len(baseline)}")

    changes: dict[Path, dict[str, int]] = {}
    slots = (("back", "female"), ("back", "male"), ("front", "female"), ("front", "male"))
    for member_index, (wanted, current) in enumerate(zip(target, baseline)):
        if wanted == current:
            continue
        if len(wanted) != 1:
            raise SystemExit(f"unexpected target offset payload at member {member_index}: {wanted.hex()}")
        species_index, slot = divmod(member_index, 4)
        face, gender = slots[slot]
        path = species_dirs[species_index] / "sprite_data.json"
        if not path.is_file():
            raise SystemExit(f"missing native sprite data for target member {member_index}: {path}")
        key = f"{face}.{gender}"
        changes.setdefault(path, {})[key] = wanted[0]

    for path, offsets in changes.items():
        data = json.loads(path.read_text())
        for key, value in offsets.items():
            face, gender = key.split(".")
            data[face]["y_offset"][gender] = value
        path.write_text(json.dumps(data, indent=4, ensure_ascii=False) + "\n")

    print(f"Updated {sum(map(len, changes.values()))} offset values in {len(changes)} native sprite_data.json files.")


if __name__ == "__main__":
    main()
