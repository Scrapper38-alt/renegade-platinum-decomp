#!/usr/bin/env python3
"""Import target-ROM learnsets, evolutions, and move tables into native JSON."""

from __future__ import annotations

import argparse
import json
import re
import struct
import subprocess
from pathlib import Path

from sync_personal_data import form_dirs, narc_members, replace_array, replace_object


def enum_names(stem: str) -> list[str]:
    return [s.strip() for s in (Path("generated") / f"{stem}.txt").read_text().splitlines() if s.strip()]


def species_paths() -> list[Path]:
    names = enum_names("species")
    paths = [Path("res/pokemon") / name.removeprefix("SPECIES_").lower() / "data.json" for name in names]
    paths.extend(Path("res/pokemon") / form / "data.json" for form in form_dirs())
    return paths


def move_paths() -> list[Path]:
    names = [name for name in enum_names("moves") if name.startswith("MOVE_")]
    return [Path("res/moves") / name.removeprefix("MOVE_").lower() / "data.json" for name in names]


def decode_learnset(record: bytes, moves: list[str]) -> list[list[int | str]]:
    if len(record) % 2:
        raise ValueError(f"odd-sized learnset record ({len(record)} bytes)")
    result = []
    terminated = False
    for (packed,) in struct.iter_unpack("<H", record):
        if packed == 0xFFFF:
            terminated = True
            break
        move_id, level = packed & 0x1FF, packed >> 9
        if move_id >= len(moves):
            raise ValueError(f"learnset references move ID {move_id}, only {len(moves)} generated moves")
        result.append([level, moves[move_id]])
    if not terminated:
        raise ValueError("learnset lacks 0xFFFF sentinel")
    if len(result) > 21:
        raise ValueError(f"target learnset has {len(result)} entries, exceeds observed source format capacity 21")
    return result


def decode_evolutions(record: bytes, methods: list[str], species: list[str], items: list[str], moves: list[str]) -> list[list]:
    if len(record) != 44:
        raise ValueError(f"expected 44-byte evolution record, got {len(record)}")
    result = []
    for offset in range(0, 42, 6):
        method_id, param, target_id = struct.unpack_from("<HHH", record, offset)
        if method_id == param == target_id == 0:
            continue
        if method_id >= len(methods) or target_id >= len(species):
            raise ValueError(f"invalid evolution entry {(method_id, param, target_id)}")
        method = methods[method_id]
        if method in {"EVO_NONE", "EVO_LEVEL_HAPPINESS", "EVO_LEVEL_HAPPINESS_DAY", "EVO_LEVEL_HAPPINESS_NIGHT", "EVO_TRADE", "EVO_LEVEL_MAGNETIC_FIELD", "EVO_LEVEL_MOSS_ROCK", "EVO_LEVEL_ICE_ROCK"}:
            entry = [method, species[target_id]]
        elif method in {"EVO_LEVEL", "EVO_LEVEL_ATK_GT_DEF", "EVO_LEVEL_ATK_EQ_DEF", "EVO_LEVEL_ATK_LT_DEF", "EVO_LEVEL_PID_LOW", "EVO_LEVEL_PID_HIGH", "EVO_LEVEL_NINJASK", "EVO_LEVEL_SHEDINJA", "EVO_LEVEL_BEAUTY", "EVO_LEVEL_MALE", "EVO_LEVEL_FEMALE"}:
            entry = [method, param, species[target_id]]
        elif method in {"EVO_TRADE_WITH_HELD_ITEM", "EVO_USE_ITEM", "EVO_USE_ITEM_MALE", "EVO_USE_ITEM_FEMALE", "EVO_LEVEL_WITH_HELD_ITEM_DAY", "EVO_LEVEL_WITH_HELD_ITEM_NIGHT"}:
            if param >= len(items):
                raise ValueError(f"evolution item ID {param} is out of range")
            entry = [method, items[param], species[target_id]]
        elif method == "EVO_LEVEL_KNOW_MOVE":
            if param >= len(moves):
                raise ValueError(f"evolution move ID {param} is out of range")
            entry = [method, moves[param], species[target_id]]
        elif method == "EVO_LEVEL_SPECIES_IN_PARTY":
            if param >= len(species):
                raise ValueError(f"party species ID {param} is out of range")
            entry = [method, species[param], species[target_id]]
        else:
            raise ValueError(f"unsupported target evolution method {method}")
        result.append(entry)
    if len(result) > 7:
        raise ValueError(f"target has {len(result)} evolutions, source cap is 7")
    return result


