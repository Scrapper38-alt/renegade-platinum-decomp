#!/usr/bin/env python3
"""Compare type effectiveness and redirection with the US reference."""
import argparse
import json
from pathlib import Path
import struct

from audit_engine_patches import read_overlays
from verify_critical_hits import symbols
from verify_engine_reconstruction import arm9_image, normalize_thumb_calls, thumb_call_targets

# Battle overlay entries located by instruction comparison.
ROOTS = {
    "BattleSystem_CalcEffectiveness": (0x1a194, {
        0xa2: "NoImmunityOverrides", 0xae: "UpateMoveStatusForTypeMul",
        0xc8: "NoImmunityOverrides", 0xd4: "UpateMoveStatusForTypeMul",
        0xf6: "MoveIsOnDamagingTurn"}),
    "BattleSystem_CheckRedirectionAbilities": (0x18b58, {
        0x16: "Battler_Ability", 0x22: "Battler_Ability", 0x2e: "BattleSystem_GetBattlerSide",
        0x64: "CalcMoveType", 0x7a: "BattleSystem_GetMaxBattlers",
        0xac: "BattleSystem_CountAbility", 0xc6: "Battler_Ability",
        0x134: "BattleSystem_CountAbility", 0x14e: "Battler_Ability"}),
}


def verify(build_path, reference_path, elf, nm):
    builds, targets = read_overlays(build_path), read_overlays(reference_path)
    build, target = builds[16], targets[16]
    syms = symbols(elf, nm)

    def require(condition, label):
        if not condition:
            raise ValueError("Type effectiveness comparison failed: " + label)

    def code(overlay, address, size):
        pos = address - overlay[0]
        require(size > 0 and 0 <= pos <= len(overlay[3]) - size, "overlay range")
        return overlay[3][pos:pos + size]

    mapping = {}
    root_bytes = 0
    call_count = 0
    for name, (offset, expected) in ROOTS.items():
        address, size = syms[name]
        ref = target[0] + offset
        a, b = bytearray(code(build, address, size)), bytearray(code(target, ref, size))
        ac, bc = dict(thumb_call_targets(a, address)), dict(thumb_call_targets(b, ref))
        require(ac.keys() == bc.keys() == expected.keys(), name + " call sites")
        for pos, helper in expected.items():
            require(ac[pos] == syms[helper][0], helper + " build target")
            require(helper not in mapping or mapping[helper] == bc[pos], helper + " reference target")
            mapping[helper] = bc[pos]
        if name == "BattleSystem_CalcEffectiveness":
            require(struct.unpack_from("<I", a, 0x120)[0] == syms["sTypeMatchupMultipliers"][0]
                    and struct.unpack_from("<I", b, 0x120)[0] == targets[21][0] + 0x19200,
                    "effectiveness chart pointer")
            a[0x120:0x124] = b[0x120:0x124] = bytes(4)
        require(normalize_thumb_calls(a) == normalize_thumb_calls(b), name + " instructions")
        root_bytes += size
        call_count += len(ac)

    chart_a = syms["sTypeMatchupMultipliers"][0]
    chart_b = targets[21][0] + 0x19200
    require(code(build, chart_a, 990) == code(targets[21], chart_b, 990), "type chart")
    helper_bytes = 0
    helper_calls = 0
    pairs = {syms[name][0]: address for name, address in mapping.items()}
    for name, ref in mapping.items():
        address, size = syms[name]
        a, b = bytearray(code(build, address, size)), bytearray(code(target, ref, size))
        if name == "NoImmunityOverrides":
            for pos, delta in ((0x48, 1), (0x4c, 2)):
                require(struct.unpack_from("<I", a, pos)[0] == chart_a + delta
                        and struct.unpack_from("<I", b, pos)[0] == chart_b + delta, "immunity chart pointer")
                a[pos:pos + 4] = b[pos:pos + 4] = bytes(4)
        require(normalize_thumb_calls(a) == normalize_thumb_calls(b), name + " instructions")
        ac, bc = dict(thumb_call_targets(a, address)), dict(thumb_call_targets(b, ref))
        require(ac.keys() == bc.keys(), name + " calls")
        for pos, dest in ac.items():
            require(dest not in pairs or pairs[dest] == bc[pos], name + " target correspondence")
            pairs[dest] = bc[pos]
        helper_bytes += size
        helper_calls += len(ac)

    # Follow the item and battler-type paths reached by the direct helpers.
    nested_names = ("Battler_HeldItemEffect", "Battler_NaturalGiftType", "BattlerData_GetBattlerType")
    nested_bytes = 0
    for name in nested_names:
        address, size = syms[name]
        ref = pairs[address]
        a, b = code(build, address, size), code(target, ref, size)
        require(normalize_thumb_calls(a) == normalize_thumb_calls(b), name + " instructions")
        ac, bc = dict(thumb_call_targets(a, address)), dict(thumb_call_targets(b, ref))
        require(ac.keys() == bc.keys(), name + " calls")
        for pos, dest in ac.items():
            require(dest not in pairs or pairs[dest] == bc[pos], name + " target")
            pairs[dest] = bc[pos]
        nested_bytes += size

    for name in ("Battler_HeldItem", "BattleSystem_GetItemData"):
        address, size = syms[name]
        ref = pairs[address]
        a, b = code(build, address, size), code(target, ref, size)
        require(normalize_thumb_calls(a) == normalize_thumb_calls(b), name + " instructions")
        ac, bc = dict(thumb_call_targets(a, address)), dict(thumb_call_targets(b, ref))
        require(ac.keys() == bc.keys(), name + " calls")
        nested_bytes += size

    build_base, build_arm9 = arm9_image(build_path)
    target_base, target_arm9 = arm9_image(reference_path)
    for name in ("FlagIndex", "_s32_div_f"):
        address, size = syms[name]
        if name == "_s32_div_f":
            size = syms["_drdiv"][0] - address
        ref = pairs[address]
        x, y = address - build_base, ref - target_base
        require(size > 0 and x >= 0 and y >= 0 and x + size <= len(build_arm9)
                and y + size <= len(target_arm9)
                and normalize_thumb_calls(build_arm9[x:x + size])
                == normalize_thumb_calls(target_arm9[y:y + size]), name + " ARM9")
        nested_bytes += size

    return {"routines": len(ROOTS), "routine_instruction_bytes": root_bytes - 4,
            "chart_bytes": 990, "direct_call_sites": call_count, "direct_helpers": len(mapping),
            "helper_bytes": helper_bytes, "helper_call_sites": helper_calls,
            "nested_helpers": len(nested_names) + 4, "nested_helper_bytes": nested_bytes,
            "scope": "Normalized routine and selected helper bodies. Other nested targets and runtime remain unverified."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "reference", "elf"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    args = parser.parse_args()
    print(json.dumps(verify(args.build, args.reference, args.elf, args.nm), indent=2))


if __name__ == "__main__":
    main()
