#!/usr/bin/env python3
"""Import Renegade Platinum NPC trade mon data into native JSON records."""

from __future__ import annotations

import argparse
import json
import struct
from pathlib import Path

from import_encounters import narc_members


TRADE_FILES = [
    "kazza_abra.json",
    "charap_chatot.json",
    "gaspar_haunter.json",
    "foppa_magikarp.json",
]
FIELDS = [
    "species", "hpIV", "atkIV", "defIV", "speedIV", "spAtkIV", "spDefIV", "unused1",
    "otID", "cool", "beauty", "cute", "smart", "tough", "personality", "heldItem",
    "otGender", "unused2", "language", "requestedSpecies",
]


def enum_names(path: Path) -> list[str]:
    return [line.strip() for line in path.read_text().splitlines() if line.strip()]


def enum_constant(value: int, names: list[str], prefix: str, domain: str) -> str:
    if not 0 <= value < len(names):
        raise SystemExit(f"{domain} ID {value} exceeds enum list ({len(names)} entries)")
    name = names[value]
    if not name.startswith(prefix):
        raise SystemExit(f"{domain} enum at ID {value} is {name!r}, expected {prefix!r}")
    return name


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path, help="target fielddata/pokemon_trade/fld_trade.narc")
    parser.add_argument("--root", type=Path, default=Path.cwd(), help="repository source root")
    args = parser.parse_args()
    root = args.root.resolve()

    members = narc_members(args.target.read_bytes())
    if len(members) != len(TRADE_FILES) or any(len(member) != 80 for member in members):
        raise SystemExit(f"expected four 80-byte trade records; got {[len(member) for member in members]}")
    species = enum_names(root / "generated/species.txt")
    items = enum_names(root / "generated/items.txt")

    updated = 0
    for filename, member in zip(TRADE_FILES, members):
        path = root / "res/npc_trades" / filename
        data = json.loads(path.read_text())
        values = struct.unpack("<20I", member)
        for field, value in zip(FIELDS, values):
            if field in {"species", "requestedSpecies"}:
                data[field] = enum_constant(value, species, "SPECIES_", "species")
            elif field == "heldItem":
                data[field] = enum_constant(value, items, "ITEM_", "item")
            elif field not in {"otGender", "language"}:
                data[field] = value
        path.write_text(json.dumps(data, indent=4, ensure_ascii=False) + "\n")
        updated += 1

    print(f"Imported all {updated} target NPC trade records into native JSON.")


if __name__ == "__main__":
    main()
