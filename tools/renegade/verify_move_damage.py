#!/usr/bin/env python3
"""Compare the native move damage calculation with the US Complete reference."""
import argparse
import json
from pathlib import Path
import struct

from audit_engine_patches import read_overlays
from verify_critical_hits import symbols
from verify_engine_reconstruction import arm9_image, normalize_thumb_calls, thumb_call_targets


def verify(build_path, reference_path, elf, nm):
    builds = read_overlays(build_path)
    targets = read_overlays(reference_path)
    build = builds[16]
    target = targets[16]
    syms = symbols(elf, nm)
    address, size = syms["BattleSystem_CalcMoveDamage"]
    reference = target[0] + 0x1f140

    def read(overlay, pointer, length):
        offset = pointer - overlay[0]
        if offset < 0 or offset + length > len(overlay[3]):
            raise ValueError("Address outside overlay")
        return overlay[3][offset:offset + length]

    left = bytearray(read(build, address, size))
    right = bytearray(read(target, reference, size))
    tables = []
    for offset, name, delta in (
        (0x4b0, "sTypeBoostingItems", 0),
        (0xaec, "sPunchingMoves", 0),
        (0xaf4, "sStatStageBoosts", 0),
        (0xaf8, "sStatStageBoosts", 1),
    ):
        a = struct.unpack_from("<I", left, offset)[0]
        b = struct.unpack_from("<I", right, offset)[0]
        start, length = syms[name]
        if a != start + delta:
            raise ValueError("Unexpected table pointer: " + name)
        if delta:
            if b != previous_reference + delta:
                raise ValueError("Unexpected interior pointer: " + name)
        else:
            if read(build, a, length) != read(target, b, length):
                raise ValueError("Table differs: " + name)
            tables.append({"name": name, "bytes": length})
            previous_reference = b
        left[offset:offset + 4] = right[offset:offset + 4] = bytes(4)

    if normalize_thumb_calls(left) != normalize_thumb_calls(right):
        raise ValueError("Damage calculation instructions differ")
    a = dict(thumb_call_targets(read(build, address, size), address))
    b = dict(thumb_call_targets(read(target, reference, size), reference))
    if a.keys() != b.keys():
        raise ValueError("Damage calculation call sites differ")
    pairs = {}
    for offset, destination in a.items():
        if destination in pairs and pairs[destination] != b[offset]:
            raise ValueError("Inconsistent damage calculation call target")
        pairs[destination] = b[offset]
    direct_helpers = []
    for name in (
        "BattleSystem_GetBattleType", "BattleMon_Get", "Battler_Ability",
        "Battler_HeldItem", "BattleSystem_GetItemData", "BattleContext_Get",
        "Battler_IgnorableAbility", "BattleSystem_CountAbility",
        "BattleSystem_AnyBattlersWithMoveEffect", "BattleSystem_CountAliveBattlers",
    ):
        start, length = syms[name]
        native = read(build, start, length)
        original = read(target, pairs[start], length)
        if normalize_thumb_calls(native) != normalize_thumb_calls(original):
            raise ValueError("Helper instructions differ: " + name)
        direct_helpers.append({"name": name, "bytes": length})

    build_base, build_arm9 = arm9_image(build_path)
    target_base, target_arm9 = arm9_image(reference_path)
    for name, length in (
        ("ErrorHandling_AssertFail", syms["ErrorHandling_AssertFail"][1]),
        ("_s32_div_f", syms["_drdiv"][0] - syms["_s32_div_f"][0]),
    ):
        start = syms[name][0]
        x, y = start - build_base, pairs[start] - target_base
        if min(x, y) < 0 or y + length > len(target_arm9):
            raise ValueError("ARM9 helper outside image: " + name)
        if normalize_thumb_calls(build_arm9[x:x + length]) != normalize_thumb_calls(target_arm9[y:y + length]):
            raise ValueError("ARM9 helper instructions differ: " + name)
        direct_helpers.append({"name": name, "bytes": length})
    if len(direct_helpers) != len(pairs):
        raise ValueError("Unaccounted damage calculation helper")
    related = []
    for name, overlay, offset in (("BattleScript_CalcMoveDamage", 16, 0x6234),
                                  ("TrainerAI_CalcDamage", 13, 0x3264)):
        start, length = syms[name]
        ref = targets[overlay][0] + offset
        native = read(builds[overlay], start, length)
        original = read(targets[overlay], ref, length)
        if normalize_thumb_calls(native) != normalize_thumb_calls(original):
            raise ValueError("Instructions differ: " + name)
        calls = dict(thumb_call_targets(native, start))
        refs = dict(thumb_call_targets(original, ref))
        if calls.keys() != refs.keys():
            raise ValueError("Call sites differ: " + name)
        for pos, destination in calls.items():
            if destination in pairs and pairs[destination] != refs[pos]:
                raise ValueError("Inconsistent shared call target: " + name)
            pairs[destination] = refs[pos]
        related.append({"name": name, "bytes": length, "call_sites": len(calls)})
    return {"routine_bytes": size, "relocated_pointer_bytes": 16,
            "tables": tables, "call_sites": len(a), "related_routines": related,
            "direct_helpers": direct_helpers,
            "shared_target_pairs": len(pairs),
            "scope": "Damage routine and direct helper bodies, table payloads and shared call-site mapping. "
                     "Further helper targets and runtime are not verified."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "reference", "elf"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    args = parser.parse_args()
    print(json.dumps(verify(args.build, args.reference, args.elf, args.nm), indent=2))


if __name__ == "__main__":
    main()
