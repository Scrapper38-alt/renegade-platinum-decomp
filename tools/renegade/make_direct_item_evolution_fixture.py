#!/usr/bin/env python3
"""Prepare remaining direct item evolutions for comparative emulator tests."""

import argparse
import json
from pathlib import Path

from make_stone_evolution_fixture import stone_inputs
from make_trade_item_evolution_fixture import item_fixture

ROOT = Path(__file__).resolve().parents[2]


def remaining_cases():
    species = (ROOT / "generated/species.txt").read_text().splitlines()
    items = (ROOT / "generated/items.txt").read_text().splitlines()
    abilities = (ROOT / "generated/abilities.txt").read_text().splitlines()
    cases = {}
    for path in sorted((ROOT / "res/pokemon").glob("*/data.json")):
        parent = path.parent.name
        if parent in ("eevee", "feebas"):
            continue
        data = json.loads(path.read_text())
        evolutions = data.get("evolutions", [])
        for entry in evolutions:
            if entry[0] != "EVO_USE_ITEM":
                continue
            if ["EVO_TRADE_WITH_HELD_ITEM", *entry[1:]] in evolutions:
                continue
            target = entry[-1]
            child_path = ROOT / "res/pokemon" / target.removeprefix("SPECIES_").lower() / "data.json"
            child = json.loads(child_path.read_text())
            move_levels = {level for level, _ in child["learnset"]["by_level"]}
            level = next(level for level in (18, 17, 19, 20, 21, 22, 23) if level not in move_levels)
            growth = data["exp_rate"].removeprefix("EXP_RATE_").lower()
            case = (species.index("SPECIES_" + parent.upper()), abilities.index(data["abilities"][0]),
                    items.index(entry[1]), species.index(target), growth)
            cases[parent + "_to_" + target.removeprefix("SPECIES_").lower()] = (case, level)
    return cases


def main():
    cases = remaining_cases()
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "save", "inputs"):
        parser.add_argument(name, type=Path)
    parser.add_argument("case", choices=cases)
    args = parser.parse_args()
    case, level = cases[args.case]
    with args.save.open("xb") as output:
        output.write(item_fixture(args.source.read_bytes(), case, prepared=True, level=level))
    with args.inputs.open("x") as output:
        json.dump(stone_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
