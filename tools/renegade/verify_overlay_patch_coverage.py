#!/usr/bin/env python3
"""Verify the identified US overlay patches against native build symbols."""

import argparse
import json
from pathlib import Path
import subprocess

from audit_changed_overlays import TYPE_COLUMNS, TYPE_POINTERS, audit
from audit_engine_patches import read_overlays
from verify_engine_reconstruction import (
    normalize_thumb_calls, pokedex_type_animations, table_pointer_offsets, thumb_call_targets,
    thumb_literal_load,
)


def verify(clean_path, target_path, build_path, elf, nm):
    clean, target, build = (read_overlays(path) for path in (clean_path, target_path, build_path))
    inventory = audit(clean, target)
    symbols = subprocess.check_output([nm, "-S", str(elf)], text=True)

    def symbol_record(name):
        rows = [line.split() for line in symbols.splitlines() if line.split()[-1:] == [name]]
        if len(rows) != 1 or len(rows[0]) != 4:
            raise ValueError(f"Missing or ambiguous symbol: {name}")
        return int(rows[0][0], 16) & ~1, int(rows[0][1], 16)

    def symbol(overlay, name):
        address, size = symbol_record(name)
        offset = address - build[overlay][0]
        data = build[overlay][3]
        if size <= 0 or offset < 0 or offset + size > len(data):
            raise ValueError(f"Symbol outside overlay {overlay}: {name}")
        return address, data[offset:offset + size]

    def require(condition, label):
        if not condition:
            raise ValueError(f"Overlay verification failed: {label}")

    palette = symbol(11, "sMovePaletteFairy")[1]
    require(palette == target[11][3][0x28c:0x2ac], "Fairy palette")

    chart = symbol(16, "sTypeMatchupMultipliers")[1]
    chart_address = symbol(16, "sTypeMatchupMultipliers")[0]
    target_chart = target[21][0] + 0x19200
    require(len(chart) == 990 and chart == target[21][3][0x19200:0x195de], "type chart")
    expected_columns = list(TYPE_COLUMNS)
    for data, address, label in ((build[16][3], chart_address, "build"),
                                 (target[16][3], target_chart, "target")):
        pointers = table_pointer_offsets(data, address)
        require([column for _, column in pointers] == expected_columns, label + " chart pointers")
    require([offset for offset, _ in table_pointer_offsets(target[16][3], target_chart)]
            == list(TYPE_POINTERS), "target pointer sites")
    require(symbol(16, "BattleControllerPlayer_CheckObedience")[1] == bytes.fromhex("00207047"),
            "obedience")
    animations = symbol(21, "PokedexGraphics_GetAnimIDfromType")[1]
    require(pokedex_type_animations(animations) == pokedex_type_animations(target[21][3][0xe400:0xe478]),
            "Pokédex type animations")

    sprite = symbol(73, "RowanIntro_LoadEeveeSprite")[1]
    cry = symbol(73, "RowanIntro_AnimateEevee")[1]
    require(thumb_literal_load(target[73][3], 0xe0c) == (1, 133)
            and sprite[0x10:0x12] == bytes.fromhex("8521"), "intro sprite")
    require(thumb_literal_load(target[73][3], 0x1572) == (0, 133)
            and cry[0x2e6:0x2e8] == bytes.fromhex("8520"), "intro cry")

    gts = symbol(94, "GTSSearchListing_DrawRequirementsInfo")[1]
    target_gts = target[94][3][0x3270:0x32e0]
    require(len(gts) == len(target_gts) and normalize_thumb_calls(gts) == normalize_thumb_calls(target_gts),
            "GTS requirements")
    require(bytes.fromhex("08200390281c311c") in gts, "GTS level arguments")
    gts_address = symbol(94, "GTSSearchListing_DrawRequirementsInfo")[0]
    build_calls = dict(thumb_call_targets(gts, gts_address))
    target_calls = dict(thumb_call_targets(target_gts, target[94][0] + 0x3270))
    expected_calls = {
        0x0e: ("Window_FillTilemap", False),
        0x22: ("GTSDeposit_DrawSpeciesText", True),
        0x3c: ("GTSDeposit_DrawGenderText", True),
        0x4a: ("GTS_FindLevelMessageIndex", True),
        0x64: ("GTSDeposit_DrawLevelText", True),
    }
    require(build_calls.keys() == target_calls.keys() == expected_calls.keys(), "GTS call positions")
    for offset, (name, internal) in expected_calls.items():
        address = symbol(94, name)[0] if internal else symbol_record(name)[0]
        expected = target[94][0] + address - build[94][0] if internal else address
        require(build_calls[offset] == address and target_calls[offset] == expected, "GTS call " + name)
    return {"changed_overlays": len(inventory["changed_payloads"]),
            "unchanged_overlay_payloads": inventory["unchanged_payloads"],
            "fairy_palette_bytes": len(palette), "type_chart_bytes": len(chart),
            "type_chart_pointer_sites_per_rom": len(TYPE_POINTERS), "pokedex_types": 18,
            "intro_species_arguments": 2, "gts_requirements_bytes": len(gts),
            "gts_requirements_call_targets": len(expected_calls),
            "gts_clean_to_target_layout_unexplained": len(inventory["changed_payloads"]["94"]["layout"]["unexplained"]),
            "scope": "Identified clean-to-target overlay patches and selected native counterparts. "
                     "Complete battle behavior and external GTS callees require separate checks."}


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
