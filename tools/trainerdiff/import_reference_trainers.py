#!/usr/bin/env python3
"""Import retail trainer NARC party/header records into native per-trainer JSON."""
from __future__ import annotations
import argparse
import json
import re
import struct
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DATA_DIR = ROOT / "res/trainers/data"
TRAINER_IDS = ROOT / "generated/trainers.txt"
HEADER_DIR = ROOT / "build/generated"


def enum_values(path: Path) -> dict[int, str]:
    result = {}
    in_enum = False
    for line in path.read_text().splitlines():
        if line.startswith("enum "):
            in_enum = True
        if in_enum:
            m = re.match(r"\s*([A-Z][A-Z0-9_]*)\s*=\s*(.*?)\s*,?\s*$", line)
            if m:
                expr = m.group(2).strip()
                if expr.isdecimal():
                    value = int(expr)
                else:
                    bit = re.fullmatch(r"\(\s*1\s*<<\s*(\d+)\s*\)", expr)
                    if not bit:
                        continue
                    value = 1 << int(bit.group(1))
                result[value] = m.group(1)
            if line.startswith("};"):
                break
    return result


def read_member(directory: Path, index: int) -> bytes:
    return (directory / f"{index:05}.bin").read_bytes()


def import_trainers(trdata_dir: Path, trpoke_dir: Path, names_json: Path, apply: bool) -> tuple[int, list[str]]:
    trainers = [x.strip() for x in TRAINER_IDS.read_text().splitlines() if x.strip().startswith("TRAINER_")]
    names = json.loads(names_json.read_text())["messages"]
    classes = enum_values(HEADER_DIR / "trainer_classes.h")
    items = enum_values(HEADER_DIR / "items.h")
    moves = enum_values(HEADER_DIR / "moves.h")
    species = enum_values(HEADER_DIR / "species.h")
    ai = enum_values(HEADER_DIR / "ai_flags.h")
    if len(trainers) != 1066:
        raise SystemExit(f"Expected 1066 target TrainerIDs, found {len(trainers)}")
    if len(names) < len(trainers):
        raise SystemExit(f"Trainer name bank has {len(names)} messages for {len(trainers)} IDs")
    errors = []
    changed = 0
    for index, trainer in enumerate(trainers):
        stem = trainer.removeprefix("TRAINER_").lower()
        path = DATA_DIR / f"{stem}.json"
        header = read_member(trdata_dir, index)
        if len(header) != 20:
            errors.append(f"{index}: trdata member length {len(header)} (expected 20)")
            continue
        data_type, class_id, sprite, party_size = struct.unpack_from("<4B", header)
        held_items = struct.unpack_from("<4H", header, 4)
        ai_mask, battle_type = struct.unpack_from("<II", header, 12)
        if class_id not in classes:
            errors.append(f"{index}: unknown trainer class id {class_id}")
            continue
        if sprite != 0:
            errors.append(f"{index}: nonzero trainer sprite field {sprite} is not represented by source schema")
            continue
        if battle_type not in (0, 2):
            errors.append(f"{index}: unknown battle type {battle_type}")
            continue
        if ai_mask & ~sum(ai.keys()):
            errors.append(f"{index}: unknown AI mask bits {ai_mask:#x}")
            continue
        has_items = bool(data_type & 2)
        has_moves = bool(data_type & 1)
        if data_type & ~3:
            errors.append(f"{index}: unknown party data type {data_type}")
            continue
        party_bytes = read_member(trpoke_dir, index)
        member_size = 8 + (2 if has_items else 0) + (8 if has_moves else 0)
        if len(party_bytes) < member_size * party_size:
            errors.append(f"{index}: party archive length {len(party_bytes)} smaller than {member_size * party_size}")
            continue
        party = []
        cursor = 0
        for _ in range(party_size):
            iv_scale, level, species_form = struct.unpack_from("<3H", party_bytes, cursor)
            cursor += 6
            item_value = struct.unpack_from("<H", party_bytes, cursor)[0] if has_items else 0
            if has_items:
                cursor += 2
            move_values = struct.unpack_from("<4H", party_bytes, cursor) if has_moves else None
            if has_moves:
                cursor += 8
            ball_seal = struct.unpack_from("<H", party_bytes, cursor)[0]
            cursor += 2
            species_id = species_form & 0x3FF
            form = species_form >> 10
            if species_id not in species:
                errors.append(f"{index}: unknown species id {species_id}")
                break
            if has_items and item_value not in items:
                errors.append(f"{index}: unknown item id {item_value}")
                break
            if has_moves and any(x not in moves for x in move_values):
                errors.append(f"{index}: unknown move id {next(x for x in move_values if x not in moves)}")
                break
            party.append({
                "species": species[species_id], "form": form, "level": level,
                "item": items[item_value] if has_items else None,
                "moves": [moves[x] for x in move_values] if move_values is not None else None,
                "iv_scale": iv_scale, "ball_seal": ball_seal,
            })
        if len(party) != party_size:
            continue
        try:
            obj = json.loads(path.read_text()) if path.exists() else {
                "messages": [],
            }
        except Exception as exc:
            errors.append(f"{index}: invalid existing JSON: {exc}")
            continue
        obj["name"] = names[index]["en_US"].replace("{TRNAME}", "")
        obj["class"] = classes[class_id]
        obj["items"] = [items[x] for x in held_items if x != 0]
        obj["ai_flags"] = [name for value, name in sorted(ai.items()) if value and ai_mask & value]
        obj["double_battle"] = battle_type == 2
        obj["party"] = party
        if party_size == 0:
            obj["party_data_type"] = [
                "TRDATATYPE_BASE", "TRDATATYPE_WITH_MOVES",
                "TRDATATYPE_WITH_ITEM", "TRDATATYPE_WITH_MOVES_AND_ITEM",
            ][data_type]
        else:
            obj.pop("party_data_type", None)
        updated = json.dumps(obj, ensure_ascii=False, indent=4) + "\n"
        original = path.read_text() if path.exists() else None
        if original != updated:
            changed += 1
            if apply:
                path.write_text(updated)
    return changed, errors


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("trdata_dir", type=Path)
    parser.add_argument("trpoke_dir", type=Path)
    parser.add_argument("names_json", type=Path, help="decoded target NPC trainer-name text bank")
    parser.add_argument("--apply", action="store_true", help="write changes; otherwise only report them")
    args = parser.parse_args()
    changed, errors = import_trainers(args.trdata_dir, args.trpoke_dir, args.names_json, args.apply)
    print(f"{'Updated' if args.apply else 'Would update'} {changed} trainer JSON files")
    if errors:
        print(f"Errors: {len(errors)}")
        for error in errors[:80]:
            print(f"  {error}")
        raise SystemExit(1)

if __name__ == "__main__":
    main()