def range_name(value: int, names: list[str]) -> str:
    values = {names[0]: 0}
    for i, name in enumerate(names[1:-1], 1):
        values[name] = 1 << (i - 1)
    values[names[-1]] = 0x7FFF
    for name, encoded in values.items():
        if encoded == value:
            return name
    raise ValueError(f"move range value {value} has no generated constant")


def decode_move_text(target_fs: Path, bank_index: int, key: int, stem: str) -> list[dict]:
    """Decode one English target text bank with the repository's msgenc tool."""
    work = Path("build/renegade_move_text")
    work.mkdir(parents=True, exist_ok=True)
    binary = work / f"{stem}.bin"
    output = work / f"{stem}.json"
    bank = narc_members(target_fs / "msgdata/pl_msg.narc")[bank_index]
    binary.write_bytes(bank)
    subprocess.run([
        "build/tools/msgenc/msgenc", "-d", "--json", "-c", "tools/msgenc/charmap.txt",
        "-k", str(key), str(output), str(binary),
    ], check=True, stdout=subprocess.DEVNULL)
    messages = json.loads(output.read_text(encoding="utf-8"))["messages"]
    return [row["en_US"] for row in messages]


def decode_move(record: bytes, tables: dict[str, list[str]]) -> dict:
    if len(record) != 16:
        raise ValueError(f"expected 16-byte move table record, got {len(record)}")
    def enum(key: str, value: int) -> str:
        names = tables[key]
        if value >= len(names):
            raise ValueError(f"{key} value {value} has no generated constant")
        return names[value]
    effect = struct.unpack_from("<H", record, 0)[0]
    range_id = struct.unpack_from("<H", record, 8)[0]
    flags_mask = record[11]
    flags = [name for bit, name in enumerate(tables["move_flags"]) if flags_mask & (1 << bit)]
    if flags_mask >> len(tables["move_flags"]):
        raise ValueError(f"unmapped move flag bits: 0x{flags_mask:02x}")
    return {
        "class": enum("move_classes", record[2]),
        "type": enum("pokemon_types", record[4]),
        "power": record[3],
        "accuracy": record[5],
        "pp": record[6],
        "effect": {"type": enum("move_battle_effects", effect), "chance": record[7]},
        "range": range_name(range_id, tables["move_ranges"]),
        "priority": struct.unpack_from("<b", record, 10)[0],
        "flags": flags,
        "contest": {"effect": enum("move_contest_effects", record[12]), "type": enum("pokemon_contest_types", record[13])},
    }


def replace_scalar(text: str, key: str, value) -> str:
    encoded = json.dumps(value, ensure_ascii=False)
    text, count = re.subn(r'("' + re.escape(key) + r'"\s*:\s*)(?:"(?:[^"\\]|\\.)*"|-?\d+)', lambda m: m.group(1) + encoded, text, count=1)
    if count != 1:
        raise ValueError(f"field {key!r} missing")
    return text


