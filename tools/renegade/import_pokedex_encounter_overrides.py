#!/usr/bin/env python3
"""Import target Pokédex location lists that differ from generated source data."""

from __future__ import annotations

import argparse
import hashlib
import json
import struct
from pathlib import Path

from narc_diff import parse_narc


def read_members(path: Path) -> tuple[bytes, dict[int, bytes]]:
    blob = path.read_bytes()
    parsed, invalid, issues = parse_narc(blob)
    if invalid:
        raise ValueError(f"{path}: invalid NARC member entries: {invalid[:3]}")
    if issues:
        raise ValueError(f"{path}: NARC container issues: {issues}")

    cursor = struct.unpack_from("<H", blob, 0x0C)[0]
    fat = None
    fimg = None
    section_count = struct.unpack_from("<H", blob, 0x0E)[0]
    for _ in range(section_count):
        tag = blob[cursor : cursor + 4]
        size = struct.unpack_from("<I", blob, cursor + 4)[0]
        if tag in (b"BTAF", b"FATB"):
            fat = blob[cursor + 8 : cursor + size]
        elif tag in (b"GMIF", b"FIMG"):
            fimg = blob[cursor + 8 : cursor + size]
        cursor += size

    if fat is None or fimg is None:
        raise ValueError(f"{path}: missing NARC FATB or FIMG section")

    member_count = struct.unpack_from("<H", fat, 0)[0]
    members = {}
    for index in range(member_count):
        start, end = struct.unpack_from("<II", fat, 4 + 8 * index)
        members[index] = fimg[start:end]
    if len(parsed) != len(members):
        raise ValueError(f"{path}: parser did not expose every archive member")
    return blob, members


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("reference", type=Path, help="target zukan_enc_platinum.narc")
    parser.add_argument("generated", type=Path, help="archive generated from native encounter sources")
    parser.add_argument("output", type=Path, help="JSON source file to write")
    args = parser.parse_args()

    reference_blob, reference_members = read_members(args.reference)
    _, generated_members = read_members(args.generated)
    overrides = {}
    generated_baseline_sha256 = hashlib.sha256(args.generated.read_bytes()).hexdigest()
    if args.output.exists():
        existing_data = json.loads(args.output.read_text(encoding="utf-8"))
        overrides = existing_data.get("members", {})
        generated_baseline_sha256 = existing_data.get("generated_narc_sha256", generated_baseline_sha256)

    for index, target in reference_members.items():
        if len(target) % 4:
            raise ValueError(f"target member {index} is not a sequence of 32-bit map IDs")
        if target != generated_members.get(index):
            overrides[str(index)] = [struct.unpack_from("<I", target, offset)[0] for offset in range(0, len(target), 4)]
        elif str(index) in overrides:
            prior_values = overrides[str(index)]
            prior_data = b"".join(struct.pack("<I", value) for value in prior_values)
            if prior_data != target:
                overrides.pop(str(index))

    result = {
        "format": "zukan_enc_platinum_u32_map_ids_v1",
        "reference_narc_sha256": hashlib.sha256(reference_blob).hexdigest(),
        "generated_narc_sha256": generated_baseline_sha256,
        "members": overrides,
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    print(f"wrote {len(overrides)} member overrides to {args.output}")


if __name__ == "__main__":
    main()
