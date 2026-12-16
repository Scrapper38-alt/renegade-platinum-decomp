#!/usr/bin/env python3
"""Verify the identified US overlay patches against native build symbols."""

import argparse
import json
from pathlib import Path
import struct
import subprocess

from audit_changed_overlays import TYPE_COLUMNS, TYPE_POINTERS, audit
from audit_engine_patches import read_overlays
from verify_engine_reconstruction import (
    arm9_image, normalize_thumb_calls, pokedex_type_animations, table_pointer_offsets, thumb_call_targets,
    thumb_literal_load, overlay_symbol_owners, require_overlay_symbols,
)


def verify(clean_path, target_path, build_path, elf, nm):
    clean, target, build = (read_overlays(path) for path in (clean_path, target_path, build_path))
    inventory = audit(clean, target)
    owners = overlay_symbol_owners(Path(str(elf) + ".xMAP").read_text())
    symbols = subprocess.check_output([nm, "-S", str(elf)], text=True)

    def symbol_record(name):
        rows = [line.split() for line in symbols.splitlines() if line.split()[-1:] == [name]]
        if len(rows) != 1 or len(rows[0]) != 4:
            raise ValueError(f"Missing or ambiguous symbol: {name}")
        return int(rows[0][0], 16) & ~1, int(rows[0][1], 16)

    def symbol(overlay, name):
        require_overlay_symbols(owners, (name,), overlay)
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
    # Compare the actual damage-type multiplier routine, including its division
    # implementation, after resolving the relocated chart and BLX targets.
    type_address, type_code = symbol(16, "BattleSystem_TypeMatchupMultiplier")
    target_type_offset = TYPE_POINTERS[-1] - 0x48
    target_type_address = target[16][0] + target_type_offset
    target_type = target[16][3][target_type_offset:target_type_offset + len(type_code)]
    require(len(type_code) == 0x4c and thumb_literal_load(type_code, 2) == (4, chart_address)
            and thumb_literal_load(target_type, 2) == (4, target_chart), "type multiplier chart")
    require(normalize_thumb_calls(type_code[:0x48]) == normalize_thumb_calls(target_type[:0x48]),
            "type multiplier instructions")
    type_calls = dict(thumb_call_targets(type_code[:0x48], type_address))
    target_type_calls = dict(thumb_call_targets(target_type[:0x48], target_type_address))
    require(type_calls.keys() == target_type_calls.keys() == {0x20, 0x34}
            and len(set(type_calls.values())) == len(set(target_type_calls.values())) == 1,
            "type multiplier division calls")
    division = next(iter(type_calls.values()))
    target_division = next(iter(target_type_calls.values()))
    def assembly_symbol(name):
        rows = [r.split() for r in symbols.splitlines() if r.split()[-1:] == [name]]
        require(len(rows) == 1, "assembly symbol " + name)
        return int(rows[0][0], 16)
    require(division == assembly_symbol("_s32_div_f"), "type multiplier division entry")
    division_size = assembly_symbol("_drdiv") - division
    build_base, build_arm9 = arm9_image(build_path)
    target_base, target_arm9 = arm9_image(target_path)
    a, b = division - build_base, target_division - target_base
    require(division_size > 0 and a >= 0 and b >= 0
            and a + division_size <= len(build_arm9) and b + division_size <= len(target_arm9)
            and build_arm9[a:a + division_size] == target_arm9[b:b + division_size],
            "type multiplier division implementation")
    chart_use_address, chart_use = symbol(16, "BattleSystem_ApplyTypeChart")
    chart_use_offset = chart_use_address - build[16][0]
    target_chart_use_address = target[16][0] + chart_use_offset
    target_chart_use = target[16][3][chart_use_offset:chart_use_offset + len(chart_use)]
    require(len(chart_use) == 0x32c and normalize_thumb_calls(chart_use[:0x324])
            == normalize_thumb_calls(target_chart_use[:0x324])
            and struct.unpack_from("<I", chart_use, 0x324)[0] == chart_address
            and struct.unpack_from("<I", target_chart_use, 0x324)[0] == target_chart
            and chart_use[0x328:] == target_chart_use[0x328:], "type chart application")
    chart_calls = dict(thumb_call_targets(chart_use[:0x324], chart_use_address))
    target_chart_calls = dict(thumb_call_targets(target_chart_use[:0x324], target_chart_use_address))
    require(chart_calls.keys() == target_chart_calls.keys() and len(chart_calls) == 26,
            "type chart application call sites")
    call_pairs = {}
    for offset, destination in chart_calls.items():
        other = target_chart_calls[offset]
        require(destination not in call_pairs or call_pairs[destination] == other,
                "type chart application call correspondence")
        call_pairs[destination] = other
    require(call_pairs.get(division) == target_division, "type chart application division")
    # Follow the application routine's direct battle helpers. Their own callees
    # are paired below, but are not recursively treated as verified bodies.
    helper_bytes = helper_calls = 0
    helper_names = ("BattleMon_Get", "BasicTypeMulApplies", "Battler_Ability", "Battler_IgnorableAbility",
                    "BattleSystem_Divide", "Battler_HeldItemEffect", "Battler_HeldItemPower",
                    "ApplyTypeMultiplier", "MoveIsOnDamagingTurn")
    nested_helper_names = ("Battler_HeldItem", "BattleSystem_GetItemData", "Battler_MonType")
    nested_pairs = dict(call_pairs)
    for name in helper_names + nested_helper_names:
        address, code = symbol(16, name)
        require(address in nested_pairs, "type helper target " + name)
        other_address = nested_pairs[address]
        offset = other_address - target[16][0]
        require(offset >= 0 and offset + len(code) <= len(target[16][3]), "type helper range " + name)
        left, right = bytearray(code), bytearray(target[16][3][offset:offset + len(code)])
        for i in range((-address) % 4, len(code) - 3, 4):
            p, q = struct.unpack_from("<I", left, i)[0], struct.unpack_from("<I", right, i)[0]
            if chart_address <= p <= chart_address + 2 and q == target_chart + p - chart_address:
                left[i:i + 4] = right[i:i + 4] = bytes(4)
        require(normalize_thumb_calls(left) == normalize_thumb_calls(right), "type helper code " + name)
        left_calls = dict(thumb_call_targets(left, address))
        right_calls = dict(thumb_call_targets(right, other_address))
        require(left_calls.keys() == right_calls.keys(), "type helper calls " + name)
        for pos, destination in left_calls.items():
            other = right_calls[pos]
            require(destination not in nested_pairs or nested_pairs[destination] == other,
                    "type helper call correspondence " + name)
            nested_pairs[destination] = other
        helper_bytes += len(code)
        helper_calls += len(left_calls)
    # These three reached helpers live in ARM9 rather than the battle overlay.
    arm9_helpers = ("ErrorHandling_AssertFail", "String_CopyChars", "MoveTable_CalcMaxPP")
    arm9_helper_bytes = 0
    for name in arm9_helpers:
        address, size = symbol_record(name)
        require(address in nested_pairs, "ARM9 type helper target " + name)
        other_address = nested_pairs[address]
        a, b = address - build_base, other_address - target_base
        require(size > 0 and a >= 0 and b >= 0 and a + size <= len(build_arm9)
                and b + size <= len(target_arm9), "ARM9 type helper range " + name)
        left, right = build_arm9[a:a + size], target_arm9[b:b + size]
        require(normalize_thumb_calls(left) == normalize_thumb_calls(right), "ARM9 type helper code " + name)
        left_calls = dict(thumb_call_targets(left, address))
        right_calls = dict(thumb_call_targets(right, other_address))
        require(left_calls.keys() == right_calls.keys(), "ARM9 type helper calls " + name)
        for pos, destination in left_calls.items():
            other = right_calls[pos]
            require(destination not in nested_pairs or nested_pairs[destination] == other,
                    "ARM9 type helper call correspondence " + name)
            nested_pairs[destination] = other
        arm9_helper_bytes += size
    obedience = symbol(16, "BattleControllerPlayer_CheckObedience")[1]
    target_obedience = target[16][3][0x12ffc:0x12ffc + len(obedience)]
    require(len(obedience) == 796 and normalize_thumb_calls(obedience) == normalize_thumb_calls(target_obedience)
            and obedience[0x94:0x96] == bytes.fromhex("0028"), "obedience")
    obedience_address = symbol_record("BattleControllerPlayer_CheckObedience")[0]
    obedience_calls = dict(thumb_call_targets(obedience, obedience_address))
    target_obedience_calls = dict(thumb_call_targets(target_obedience, target[16][0] + 0x12ffc))
    require(obedience_calls.keys() == target_obedience_calls.keys(), "obedience call sites")
    obedience_pairs = {}
    for pos, destination in obedience_calls.items():
        other = target_obedience_calls[pos]
        require(destination not in obedience_pairs or obedience_pairs[destination] == other,
                "obedience call correspondence")
        obedience_pairs[destination] = other
    damage_address, damage = symbol(16, "BattleSystem_CalcMoveDamage")
    require(damage_address in obedience_pairs, "obedience damage target")
    target_damage_address = obedience_pairs[damage_address]
    damage_offset = target_damage_address - target[16][0]
    require(damage_offset >= 0 and damage_offset + len(damage) <= len(target[16][3]), "damage range")
    left = bytearray(damage)
    right = bytearray(target[16][3][damage_offset:damage_offset + len(damage)])
    damage_tables = {}
    for name in ("sTypeBoostingItems", "sPunchingMoves", "sStatStageBoosts"):
        table_address, table = symbol(16, name)
        damage_tables[name] = (table_address, table)
    relocated_tables = {}
    for i in range((-damage_address) % 4, len(damage) - 3, 4):
        p, q = struct.unpack_from("<I", left, i)[0], struct.unpack_from("<I", right, i)[0]
        for name, (start, data) in damage_tables.items():
            if not start <= p < start + len(data):
                continue
            other_start = q - (p - start)
            other_offset = other_start - target[16][0]
            require(other_offset >= 0 and data == target[16][3][other_offset:other_offset + len(data)],
                    "damage table " + name)
            require(name not in relocated_tables or relocated_tables[name] == other_start,
                    "damage table correspondence " + name)
            relocated_tables[name] = other_start
            left[i:i + 4] = right[i:i + 4] = bytes(4)
            break
    require(relocated_tables.keys() == damage_tables.keys() and normalize_thumb_calls(left) == normalize_thumb_calls(right),
            "damage calculation instructions")
    damage_calls = dict(thumb_call_targets(left, damage_address))
    target_damage_calls = dict(thumb_call_targets(right, target_damage_address))
    require(damage_calls.keys() == target_damage_calls.keys(), "damage call sites")
    damage_pairs = dict(obedience_pairs)
    for pos, destination in damage_calls.items():
        other = target_damage_calls[pos]
        require(destination not in damage_pairs or damage_pairs[destination] == other, "damage call correspondence")
        damage_pairs[destination] = other
    damage_helpers = ("BattleSystem_GetBattleType", "BattleSystem_CountAliveBattlers", "BattleSystem_CountAbility",
                      "BattleSystem_AnyBattlersWithMoveEffect", "BattleContext_Get")
    damage_helper_bytes = 0
    for name in damage_helpers:
        address, code = symbol(16, name)
        require(address in damage_pairs, "damage helper target " + name)
        other_address = damage_pairs[address]
        offset = other_address - target[16][0]
        require(offset >= 0 and offset + len(code) <= len(target[16][3]), "damage helper range " + name)
        other_code = target[16][3][offset:offset + len(code)]
        require(normalize_thumb_calls(code) == normalize_thumb_calls(other_code), "damage helper code " + name)
        calls = dict(thumb_call_targets(code, address))
        other_calls = dict(thumb_call_targets(other_code, other_address))
        require(calls.keys() == other_calls.keys(), "damage helper calls " + name)
        for pos, destination in calls.items():
            other = other_calls[pos]
            require(destination not in damage_pairs or damage_pairs[destination] == other,
                    "damage helper call correspondence " + name)
            damage_pairs[destination] = other
        damage_helper_bytes += len(code)
    checked_damage_targets = {symbol_record(name)[0] for name in
                              helper_names + nested_helper_names + arm9_helpers + damage_helpers} | {division}
    require(set(damage_calls.values()) <= checked_damage_targets, "unverified direct damage helper")
    # Obedience also calls ARM9 and battle helpers. Check every direct target,
    # including the relocated Thumb callback used by GetBattlerType.
    obedience_helpers = ("TrainerInfo_BadgeCount", "FlagIndex", "BattleSystem_GetBattleType",
                         "BattleSystem_GetTrainerInfo", "BattleSystem_GetBattlerType", "BattleSystem_GetBattlerSide",
                         "BattleSystem_RandNext", "BattleSystem_Defender", "BattleSystem_CheckInvalidMoves",
                         "Battler_Ability", "BattleSystem_RandomOpponent", "Battler_CanPickCommand",
                         "BattleSystem_TrainerIsOT", "BattleSystem_CalcDamageVariance")
    obedience_helper_bytes = 0
    for name in obedience_helpers:
        address, size = symbol_record(name)
        require(address in obedience_pairs, "obedience helper target " + name)
        other_address = obedience_pairs[address]
        if name in ("TrainerInfo_BadgeCount", "FlagIndex"):
            a, b = address - build_base, other_address - target_base
            require(a >= 0 and b >= 0 and a + size <= len(build_arm9) and b + size <= len(target_arm9),
                    "obedience ARM9 range " + name)
            left, right = bytearray(build_arm9[a:a + size]), bytearray(target_arm9[b:b + size])
        else:
            a, b = address - build[16][0], other_address - target[16][0]
            require(a >= 0 and b >= 0 and a + size <= len(build[16][3]) and b + size <= len(target[16][3]),
                    "obedience overlay range " + name)
            left, right = bytearray(build[16][3][a:a + size]), bytearray(target[16][3][b:b + size])
        if name == "BattleSystem_GetBattlerType":
            p, q = struct.unpack_from("<I", left, 0xc)[0], struct.unpack_from("<I", right, 0xc)[0]
            thunk, thunk_size = symbol_record("BattlerData_GetBattlerType")
            require(p == thunk | 1 and q & 1 and thunk_size == 12, "battler type callback")
            a, b = thunk - build[16][0], (q & ~1) - target[16][0]
            require(a >= 0 and b >= 0 and build[16][3][a:a + thunk_size] == target[16][3][b:b + thunk_size],
                    "battler type callback code")
            left[0xc:0x10] = right[0xc:0x10] = bytes(4)
        require(normalize_thumb_calls(left) == normalize_thumb_calls(right), "obedience helper code " + name)
        calls = dict(thumb_call_targets(left, address))
        other_calls = dict(thumb_call_targets(right, other_address))
        require(calls.keys() == other_calls.keys(), "obedience helper calls " + name)
        for pos, destination in calls.items():
            other = other_calls[pos]
            require(destination not in damage_pairs or damage_pairs[destination] == other,
                    "obedience helper call correspondence " + name)
            damage_pairs[destination] = other
        obedience_helper_bytes += size
    require(set(obedience_calls.values()) <= {symbol_record(name)[0] for name in obedience_helpers}
            | {damage_address}, "unverified direct obedience helper")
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

    # Follow the changed screen's level lookup into its implementation and
    # both tables. The instructions match directly, while literal addresses
    # change with the overlay's link address.
    _, lookup = symbol(94, "GTS_FindLevelMessageIndex")
    target_lookup_offset = target_calls[0x4a] - target[94][0]
    target_lookup = target[94][3][target_lookup_offset:target_lookup_offset + len(lookup)]
    require(len(lookup) == 0x44 and lookup[:0x3c] == target_lookup[:0x3c], "GTS level lookup code")
    build_tables = struct.unpack_from("<II", lookup, 0x3c)
    target_tables = struct.unpack_from("<II", target_lookup, 0x3c)
    table_bytes = 0
    for build_pointer, target_pointer, name in zip(
            build_tables, target_tables, ("gtsLevelPreferenceMessages", "gtsLevelRangeMessages")):
        address, data = symbol(94, name)
        offset = target_pointer - target[94][0]
        require(build_pointer == address and offset >= 0
                and data == target[94][3][offset:offset + len(data)], "GTS level table " + name)
        table_bytes += len(data)

    draw_address, draw = symbol(94, "GTSDeposit_DrawLevelText")
    target_draw_offset = target_calls[0x64] - target[94][0]
    target_draw = target[94][3][target_draw_offset:target_draw_offset + len(draw)]
    require(len(draw) == 0x4c and normalize_thumb_calls(draw[:0x44])
            == normalize_thumb_calls(target_draw[:0x44]), "GTS level drawing code")
    require(struct.unpack_from("<II", draw, 0x44) == build_tables
            and struct.unpack_from("<II", target_draw, 0x44) == target_tables, "GTS drawing tables")
    draw_calls = dict(thumb_call_targets(draw, draw_address))
    target_draw_calls = dict(thumb_call_targets(target_draw, target_calls[0x64]))
    for offset, name in ((0x22, "MessageLoader_GetNewString"),
                         (0x36, "Window_DrawAlignedSystemText"), (0x3c, "String_Free")):
        address = symbol_record(name)[0]
        expected = target[94][0] + address - build[94][0] if name == "Window_DrawAlignedSystemText" else address
        require(draw_calls.get(offset) == address and target_draw_calls.get(offset) == expected,
                "GTS drawing call " + name)
    require(len(draw_calls) == len(target_draw_calls) == 3, "GTS drawing call count")

    # Check the other two text paths called by the changed requirements screen.
    for call_offset, name, code_size in ((0x22, "GTSDeposit_DrawSpeciesText", 0x32),
                                         (0x3c, "GTSDeposit_DrawGenderText", 0x64)):
        address, code = symbol(94, name)
        target_offset = target_calls[call_offset] - target[94][0]
        target_code = target[94][3][target_offset:target_offset + len(code)]
        require(normalize_thumb_calls(code[:code_size]) == normalize_thumb_calls(target_code[:code_size]),
                "GTS text code " + name)
        calls = dict(thumb_call_targets(code[:code_size], address))
        other_calls = dict(thumb_call_targets(target_code[:code_size], target_calls[call_offset]))
        require(calls.keys() == other_calls.keys(), "GTS text call positions " + name)
        for offset, destination in calls.items():
            if destination == symbol_record("Window_DrawAlignedSystemText")[0]:
                expected = target[94][0] + destination - build[94][0]
            elif destination == symbol_record("GTSDeposit_GetGenderTextColor")[0]:
                expected = target[94][0] + destination - build[94][0]
            else:
                expected = destination
            require(other_calls[offset] == expected, "GTS text call " + name)
        if name == "GTSDeposit_DrawGenderText":
            table_address, table = symbol(94, "gGTSGenderPreferenceMessages")
            build_ptr = struct.unpack_from("<I", code, 0x64)[0]
            target_ptr = struct.unpack_from("<I", target_code, 0x64)[0]
            offset = target_ptr - target[94][0]
            require(build_ptr == table_address and offset >= 0
                    and table == target[94][3][offset:offset + len(table)], "GTS gender text table")
    return {"changed_overlays": len(inventory["changed_payloads"]),
            "unchanged_overlay_payloads": inventory["unchanged_payloads"],
            "fairy_palette_bytes": len(palette), "type_chart_bytes": len(chart),
            "obedience_call_sites": len(obedience_calls), "damage_calculation_bytes": len(damage),
            "obedience_direct_targets": len(set(obedience_calls.values())),
            "obedience_helper_bytes": obedience_helper_bytes,
            "damage_call_sites": len(damage_calls),
            "damage_direct_targets": len(set(damage_calls.values())),
            "damage_additional_helpers": len(damage_helpers), "damage_additional_helper_bytes": damage_helper_bytes,
            "damage_table_bytes": sum(len(data) for _, data in damage_tables.values()),
            "type_multiplier_bytes": len(type_code), "type_multiplier_division_bytes": division_size,
            "type_chart_application_bytes": len(chart_use), "type_chart_application_calls": len(chart_calls),
            "type_chart_application_distinct_targets": len(call_pairs),
            "type_helper_count": len(helper_names), "type_helper_bytes": helper_bytes,
            "type_nested_helper_count": len(nested_helper_names),
            "type_arm9_helper_count": len(arm9_helpers), "type_arm9_helper_bytes": arm9_helper_bytes,
            "type_helper_call_sites": helper_calls,
            "type_chart_pointer_sites_per_rom": len(TYPE_POINTERS), "pokedex_types": 18,
            "intro_species_arguments": 2, "gts_requirements_bytes": len(gts),
            "gts_requirements_call_targets": len(expected_calls),
            "gts_level_lookup_code_bytes": len(lookup) - 8,
            "gts_level_table_bytes": table_bytes,
            "gts_level_draw_code_bytes": len(draw) - 8,
            "gts_level_draw_calls": len(draw_calls),
            "gts_species_gender_code_bytes": 0x32 + 0x64,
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