def update_records(paths: list[Path], records: list[dict], section: str, dry_run: bool) -> tuple[int, int]:
    if len(paths) != len(records):
        raise ValueError(f"source/target count mismatch: {len(paths)} != {len(records)}")
    changed, fields = 0, 0
    for path, target in zip(paths, records):
        original = path.read_text(encoding="utf-8")
        data = json.loads(original)
        text = original
        if section == "move_text":
            if data["name"] != target["name"]:
                text = replace_scalar(text, "name", target["name"]); fields += 1
            if data["description"] != target["description"]:
                text = replace_array(text, "description", target["description"]); fields += 1
        elif section == "learnset":
            current = data["learnset"]["by_level"]
            desired = target["by_level"]
            if current != desired:
                learnset_text = re.search(r'("learnset"\s*:\s*\{.*?"by_level"\s*:\s*\[)', text, re.S)
                if not learnset_text:
                    raise ValueError(f"by_level array missing: {path}")
                start = learnset_text.end() - 1
                depth = 1; pos = start + 1; in_string = escaped = False
                while pos < len(text) and depth:
                    c = text[pos]
                    if in_string:
                        if escaped: escaped = False
                        elif c == "\\": escaped = True
                        elif c == '"': in_string = False
                    elif c == '"': in_string = True
                    elif c == '[': depth += 1
                    elif c == ']': depth -= 1
                    pos += 1
                if depth: raise ValueError(f"unterminated by_level array: {path}")
                # Reuse the generic array writer with a temporary key-independent replacement.
                arr_indent = re.match(r"\s*", text[text.rfind("\n", 0, start) + 1:start]).group(0)
                item_indent = arr_indent + "        "
                encoded = "[\n" + ",\n".join(item_indent + json.dumps(row) for row in desired) + "\n" + arr_indent + "]"
                text = text[:start] + encoded + text[pos:]
                fields += 1
        elif section == "evolutions":
            if data["evolutions"] != target["evolutions"]:
                 # The evolution array is nested; use a parsed rewrite only for this top-level array.
                match = re.search(r'("evolutions"\s*:\s*\[)', text)
                if not match: raise ValueError(f"evolutions array missing: {path}")
                start = match.end(); depth = 1; pos = start; in_string = escaped = False
                while pos < len(text) and depth:
                    c = text[pos]
                    if in_string:
                        if escaped: escaped = False
                        elif c == "\\": escaped = True
                        elif c == '"': in_string = False
                    elif c == '"': in_string = True
                    elif c == '[': depth += 1
                    elif c == ']': depth -= 1
                    pos += 1
                if depth: raise ValueError(f"unterminated evolutions array: {path}")
                prefix = text[:match.start()]; indent = re.match(r"\s*", prefix[prefix.rfind("\n")+1:]).group(0)
                child_indent = indent + "    "
                encoded = "\n" + ",\n".join(child_indent + json.dumps(row, ensure_ascii=False) for row in target["evolutions"]) + ("\n" + indent if target["evolutions"] else "")
                text = text[:start] + encoded + text[pos - 1:]
                fields += 1
        else:
            for key, value in target.items():
                if key == "effect" or key == "contest":
                    if data[key] != value:
                        text = replace_object(text, key, value); fields += 1
                elif key == "flags":
                    if data[key] != value:
                        text = replace_array(text, key, value); fields += 1
                elif data[key] != value:
                    text = replace_scalar(text, key, value); fields += 1
        if text != original:
            changed += 1
            if not dry_run: path.write_text(text, encoding="utf-8")
    return changed, fields


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target_fs", type=Path, help="extracted official Renegade NitroFS root")
    parser.add_argument("--dry-run", action="store_true", help="compare without writing")
    parser.add_argument("--learnsets-only", action="store_true")
    parser.add_argument("--evolutions-only", action="store_true")
    parser.add_argument("--moves-only", action="store_true")
    args = parser.parse_args()
    only = [args.learnsets_only, args.evolutions_only, args.moves_only]
    if sum(only) > 1: parser.error("choose only one --*-only option")
    do_learnsets, do_evolutions, do_moves = (only if any(only) else (True, True, True))
    species = enum_names("species")
    moves = [name for name in enum_names("moves") if name.startswith("MOVE_")]
    items = enum_names("items")
    methods = enum_names("evolution_methods")
    species_records = species_paths()
    counters = {}
    if do_learnsets:
        records = [dict(by_level=decode_learnset(record, moves)) for record in narc_members(args.target_fs / "poketool/personal/wotbl.narc")]
        counters["learnsets"] = update_records(species_records, records, "learnset", args.dry_run)
    if do_evolutions:
        records = [dict(evolutions=decode_evolutions(record, methods, species, items, moves)) for record in narc_members(args.target_fs / "poketool/personal/evo.narc")]
        counters["evolutions"] = update_records(species_records, records, "evolutions", args.dry_run)
    if do_moves:
        tables = {name: enum_names(name) for name in ("pokemon_types", "move_battle_effects", "move_classes", "move_ranges", "move_flags", "move_contest_effects", "pokemon_contest_types")}
        records = [decode_move(record, tables) for record in narc_members(args.target_fs / "poketool/waza/pl_waza_tbl.narc")]
        paths = move_paths()
        if len(paths) != len(moves): raise ValueError(f"move source count {len(paths)} != enum count {len(moves)}")
        if len(records) < len(paths): raise ValueError("target move table is shorter than source move list")
        counters["moves"] = update_records(paths, records[:len(paths)], "move", args.dry_run)
        names = decode_move_text(args.target_fs, 647, 63689, "move_names")
        descriptions = decode_move_text(args.target_fs, 646, 27800, "move_descriptions")
        if len(names) != len(paths) or len(descriptions) != len(paths):
            raise ValueError(f"move text count mismatch: names={len(names)}, descriptions={len(descriptions)}, source={len(paths)}")
        text_records = [dict(name=name, description=description) for name, description in zip(names, descriptions)]
        counters["move_text"] = update_records(paths, text_records, "move_text", args.dry_run)
    print(json.dumps({"dry_run": args.dry_run, "counts_changed_records_and_fields": counters}, indent=2))


if __name__ == "__main__":
    main()
