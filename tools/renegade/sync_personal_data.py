#!/usr/bin/env python3
"""Import structured personal species fields from an extracted target ROM."""

from __future__ import annotations

import argparse
import json
import re
import struct
from pathlib import Path


def narc_members(path: Path) -> list[bytes]:
    blob = path.read_bytes()
    if blob[:4] != b"NARC":
        raise ValueError(f"not a NARC archive: {path}")
    declared, header, section_count = struct.unpack_from("<IHH", blob, 8)
    if declared != len(blob):
        raise ValueError(f"NARC size mismatch: {path}")
    cursor = header
    fat = fimg = None
    for _ in range(section_count):
        tag = blob[cursor:cursor + 4]
        size = struct.unpack_from("<I", blob, cursor + 4)[0]
        if size < 8 or cursor + size > len(blob):
            raise ValueError(f"invalid NARC section in {path}")
        if tag in (b"BTAF", b"FATB"):
            fat = blob[cursor + 8:cursor + size]
        elif tag in (b"GMIF", b"FIMG"):
            fimg = blob[cursor + 8:cursor + size]
        cursor += size
    if fat is None or fimg is None:
        raise ValueError(f"missing NARC allocation/image table: {path}")
    count = struct.unpack_from("<H", fat, 0)[0]
    records = []
    for i in range(count):
        start, end = struct.unpack_from("<II", fat, 4 + 8 * i)
        if start > end or end > len(fimg):
            raise ValueError(f"invalid NARC member {i}: {path}")
        records.append(fimg[start:end])
    return records


def enum_names(name: str) -> list[str]:
    return [line.strip() for line in (Path("generated") / f"{name}.txt").read_text().splitlines() if line.strip()]


def form_dirs() -> list[str]:
    source = Path("tools/dataproc/src/speciesproc.c").read_text()
    block = source.split("altFormsWithData[] = {", 1)[1].split("};", 1)[0]
    return re.findall(r'\{\s*"([^"]+)"\s*,\s*"ICON_', block)


def replace_object(text: str, key: str, values: dict[str, int | str]) -> str:
    match = re.search(r'("' + re.escape(key) + r'"\s*:\s*\{)', text)
    if not match:
        raise ValueError(f"object {key!r} not found")
    start = match.end()
    depth = 1
    pos = start
    in_string = escaped = False
    while pos < len(text) and depth:
        c = text[pos]
        if in_string:
            if escaped:
                escaped = False
            elif c == "\\":
                escaped = True
            elif c == '"':
                in_string = False
        elif c == '"':
            in_string = True
        elif c == "{":
            depth += 1
        elif c == "}":
            depth -= 1
        pos += 1
    if depth:
        raise ValueError(f"unterminated object {key!r}")
    body = text[start:pos - 1]
    for field, value in values.items():
        value_text = json.dumps(value, ensure_ascii=False)
        body, count = re.subn(r'(^\s*"' + re.escape(field) + r'"\s*:\s*)(?:"(?:[^"\\]|\\.)*"|-?\d+)',
                              lambda m: m.group(1) + value_text, body, count=1, flags=re.M)
        if count != 1:
            raise ValueError(f"field {key}.{field} not found exactly once")
    return text[:start] + body + text[pos - 1:]


def replace_array(text: str, key: str, values: list[str]) -> str:
    match = re.search(r'("' + re.escape(key) + r'"\s*:\s*\[)', text)
    if not match:
        raise ValueError(f"array {key!r} not found")
    start = match.end()
    depth = 1
    pos = start
    in_string = escaped = False
    while pos < len(text) and depth:
        c = text[pos]
        if in_string:
            if escaped:
                escaped = False
            elif c == "\\":
                escaped = True
            elif c == '"':
                in_string = False
        elif c == '"':
            in_string = True
        elif c == "[":
            depth += 1
        elif c == "]":
            depth -= 1
        pos += 1
    if depth:
        raise ValueError(f"unterminated array {key!r}")
    prefix = text[:start]
    line_start = prefix.rfind("\n") + 1
    key_indent = re.match(r"\s*", prefix[line_start:]).group(0)
    old = text[start:pos - 1]
    item_match = re.search(r"\n([ \t]+)\S", old)
    item_indent = item_match.group(1) if item_match else key_indent + "    "
    encoded = "\n" + "\n".join(item_indent + json.dumps(v) + ("," if i < len(values) - 1 else "")
                                   for i, v in enumerate(values)) + ("\n" + key_indent if values else "")
    return text[:start] + encoded + text[pos - 1:]


