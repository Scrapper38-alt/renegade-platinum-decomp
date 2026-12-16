#!/usr/bin/env python3
"""Compare pointer-free GBA migration tables in overlay 97 with the reference."""

import argparse
import json
from pathlib import Path
import re

from audit_engine_patches import read_overlays

TABLES = {
    "sGBAPokemonCartInfo": 240,
    "sGBACharToDSChars": 988,
    "sSavingOnGBAGameAndPlatinumMessageIDs": 24,
    "sMigrateFromGBAGameMessageIDs": 24,
    "sGBAHMMoves": 32,
    "sCannotMigrateMessageIDs": 32,
    "sInvalidGBAItems": 292,
    "sGBAToDSSpecies": 576,
}

ROUTINES = {
    "GetGBAPlayerTrainerId": 28,
    "GBADecryptBoxMon": 32,
    "GBAEncryptBoxMon": 32,
    "CalculateGBABoxMonChecksum": 134,
}


def table_symbols(map_text, expected=TABLES, section_kind="(?:rodata|data)"):
    """Read only the main-menu overlay, whose addresses overlap other overlays."""
    # The load address can change between builds.
    sections = re.split(r"(?m)^#>[0-9a-fA-F]{8}\s+SDK_OVERLAY\.main_menu\.START\s", map_text)
    if len(sections) != 2:
        raise ValueError("Missing or duplicate main-menu overlay")
    section = sections[1].split("SDK_OVERLAY.main_menu.END", 1)[0]
    found = {}
    for match in re.finditer(rf"(?m)^\s*([0-9a-fA-F]{{8}})\s+([0-9a-fA-F]{{8}})\s+\.{section_kind}\s+(\w+)\s", section):
        address, size, name = int(match[1], 16), int(match[2], 16), match[3]
        if name in expected:
            if name in found:
                raise ValueError("Duplicate table " + name)
            found[name] = (address, size)
    if set(found) != set(expected):
        raise ValueError("Missing tables: " + str(sorted(set(expected) - set(found))))
    return found


def verify(build_overlay, reference_overlay, clean_overlay, map_text):
    if reference_overlay[3] != clean_overlay[3]:
        raise ValueError("Reference overlay 97 differs from clean Platinum")
    symbols = table_symbols(map_text)
    base, _, _, data = build_overlay
    reference = reference_overlay[3]
    routines = table_symbols(map_text, ROUTINES, "text")
    results = {}
    for name, expected_size in (TABLES | ROUTINES).items():
        address, size = (symbols | routines)[name]
        offset = address - base
        if size != expected_size or offset < 0 or offset + size > len(data):
            raise ValueError("Invalid table bounds or size: " + name)
        payload = data[offset:offset + size]
        match = reference.find(payload)
        if match < 0 or reference.find(payload, match + 1) >= 0:
            raise ValueError("Missing or ambiguous reference table: " + name)
        results[name] = {"bytes": size, "reference_offset": hex(match)}
    return {
        "tables": {name: results[name] for name in TABLES},
        "routines": {name: results[name] for name in ROUTINES},
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "reference", "clean", "map"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    overlays = [read_overlays(path)[97] for path in (args.build, args.reference, args.clean)]
    print(json.dumps(verify(*overlays, args.map.read_text()), indent=2))


if __name__ == "__main__":
    main()
