#!/usr/bin/env python3
"""Check reconstructed engine patch sites against the US v1.3.0 reference."""

import argparse
import json
from pathlib import Path
import re
import struct
import subprocess

from audit_engine_patches import read_overlays


def normalize_thumb_calls(code):
    """Mask Thumb call displacements while retaining instruction boundaries."""
    result = bytearray(code)
    pos = 0
    while pos + 4 <= len(result):
        first, second = struct.unpack_from("<HH", result, pos)
        if first & 0xF800 == 0xF000 and second & 0xF800 in (0xF800, 0xE800):
            struct.pack_into("<HH", result, pos, 0xF000, second & 0xF800)
            pos += 4
        else:
            pos += 2
    return bytes(result)


def match_relocated_thumb(left, right, offset, left_overlay, right_overlay):
    """Compare calls and aligned literal pointers within corresponding overlays."""
    if len(left) != len(right):
        return False
    a = bytearray(normalize_thumb_calls(left))
    b = bytearray(normalize_thumb_calls(right))
    left_base, left_size, _, _ = left_overlay
    right_base, right_size, _, _ = right_overlay
    for i in range((-offset) % 4, len(a) - 3, 4):
        x = struct.unpack_from("<I", a, i)[0]
        y = struct.unpack_from("<I", b, i)[0]
        if (left_base <= x < left_base + left_size
                and right_base <= y < right_base + right_size
                and x - left_base == y - right_base):
            b[i:i + 4] = a[i:i + 4]
    return a == b



def overlay_symbol_owners(map_text):
    """Read symbol ownership from the link map, where overlay addresses overlap."""
    owner = None
    owners = {}
    for line in map_text.splitlines():
        overlay = re.search(r"#>([0-9a-fA-F]{8})\s+SDK_OVERLAY\.\w+\.ID\s", line)
        if overlay:
            owner = int(overlay[1], 16)
        symbol = re.match(r"\s*[0-9a-fA-F]{8}\s+[0-9a-fA-F]{8}\s+\.\w+\s+(\w+)\s", line)
        if symbol:
            owners.setdefault(symbol[1], set()).add(owner)
    return owners


def require_overlay_symbols(owners, names, overlay):
    for name in names:
        if overlay not in owners.get(name, set()):
            raise ValueError(f"{name} does not belong to overlay {overlay}")

def thumb_call_targets(code, base):
    """Return instruction offsets and destinations for Thumb BL/BLX."""
    pos = 0
    while pos + 4 <= len(code):
        first, second = struct.unpack_from("<HH", code, pos)
        if first & 0xF800 == 0xF000 and second & 0xF800 in (0xF800, 0xE800):
            delta = ((first & 0x7FF) << 12) | ((second & 0x7FF) << 1)
            if delta & 0x400000:
                delta -= 0x800000
            destination = base + pos + 4 + delta
            if second & 0xF800 == 0xE800:
                destination &= ~3
            yield pos, destination
            pos += 4
        else:
            pos += 2


def thumb_literal_load(image, offset):
    """Return the destination register and value of a Thumb PC-relative load."""
    instruction = struct.unpack_from("<H", image, offset)[0]
    if instruction & 0xf800 != 0x4800:
        raise ValueError("Expected Thumb literal load")
    literal = ((offset + 4) & ~3) + (instruction & 0xff) * 4
    return (instruction >> 8) & 7, struct.unpack_from("<I", image, literal)[0]


def normalize_arm_calls(code):
    """Mask ARM BL displacements, retaining the condition and link bits."""
    if len(code) % 4:
        raise ValueError("ARM code must contain whole words")
    result = bytearray(code)
    for pos in range(0, len(result), 4):
        instruction = struct.unpack_from("<I", result, pos)[0]
        if instruction & 0x0F000000 == 0x0B000000 and instruction >> 28 != 0xF:
            struct.pack_into("<I", result, pos, instruction & 0xFF000000)
    return bytes(result)


def table_pointer_offsets(data, address):
    """Find aligned literal pointers to the three columns of a byte table."""
    return [(offset, value - address)
            for offset in range(0, len(data) - 3, 4)
            for (value,) in [struct.unpack_from("<I", data, offset)]
            if address <= value <= address + 2]


