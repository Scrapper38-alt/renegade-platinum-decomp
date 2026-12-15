#!/usr/bin/env python3
"""Verify the native data covering clean-to-target US ARM9 changes."""

import argparse
import json
from pathlib import Path
import subprocess

from audit_arm9_patch_inventory import patch_groups
from verify_engine_reconstruction import arm9_image
from verify_shiny_thumb import verify as verify_shiny


DATA_SYMBOLS = (
    "sMapHeaders", "sPokemonIconPaletteIndex", "sTMHMMoves",
    "sGameCornerPrizeData", "VeilstoneDeptStoreStock_3F_UP", "VeilstoneDeptStoreStock_3F_DOWN",
)


def unique_offset(image, payload):
    if not payload:
        raise ValueError("Empty symbol")
    offset = image.find(payload)
    if offset < 0 or image.find(payload, offset + 1) >= 0:
        raise ValueError("Target data is absent or ambiguous")
    return offset


def covers(group, spans):
    return any(start <= group[0] and group[-1] < end for start, end in spans)


def verify(clean, target, built, elf, nm):
    clean_base, clean_image = arm9_image(clean)
    target_base, target_image = arm9_image(target)
    built_base, built_image = arm9_image(built)
    if clean_base != target_base:
        raise ValueError("Clean and target ARM9 load addresses differ")
    symbols = subprocess.check_output([nm, "-S", str(elf)], text=True)
    rows = []
    spans = []
    for wanted in DATA_SYMBOLS:
        matches = []
        for line in symbols.splitlines():
            fields = line.split()
            if len(fields) == 4 and (fields[3] == wanted or fields[3].startswith(wanted + "$")):
                matches.append((int(fields[0], 16), int(fields[1], 16), fields[3]))
        if len(matches) != 1:
            raise ValueError(f"Missing or ambiguous build symbol {wanted}")
        address, size, name = matches[0]
        start = address - built_base
        if size <= 0 or start < 0 or start + size > len(built_image):
            raise ValueError(f"Symbol outside ARM9: {name}")
        offset = unique_offset(target_image, built_image[start:start + size])
        spans.append((offset, offset + size))
        rows.append({"symbol": name, "bytes": size, "build": hex(address),
                     "target": hex(target_base + offset)})

    groups = patch_groups(clean_image, target_image)
    data_groups = [group for group in groups if covers(group, spans)]
    remaining = [group for group in groups if not covers(group, spans)]
    # The sole remaining group is the shiny threshold instruction.
    if (len(remaining) != 1 or remaining[0] != [0x75e50]
            or clean_image[0x75e50:0x75e52] != bytes.fromhex("0828")
            or target_image[0x75e50:0x75e52] != bytes.fromhex("8028")):
        raise ValueError("Unaccounted ARM9 patch groups: " + str([hex(g[0]) for g in remaining]))
    shiny_cases = verify_shiny(target, built, elf, nm)
    return {"data_symbols": rows, "data_bytes_compared": sum(row["bytes"] for row in rows),
            "patch_groups": len(groups), "data_patch_groups": len(data_groups),
            "shiny_patch_groups": len(remaining), "shiny_xor_cases": shiny_cases,
            "unaccounted_patch_groups": 0,
            "scope": "Clean-to-target ARM9 changed groups. Data is matched in full by unique payload. "
                     "This does not establish equivalence of all compiled ARM9 code."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("clean", "target", "built", "elf"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    result = verify(args.clean, args.target, args.built, args.elf, args.nm)
    encoded = json.dumps(result, indent=2) + "\n"
    if args.output:
        args.output.write_text(encoded)
    else:
        print(encoded, end="")


if __name__ == "__main__":
    main()
