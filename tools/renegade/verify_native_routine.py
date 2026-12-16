#!/usr/bin/env python3
"""Compare an ARM9 Thumb routine and its direct helpers with the reference."""
import argparse
import json
from pathlib import Path
import re

from audit_battle_literals import audit as audit_literals
from verify_engine_reconstruction import arm9_image, normalize_thumb_calls, thumb_call_targets


def verify(built, reference, clean, map_text, routine):
    symbols = {}
    for address, size, name in re.findall(
            r'^\s*([0-9a-fA-F]{8})\s+([0-9a-fA-F]{8})\s+\.text\s+(\w+)\s',
            map_text, re.MULTILINE):
        symbols[name] = (int(address, 16), int(size, 16))
    # The SDK marks the division entry as a label. Its object ends at the
    # next division entry in the linker map.
    div, _ = symbols["_s32_div_f"]
    next_div, _ = symbols["_u32_div_f"]
    symbols["_s32_div_f"] = (div, next_div - div)
    images = [arm9_image(path) for path in (built, reference, clean)]

    def read(image, address, size):
        base, data = image
        offset = address - base
        if size <= 0 or offset < 0 or offset + size > len(data):
            raise ValueError("Invalid ARM9 range")
        return data[offset:offset + size]

    address, size = symbols[routine]
    code = read(images[0], address, size)
    signature = normalize_thumb_calls(code[:32])
    normalized_reference = normalize_thumb_calls(images[1][1])
    matches = []
    pos = 0
    while (pos := normalized_reference.find(signature, pos)) >= 0:
        if pos % 2 == 0:
            matches.append(images[1][0] + pos)
        pos += 1
    if len(matches) != 1:
        raise ValueError(f"Expected one reference entry, got {len(matches)}")
    target = matches[0]
    target_code = read(images[1], target, size)
    clean_code = read(images[2], target, size)
    if normalize_thumb_calls(code) != normalize_thumb_calls(target_code):
        raise ValueError(f"{routine} instructions differ")
    if target_code != clean_code:
        raise ValueError(f"Reference {routine} differs from clean Platinum")
    calls = [dict(thumb_call_targets(body, start)) for body, start in
             ((code, address), (target_code, target), (clean_code, target))]
    if not calls[0].keys() == calls[1].keys() == calls[2].keys():
        raise ValueError("Call sites differ")
    if calls[1] != calls[2]:
        raise ValueError("Reference and clean call targets differ")
    by_address = {a: (name, n) for name, (a, n) in symbols.items() if n}
    helpers = {}
    for offset, dest in calls[0].items():
        if dest not in by_address:
            raise ValueError(f"Unknown build call at {offset:#x}")
        name, length = by_address[dest]
        reference_dest = calls[1][offset]
        if name in helpers:
            if helpers[name]["reference"] != hex(reference_dest):
                raise ValueError(f"Inconsistent target for {name}")
            continue
        a = read(images[0], dest, length)
        b = read(images[1], reference_dest, length)
        c = read(images[2], reference_dest, length)
        helpers[name] = {"build": hex(dest), "reference": hex(reference_dest), "bytes": length,
                         "reference_matches_clean": b == c, "byte_identical": a == b,
                         "build_matches_after_call_normalization":
                             normalize_thumb_calls(a) == normalize_thumb_calls(b)}
    if not all(h["reference_matches_clean"] for h in helpers.values()):
        raise ValueError("A direct reference helper differs from clean Platinum")
    rows = [{"symbol": name, "build": h["build"], "target": h["reference"],
             "bytes": h["bytes"], "comparison": "different_after_call_normalization"}
            for name, h in helpers.items() if not h["build_matches_after_call_normalization"]]
    literals = audit_literals(built, reference, clean, map_text,
                              {"build_reference_comparison": {"targets": rows}})
    for name, result in literals.items():
        helpers[name]["literal_audit"] = result
    return {"routine_bytes": size, "reference_entry": hex(target),
            "normalized_instruction_match": True, "reference_matches_clean": True,
            "call_sites": len(calls[0]), "helpers": helpers}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("built", "reference", "clean", "map"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--routine", required=True, help="Build linker-map symbol")
    args = parser.parse_args()
    print(json.dumps(verify(args.built, args.reference, args.clean, args.map.read_text(), args.routine), indent=2))


if __name__ == "__main__":
    main()