def arm9_image(path):
    rom = path.read_bytes()
    offset, _, base, size = struct.unpack_from("<4I", rom, 0x20)
    return base, rom[offset:offset + size]


def pokedex_type_animations(code):
    """Decode the compiler's Thumb switch and its immediate return values."""
    # The conditional branch displacement may differ between builds.
    if code[:2] != bytes.fromhex("1128") or code[4:8] != bytes.fromhex("01187944"):
        raise ValueError("Unexpected Pokédex animation switch")
    load = struct.unpack_from("<H", code, 8)[0]
    if load & 0xF83F != 0x8809:
        raise ValueError("Unexpected Pokédex animation table load")
    table = 0xA + ((load >> 6) & 31) * 2
    jump = next((pos for pos in (0xA, 0xE) if code[pos:pos + 2] == bytes.fromhex("8f44")), None)
    if jump is None:
        raise ValueError("Unexpected Pokédex animation jump")
    result = []
    for type_id in range(18):
        displacement = struct.unpack_from("<H", code, table + type_id * 2)[0]
        dest = jump + 4 + displacement
        instruction = struct.unpack_from("<H", code, dest)[0]
        if instruction & 0xFF00 != 0x2000 or code[dest + 2:dest + 4] != bytes.fromhex("7047"):
            raise ValueError("Unexpected Pokédex animation return")
        result.append(instruction & 0xFF)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path)
    parser.add_argument("rebuilt", type=Path)
    parser.add_argument("elf", type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    parser.add_argument("--output", type=Path)
    parser.add_argument("--map", type=Path, help="Link map, defaults to ELF.xMAP")
    args = parser.parse_args()
    target = read_overlays(args.target)
    rebuilt = read_overlays(args.rebuilt)
    arm9_base, arm9 = arm9_image(args.rebuilt)
    target_arm9_base, target_arm9 = arm9_image(args.target)
    map_path = args.map or Path(str(args.elf) + ".xMAP")
    owners = overlay_symbol_owners(map_path.read_text())
    symbols = subprocess.check_output([args.nm, "-S", "-a", str(args.elf)], text=True)

    def symbol(name):
        match = re.search(r"^([0-9a-fA-F]+)\s+([0-9a-fA-F]+)\s+\w\s+" + name + r"$", symbols, re.M)
        if not match:
            raise ValueError(f"Missing ELF symbol {name}")
        return int(match[1], 16) & ~1, int(match[2], 16)

    def function(overlay, name):
        if overlay not in owners.get(name, set()):
            raise ValueError(f"{name} does not belong to overlay {overlay}")
        address, size = symbol(name)
        if overlay is None:
            base, data = arm9_base, arm9
        else:
            base, _, _, data = rebuilt[overlay]
        offset = (address & ~1) - base
        if offset < 0 or offset + size > len(data):
            raise ValueError(f"Symbol outside overlay {overlay}: {name}")
        return data[offset:offset + size]

    move_tester = function(43, "sMoveTesterTypeChart")
    hall_grid = function(104, "sBattleHallAppGridOrder")
    pokedex_animations = function(21, "PokedexGraphics_GetAnimIDfromType")
    tv_groups = function(None, "TVSegment_LoadMessage_DiscoveringGroups")
    shiny = function(None, "Pokemon_IsPersonalityShiny")
    rng_init = function(None, "InitRNG")
    target_rng_init = target_arm9[0x1028:0x106c]
    target_tv_groups = target_arm9[0x6e870:0x6e924]
    conversion = function(16, "BtlCmd_TryConversion")
    target_conversion = target[16][3][0x844c:0x85c8]
    hidden_power_battle = function(16, "BtlCmd_CalcHiddenPowerParams")
    hidden_power_field = function(5, "CalcHiddenPowerTypeAndPower")
    ai_move_type = function(14, "TrainerAI_MoveType")
    ai_damage = function(14, "TrainerAI_CalcDamage")
    palette = function(11, "sMovePaletteFairy")
    obedience = function(16, "BattleControllerPlayer_CheckObedience")
    obedience_reference = target[16][3][0x12ffc:0x12ffc + len(obedience)]
    obedience_address = symbol("BattleControllerPlayer_CheckObedience")[0] & ~1
    obedience_calls = dict(thumb_call_targets(obedience, obedience_address))
    obedience_target_calls = dict(thumb_call_targets(obedience_reference, target[16][0] + 0x12ffc))
    obedience_pairs = set(zip(obedience_calls.values(), obedience_target_calls.values()))
    obedience_call_mapping = len({a for a, _ in obedience_pairs}) == len(obedience_pairs)
    badge_count = function(None, "TrainerInfo_BadgeCount")
    sprite = function(73, "RowanIntro_LoadEeveeSprite")
    cry = function(73, "RowanIntro_AnimateEevee")
    gts = function(94, "GTSSearchListing_DrawRequirementsInfo")
    target_gts = target[94][3][0x3270:0x32e0]
    type_table = function(16, "sTypeMatchupMultipliers")
    target_type_offset = 0x19200
    target_type_address = target[21][0] + target_type_offset
    rebuilt_type_address = symbol("sTypeMatchupMultipliers")[0]
    target_type_pointers = table_pointer_offsets(target[16][3], target_type_address)
    rebuilt_type_pointers = table_pointer_offsets(rebuilt[16][3], rebuilt_type_address)
    level_arguments = bytes.fromhex("08200390281c311c")
    # Overlay 6 offsets in the US Complete reference. These routines cover
    # encounter selection and generation. Relative call targets are masked.
    encounter_routines = {
        "ShouldGetRandomEncounter": (0x3688, 172),
        "CheckEncounterRateSuccess": (0x379c, 40),
        "WildEncounters_TryWildEncounter": (0x2c1c, 782),
        "TryGenerateWildMon": (0x3c84, 358),
        "InitEncounterFieldParams": (0x44f4, 118),
        "GetGrassEncounterRate": (0x400c, 10),
    }
    checks = {
        "battle_type_table_all_330_entries": (
            len(type_table) == 990
            and type_table == target[21][3][target_type_offset:target_type_offset + 990]
        ),
        "target_battle_type_table_ten_pointer_sites": (
            target_type_pointers == list(zip(
                (0x19e60, 0x19e64, 0x1a18c, 0x1a2b4, 0x1a300,
                 0x1a304, 0x1a780, 0x1a784, 0x1a788, 0x1a7d4),
                (1, 2, 0, 0, 1, 2, 0, 1, 2, 0)))
        ),
        "rebuilt_battle_type_table_ten_pointer_columns": (
            [column for _, column in rebuilt_type_pointers]
            == [column for _, column in target_type_pointers]
        ),
        # The final literal points into gSystem and relocates with the data.
        "rng_init_except_relocated_system_literal": (
            len(rng_init) == len(target_rng_init) == 68
            and normalize_thumb_calls(rng_init[:-4]) == normalize_thumb_calls(target_rng_init[:-4])
            and struct.unpack_from("<I", rng_init, 64)[0] == symbol("gSystem")[0]
            and struct.unpack_from("<I", target_rng_init, 64)[0] == 0x021bf67c
        ),
        "trainer_ai_move_type_except_call_offsets": (
            len(ai_move_type) == 376
            and match_relocated_thumb(ai_move_type, target[14][3][0x365c:0x365c + 376],
                                      0x365c, rebuilt[14], target[14])
        ),
        "trainer_ai_damage_except_relocations": (
            len(ai_damage) == 1016
            and match_relocated_thumb(ai_damage, target[14][3][0x3264:0x3264 + 1016],
                                      0x3264, rebuilt[14], target[14])
        ),
        "hidden_power_battle_except_call_offsets": (
            len(hidden_power_battle) == 236
            and normalize_thumb_calls(hidden_power_battle)
            == normalize_thumb_calls(target[16][3][0xa93c:0xa93c + 236])
        ),
        "hidden_power_field_except_call_offsets": (
            len(hidden_power_field) == 234
            and normalize_thumb_calls(hidden_power_field)
            == normalize_thumb_calls(target[5][3][0x2634c:0x2634c + 234])
        ),
        "shiny_threshold_128": (
            bytes.fromhex("802801d2") in shiny
            and target_arm9[0x75e50:0x75e54] == bytes.fromhex("802801d2")
        ),
        "pokedex_type_animation_18_types": (
            pokedex_type_animations(pokedex_animations)
            == pokedex_type_animations(target[21][3][0xe400:0xe478])
        ),
        "tv_group_type_skips_9": all(
            bytes.fromhex("112c01d3") in code and bytes.fromhex("092c00db641c") in code
            for code in (tv_groups, target_tv_groups)
        ),
        "battle_hall_grid_20_bytes": hall_grid == target[104][3][0x13564:0x13578],
        "conversion_instructions_except_call_offsets": (
            len(conversion) == len(target_conversion)
            and normalize_thumb_calls(conversion) == normalize_thumb_calls(target_conversion)
            and target_conversion.count(bytes.fromhex("092d")) == 2
        ),
        "move_tester_chart_324_bytes": move_tester == target[43][3][0x8f0:0xa34],
        "fairy_move_palette_32_bytes": palette == target[11][3][0x28c:0x2ac],
        "target_obedience_badge_count_returns_success": (
            dict(thumb_call_targets(target[16][3][0x1308c:0x13090], target[16][0] + 0x1308c)).get(0)
            == target_arm9_base + 0x25f58
            and target[16][3][0x13090:0x1309a] == bytes.fromhex("0028 02db 0cb0 0020 f8bd")
            and badge_count == target_arm9[0x25f58:0x25f72]
            and badge_count == bytes.fromhex(
                "837e0022002b06d00120191c014200d0521c5b08f9d1101c7047")
        ),
        "rebuilt_obedience_full_routine": (
            len(obedience) == len(obedience_reference) == 796
            and normalize_thumb_calls(obedience) == normalize_thumb_calls(obedience_reference)
            and obedience[0x94:0x96] == bytes.fromhex("0028")
            and obedience_calls.keys() == obedience_target_calls.keys()
            and obedience_call_mapping
            and obedience_calls.get(0x90) == (symbol("TrainerInfo_BadgeCount")[0] & ~1)
            and obedience_target_calls.get(0x90) == target_arm9_base + 0x25f58
        ),
        "target_intro_eevee_literals": all(target[73][3][o:o + 4] == bytes.fromhex("85000000")
                                          for o in (0xf54, 0x1588)),
        "rebuilt_intro_eevee_sprite_immediate": bytes.fromhex("8521") in sprite[:64],
        "rebuilt_intro_eevee_cry_immediate": bytes.fromhex("8520") in cry,
        "intro_sprite_species_argument": (
            thumb_literal_load(target[73][3], 0xe0c) == (1, 133)
            and sprite[0x10:0x12] == bytes.fromhex("8521")
            and 0 in dict(thumb_call_targets(sprite[0x14:0x18], symbol("RowanIntro_LoadEeveeSprite")[0] + 0x14))
            and 0 in dict(thumb_call_targets(target[73][3][0xe14:0xe18], target[73][0] + 0xe14))
        ),
        "intro_cry_species_argument": (
            thumb_literal_load(target[73][3], 0x1572) == (0, 133)
            and cry[0x2e6:0x2e8] == bytes.fromhex("8520")
            and 0 in dict(thumb_call_targets(cry[0x2ea:0x2ee], symbol("RowanIntro_AnimateEevee")[0] + 0x2ea))
            and 0 in dict(thumb_call_targets(target[73][3][0x1576:0x157a], target[73][0] + 0x1576))
        ),
        "target_gts_level_arguments": level_arguments in target_gts,
        "rebuilt_gts_level_arguments": level_arguments in gts,
        "gts_requirements_instructions_except_call_offsets": (
            len(gts) == len(target_gts)
            and normalize_thumb_calls(gts) == normalize_thumb_calls(target_gts)
        ),
    }
    # Resolve each call in the GTS requirements routine. The overlay has a
    # different load address in the reconstruction.
    gts_address = symbol("GTSSearchListing_DrawRequirementsInfo")[0]
    gts_calls = dict(thumb_call_targets(gts, gts_address))
    target_gts_calls = dict(thumb_call_targets(target_gts, target[94][0] + 0x3270))
    gts_call_symbols = {
        0x0e: ("Window_FillTilemap", False),
        0x22: ("GTSDeposit_DrawSpeciesText", True),
        0x3c: ("GTSDeposit_DrawGenderText", True),
        0x4a: ("GTS_FindLevelMessageIndex", True),
        0x64: ("GTSDeposit_DrawLevelText", True),
    }
    gts_edges_match = set(gts_calls) == set(target_gts_calls) == set(gts_call_symbols)
    for offset, (name, in_overlay) in gts_call_symbols.items():
        address = symbol(name)[0]
        expected = (target[94][0] + address - rebuilt[94][0]) if in_overlay else address
        gts_edges_match &= gts_calls.get(offset) == address and target_gts_calls.get(offset) == expected
    checks["gts_requirements_all_five_call_targets"] = gts_edges_match
    for name, (offset, size) in encounter_routines.items():
        code = function(6, name)
        reference = target[6][3][offset:offset + size]
        checks[f"encounter_{name}_except_call_offsets"] = (
            len(code) == size and len(reference) == size
            and normalize_thumb_calls(code) == normalize_thumb_calls(reference)
        )
    known_destinations = {symbol(name)[0]: target[6][0] + offset
                          for name, (offset, _) in encounter_routines.items()}
    checked_edges = 0
    edges_match = True
    for name, (offset, size) in encounter_routines.items():
        code = function(6, name)
        reference = target[6][3][offset:offset + size]
        rebuilt_calls = dict(thumb_call_targets(code, symbol(name)[0]))
        reference_calls = dict(thumb_call_targets(reference, target[6][0] + offset))
        for position, destination in rebuilt_calls.items():
            if destination in known_destinations:
                checked_edges += 1
                edges_match &= reference_calls.get(position) == known_destinations[destination]
    checks["encounter_calls_between_known_routines"] = checked_edges >= 3 and edges_match
    # ARM9 trainer detection and approach tasks in the US Complete reference.
    # Offsets are relative to the reference ARM9 load address.
    trainer_routines = {
        "FieldSystem_CheckForTrainersWantingBattle": (0x67a84, 292),
        "FindUndefeatedTrainerInSight": (0x67ba8, 126),
        "GetTrainerDistToPlayer": (0x67c80, 216),
        "SysTask_ApproachingTrainer": (0x6806c, 28),
        "ApproachingTrainerTask_UnpauseMovement": (0x68088, 28),
        "ApproachingTrainerTask_TryFaceDirection": (0x680a4, 44),
        "ApproachingTrainerTask_CheckRevealOrFaceDirection": (0x680d0, 70),
        "ApproachingTrainerTask_FaceDirection": (0x68118, 56),
        "ApproachingTrainerTask_WaitFaceDirection": (0x68150, 26),
        "ApproachingTrainerTask_Unk_05": (0x6816c, 26),
        "ApproachingTrainerTask_Unk_06": (0x68188, 28),
        "ApproachingTrainerTask_RevealTrainer": (0x681a4, 20),
        "ApproachingTrainerTask_WaitRevealTrainer": (0x681b8, 22),
        "ApproachingTrainerTask_DelayCheckNextToPlayer": (0x681d0, 22),
        "ApproachingTrainerTask_CheckNextToPlayer": (0x681e8, 22),
        "ApproachingTrainerTask_StepTowardsPlayer": (0x68200, 38),
        "ApproachingTrainerTask_WaitStepTowardsPlayer": (0x68228, 32),
        "ApproachingTrainerTask_DelayNextToPlayer": (0x68248, 26),
        "ApproachingTrainerTask_TryPlayerFaceTrainer": (0x68264, 124),
        "ApproachingTrainerTask_WaitPlayerFaceTrainer": (0x682e0, 38),
        "ApproachingTrainerTask_SwitchMovementTypeNone": (0x68308, 50),
        "ApproachingTrainerTask_Done": (0x6833c, 8),
    }
    trainer_destinations = {symbol(name)[0]: target_arm9_base + offset
                            for name, (offset, _) in trainer_routines.items()}
    trainer_edges = 0
    trainer_edges_match = True
    for name, (offset, size) in trainer_routines.items():
        code = function(None, name)
        reference = target_arm9[offset:offset + size]
        if name == "SysTask_ApproachingTrainer":
            # The final literal points to the relocated task function table.
            matches = (len(code) == size
                       and normalize_thumb_calls(code[:-4]) == normalize_thumb_calls(reference[:-4])
                       and struct.unpack_from("<I", code, size - 4)[0] == symbol("sApproachingTrainerTask")[0]
                       and struct.unpack_from("<I", reference, size - 4)[0] == target_arm9_base + 0xef6d0)
        else:
            matches = len(code) == size and normalize_thumb_calls(code) == normalize_thumb_calls(reference)
        checks[f"trainer_{name}_except_call_offsets"] = matches
        rebuilt_calls = dict(thumb_call_targets(code, symbol(name)[0]))
        reference_calls = dict(thumb_call_targets(reference, target_arm9_base + offset))
        for position, destination in rebuilt_calls.items():
            if destination in trainer_destinations:
                trainer_edges += 1
                trainer_edges_match &= reference_calls.get(position) == trainer_destinations[destination]
    checks["trainer_calls_between_known_routines"] = trainer_edges >= 2 and trainer_edges_match
    table_name = "sApproachingTrainerTask"
    rebuilt_table = function(None, table_name)
    reference_table = target_arm9[0xef6d0:0xef6d0 + len(rebuilt_table)]
    expected_tasks = [name for name in trainer_routines if name.startswith("ApproachingTrainerTask_")]
    checks["trainer_approach_task_table_targets"] = (
        len(rebuilt_table) == len(reference_table) == 4 * len(expected_tasks)
        and all(
            struct.unpack_from("<I", rebuilt_table, index * 4)[0] == (symbol(name)[0] | 1)
            and struct.unpack_from("<I", reference_table, index * 4)[0]
            == ((target_arm9_base + trainer_routines[name][0]) | 1)
            for index, name in enumerate(expected_tasks)
        )
    )
    # The reference adds 0x550 directly, including for IDs beyond the
    # compiled trainer table. Check the complete routines and their callees.
    flag_routines_match = True
    for name, offset, flag_callee, reference_callee in (
            ("Script_IsTrainerDefeated", 0x3f2a0, "VarsFlags_CheckFlag", 0x20507f0),
            ("Script_SetTrainerDefeated", 0x3f2bc, "VarsFlags_SetFlag", 0x205081c),
            ("Script_ClearTrainerDefeated", 0x3f2d8, "VarsFlags_ClearFlag", 0x2050844)):
        address, size = symbol(name)
        code = function(None, name)
        reference = target_arm9[offset:offset + size]
        calls = list(thumb_call_targets(code, address))
        target_calls = list(thumb_call_targets(reference, target_arm9_base + offset))
        flag_routines_match &= (
            size == 26 and normalize_thumb_calls(code) == normalize_thumb_calls(reference)
            and bytes.fromhex("552109016118") in code
            and calls == [(6, symbol("SaveData_GetVarsFlags")[0] & ~1),
                          (20, symbol(flag_callee)[0] & ~1)]
            and target_calls == [(6, 0x20507e4), (20, reference_callee)]
        )
    checks["trainer_defeat_flag_id_base"] = flag_routines_match
    # The Hearthome trainer approach uses the shared single-battle script.
    # Verify the full routine, its calls and the script ID loaded from the pool.
    hearthome = function(8, "HearthomeGym_CheckIfPlayerSeesTrainer")[:186]
    hearthome_reference = target[8][3][0x2bbc:0x2bbc + len(hearthome)]
    hearthome_calls = dict(thumb_call_targets(hearthome, symbol("HearthomeGym_CheckIfPlayerSeesTrainer")[0]))
    hearthome_reference_calls = dict(thumb_call_targets(hearthome_reference, target[8][0] + 0x2bbc))
    checks["hearthome_trainer_approach"] = (
        len(hearthome) == 186
        and normalize_thumb_calls(hearthome) == normalize_thumb_calls(hearthome_reference)
        and hearthome_calls == hearthome_reference_calls
        and thumb_literal_load(rebuilt[8][3], 0x2c32) == (1, 3928)
        and thumb_literal_load(target[8][3], 0x2c32) == (1, 3928)
    )
    report = {"checks": checks, "passed": sum(checks.values()), "total": len(checks),
              "note": "Selected patch sites only. Instruction encodings and target offsets are specific to this build architecture and US reference."}
    encoded = json.dumps(report, indent=2) + "\n"
    if args.output:
        args.output.write_text(encoded)
    else:
        print(encoded, end="")
    if not all(checks.values()):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
