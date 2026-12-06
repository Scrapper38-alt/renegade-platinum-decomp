#!/usr/bin/env python3
"""Import inactive trainer party tail records from a target Platinum NARC.

These records occur after TrainerHeader.partySize and are not active battle
party members. They are retained as structured JSON so native builds can
reproduce the reference archive without changing battle behavior.
"""

from __future__ import annotations

import argparse
import json
import struct
from pathlib import Path

from import_encounters import narc_members

HEADER = struct.Struct("<BBBB4HII")
TRAINER_TYPES = {
    0: ("TRDATATYPE_BASE", 8),
    1: ("TRDATATYPE_WITH_MOVES", 16),
    2: ("TRDATATYPE_WITH_ITEM", 10),
    3: ("TRDATATYPE_WITH_MOVES_AND_ITEM", 18),
}


def enum_names(path: Path) -> list[str]:
    return [line.strip() for line in path.read_text().splitlines() if line.strip()]


def decode_mon(raw: bytes, data_type: int, species: list[str], items: list[str], moves: list[str]) -> dict:
    offset = 0
    iv_scale, level, species_form = struct.unpack_from("<HHH", raw, offset)
    offset += 6
    has_item = bool(data_type & 2)
    has_moves = bool(data_type & 1)
    item = struct.unpack_from("<H", raw, offset)[0] if has_item else 0
    offset += 2 if has_item else 0
    move_ids = list(struct.unpack_from("<4H", raw, offset)) if has_moves else []
    offset += 8 if has_moves else 0
    ball_seal = struct.unpack_from("<H", raw, offset)[0]

    species_id = species_form & 0x3FF
    form = species_form >> 10
    if species_id >= len(species):
        raise ValueError(f"unknown species id {species_id}")
    if has_item and item >= len(items):
        raise ValueError(f"unknown item id {item}")
    if any(move_id >= len(moves) for move_id in move_ids):
        raise ValueError("unknown move id in inactive trainer record")

    return {
        "iv_scale": iv_scale,
        "level": level,
        "species": species[species_id],
        "form": form,
        **({"item": items[item]} if has_item else {}),
        **({"moves": [moves[move_id] for move_id in move_ids]} if has_moves else {}),
        "ball_seal": ball_seal,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target_root", type=Path, help="extracted target NitroFS root")
    parser.add_argument("--root", type=Path, default=Path.cwd(), help="decomp project root")
    parser.add_argument("--report", type=Path, help="optional JSON report path")
    args = parser.parse_args()

    root = args.root.resolve()
    target_root = args.target_root.resolve()
    trainer_ids = enum_names(root / "generated/trainers.txt")
    species = enum_names(root / "generated/species.txt")
    items = enum_names(root / "generated/items.txt")
    moves = enum_names(root / "generated/moves.txt")

    target_headers = narc_members((target_root / "poketool/trainer/trdata.narc").read_bytes())
    target_parties = narc_members((target_root / "poketool/trainer/trpoke.narc").read_bytes())
    build_headers = narc_members((root / "build/res/trainers/trdata.narc").read_bytes())
    build_parties = narc_members((root / "build/res/trainers/trpoke.narc").read_bytes())

    report = {"imported": [], "skipped_active_party_mismatch": [], "skipped_unrecognized_tail": []}
    for index, (target_header, target_party, build_header, build_party) in enumerate(
        zip(target_headers, target_parties, build_headers, build_parties)
    ):
        if target_party == build_party:
            continue
        if index >= len(trainer_ids):
            report["skipped_unrecognized_tail"].append({"index": index, "reason": "no trainer ID"})
            continue
        trainer_id = trainer_ids[index]
        if trainer_id == "MAX_TRAINERS":
            continue
        stem = trainer_id.removeprefix("TRAINER_").lower()
        source_path = root / "res/trainers/data" / f"{stem}.json"
        if not source_path.exists():
            report["skipped_unrecognized_tail"].append({"index": index, "trainer": stem, "reason": "missing source"})
            continue

        target_header_fields = struct.unpack_from("<BBBB", target_header)
        build_header_fields = struct.unpack_from("<BBBB", build_header)
        target_type, target_party_size = target_header_fields[0], target_header_fields[3]
        build_type, build_party_size = build_header_fields[0], build_header_fields[3]
        if target_type != build_type or target_party_size != build_party_size:
            report["skipped_active_party_mismatch"].append({"index": index, "trainer": stem, "reason": "header differs"})
            continue
        if target_type not in TRAINER_TYPES:
            report["skipped_unrecognized_tail"].append({"index": index, "trainer": stem, "reason": f"unknown data type {target_type}"})
            continue
        _, record_size = TRAINER_TYPES[target_type]
        active_size = target_party_size * record_size
        if target_party[:active_size] != build_party[:active_size]:
            report["skipped_active_party_mismatch"].append({"index": index, "trainer": stem, "reason": "active party bytes differ"})
            continue

        tail_size = len(target_party) - active_size
        tail_solution = None
        for unused_count in range(0, 7 - target_party_size):
            records_size = unused_count * record_size
            padding_size = (-(active_size + records_size)) & 3
            if records_size + padding_size == tail_size:
                tail_solution = (unused_count, records_size, padding_size)
                break
        if tail_solution is None:
            report["skipped_unrecognized_tail"].append({"index": index, "trainer": stem, "reason": f"unclassified {tail_size}-byte tail"})
            continue

        unused_count, records_size, padding_size = tail_solution
        records = [
            decode_mon(
                target_party[active_size + i * record_size : active_size + (i + 1) * record_size],
                target_type, species, items, moves,
            )
            for i in range(unused_count)
        ]
        padding = target_party[active_size + records_size :]
        if padding and len(set(padding)) != 1:
            report["skipped_unrecognized_tail"].append({"index": index, "trainer": stem, "reason": "nonuniform padding"})
            continue
        padding_byte = padding[0] if padding else 0
        if padding_byte not in (0x00, 0xFF):
            report["skipped_unrecognized_tail"].append({"index": index, "trainer": stem, "reason": f"unsupported padding byte {padding_byte:#x}"})
            continue

        text = source_path.read_text(encoding="utf-8")
        source = json.loads(text)
        if len(source.get("party", [])) != target_party_size:
            report["skipped_active_party_mismatch"].append({"index": index, "trainer": stem, "reason": "source party size differs from target header"})
            continue
        if records:
            source["unused_party"] = records
        else:
            source.pop("unused_party", None)
        if padding_byte:
            source["party_padding_byte"] = padding_byte
        else:
            source.pop("party_padding_byte", None)
        source_path.write_text(json.dumps(source, indent=4, ensure_ascii=False) + "\n", encoding="utf-8")
        report["imported"].append({"index": index, "trainer": stem, "unused_party_records": unused_count, "padding_bytes": padding_size, "padding_byte": padding_byte})

    if args.report:
        report_path = (root / args.report).resolve()
        report_path.parent.mkdir(parents=True, exist_ok=True)
        report_path.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(
        f"Imported inactive tails for {len(report['imported'])} trainers; "
        f"skipped {len(report['skipped_active_party_mismatch'])} active-party mismatches and "
        f"{len(report['skipped_unrecognized_tail'])} unrecognized tails."
    )


if __name__ == "__main__":
    main()