def personal_values(record: bytes, enums: dict[str, list[str]]) -> dict:
    if len(record) != 44:
        raise ValueError(f"expected 44-byte SpeciesData, found {len(record)}")
    def enum(group: str, value: int) -> str:
        names = enums[group]
        if value >= len(names):
            raise ValueError(f"{group} value {value} has no generated constant")
        return names[value]
    ev = struct.unpack_from("<H", record, 10)[0]
    mask = int.from_bytes(record[28:44], "little")
    tms = [f"TM{i + 1:02d}" for i in range(92)]
    hms = [f"HM{i + 1:02d}" for i in range(8)]
    by_tm = [name for i, name in enumerate(tms + hms) if mask & (1 << i)]
    if mask >> 100:
        raise ValueError("TM/HM compatibility uses unsupported mask bits above HM08")
    return {
        "base_stats": dict(zip(("hp", "attack", "defense", "speed", "special_attack", "special_defense"), record[0:6])),
        "types": [enum("pokemon_types", x) for x in record[6:8]],
        "catch_rate": record[8],
        "base_exp_reward": record[9],
        "ev_yields": dict(zip(("hp", "attack", "defense", "speed", "special_attack", "special_defense"),
                              ((ev >> shift) & 3 for shift in range(0, 12, 2)))),
        "held_items": {"common": enum("items", struct.unpack_from("<H", record, 12)[0]),
                       "rare": enum("items", struct.unpack_from("<H", record, 14)[0])},
        "base_friendship": record[18],
        "abilities": [enum("abilities", x) for x in record[22:24]],
        "by_tm": by_tm,
    }


def source_paths() -> list[Path]:
    species = [line.strip().removeprefix("SPECIES_").lower()
               for line in Path("generated/species.txt").read_text().splitlines() if line.strip()]
    paths = [Path("res/pokemon") / name / "data.json" for name in species]
    paths.extend(Path("res/pokemon") / f / "data.json" for f in form_dirs())
    return paths


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("reference_fs", type=Path, help="extracted official Renegade NitroFS root")
    ap.add_argument("--dry-run", action="store_true", help="report differences without writing JSON")
    ap.add_argument("--include-types", action="store_true", help="also import types (type ID 9 currently maps to TYPE_MYSTERY)")
    args = ap.parse_args()
    records = narc_members(args.reference_fs / "poketool/personal/pl_personal.narc")
    paths = source_paths()
    if len(paths) != len(records):
        raise SystemExit(f"species/form source count {len(paths)} != personal NARC count {len(records)}")
    enums = {name: enum_names(name) for name in ("pokemon_types", "abilities", "items")}
    changed_records = changed_fields = 0
    for path, record in zip(paths, records):
        values = personal_values(record, enums)
        data = json.loads(path.read_text(encoding="utf-8"))
        text = path.read_text(encoding="utf-8")
        selected = ["base_stats", "ev_yields", "held_items"]
        for key in selected:
            if data[key] != values[key]:
                text = replace_object(text, key, values[key])
                changed_fields += 1
        for key in ("catch_rate", "base_exp_reward", "base_friendship"):
            if data[key] != values[key]:
                text, count = re.subn(r'("' + key + r'"\s*:\s*)\d+', lambda m: m.group(1) + str(values[key]), text, count=1)
                if count != 1:
                    raise ValueError(f"field {key} not found in {path}")
                changed_fields += 1
        if data["abilities"] != values["abilities"]:
            text = replace_array(text, "abilities", values["abilities"])
            changed_fields += 1
        if data["learnset"]["by_tm"] != values["by_tm"]:
            text = replace_array(text, "by_tm", values["by_tm"])
            changed_fields += 1
        if args.include_types and data["types"] != values["types"]:
            text = replace_array(text, "types", values["types"])
            changed_fields += 1
        if text != path.read_text(encoding="utf-8"):
            changed_records += 1
            if not args.dry_run:
                path.write_text(text, encoding="utf-8")
    print(f"Records changed: {changed_records}/{len(records)}; fields changed: {changed_fields}; dry_run={args.dry_run}; types_imported={args.include_types}")


if __name__ == "__main__":
    main()
