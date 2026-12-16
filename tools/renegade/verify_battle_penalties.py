#!/usr/bin/env python3
"""Compare battle loss-money and damage-variance routines with the reference."""
import argparse
import json
from pathlib import Path
import struct

from audit_engine_patches import read_overlays
from verify_critical_hits import symbols
from verify_engine_reconstruction import (arm9_image, normalize_thumb_calls, thumb_call_targets,
                                          overlay_symbol_owners, require_overlay_symbols)


def verify(build_path, reference_path, elf, nm):
    build = read_overlays(build_path)[16]
    target = read_overlays(reference_path)[16]
    syms = symbols(elf, nm)
    owners = overlay_symbol_owners(Path(str(elf) + ".xMAP").read_text())
    require_overlay_symbols(owners, ("BattleSystem_CalcMoneyPenalty",
                                     "BattleSystem_CalcDamageVariance", "BattleSystem_RandNext"), 16)
    build_base, build_arm9 = arm9_image(build_path)
    target_base, target_arm9 = arm9_image(reference_path)

    def require(condition, label):
        if not condition:
            raise ValueError("Battle penalty comparison failed: " + label)

    def overlay_code(overlay, address, size):
        offset = address - overlay[0]
        require(size > 0 and 0 <= offset <= len(overlay[3]) - size, "overlay range")
        return overlay[3][offset:offset + size]

    def arm9_code(image, base, address, size):
        offset = address - base
        require(size > 0 and 0 <= offset <= len(image) - size, "ARM9 range")
        return image[offset:offset + size]

    def compare_arm9(name, reference_address):
        address, size = syms[name]
        a = arm9_code(build_arm9, build_base, address, size)
        b = arm9_code(target_arm9, target_base, reference_address, size)
        require(normalize_thumb_calls(a) == normalize_thumb_calls(b), name)
        ac, bc = dict(thumb_call_targets(a, address)), dict(thumb_call_targets(b, reference_address))
        require(ac.keys() == bc.keys(), name + " calls")
        return size, ac, bc

    # The reference routine and its embedded badge multiplier pointer.
    address, size = syms["BattleSystem_CalcMoneyPenalty"]
    ref_address = target[0] + 0x47c4
    a = bytearray(overlay_code(build, address, size))
    b = bytearray(overlay_code(target, ref_address, size))
    require(size == 0x34, "money routine size")
    ac, bc = dict(thumb_call_targets(a[:0x30], address)), dict(thumb_call_targets(b[:0x30], ref_address))
    calls = {0x08: "TrainerInfo_BadgeCount", 0x12: "Party_GetMaxLevel", 0x22: "TrainerInfo_Money"}
    require(ac.keys() == bc.keys() == calls.keys(), "money calls")
    ta, tb = struct.unpack_from("<I", a, 0x30)[0], struct.unpack_from("<I", b, 0x30)[0]
    table_size = 9  # The nine badge counts, including zero.
    require(overlay_code(build, ta, table_size) == overlay_code(target, tb, table_size), "badge multipliers")
    a[0x30:] = b[0x30:] = bytes(4)
    require(normalize_thumb_calls(a) == normalize_thumb_calls(b), "money instructions")
    helpers = 0
    party_calls = None
    for offset, name in calls.items():
        require(ac[offset] == syms[name][0], "money target " + name)
        length, nested_a, nested_b = compare_arm9(name, bc[offset])
        helpers += length
        if name == "Party_GetMaxLevel":
            party_calls = nested_a, nested_b
    nested_a, nested_b = party_calls
    nested_names = {4: "Party_GetCurrentCount", 22: "Party_GetPokemonBySlotIndex",
                    32: "Pokemon_GetValue", 46: "Pokemon_GetValue", 60: "Pokemon_GetValue"}
    require(nested_a.keys() == nested_b.keys() == nested_names.keys(), "party calls")
    for name in sorted(set(nested_names.values())):
        positions = [pos for pos, n in nested_names.items() if n == name]
        require(all(nested_a[pos] == syms[name][0] for pos in positions)
                and len({nested_b[pos] for pos in positions}) == 1, "party target " + name)
        length, _, _ = compare_arm9(name, nested_b[positions[0]])
        helpers += length

    address, variance_size = syms["BattleSystem_CalcDamageVariance"]
    ref_address = target[0] + 0x1fd78
    a = overlay_code(build, address, variance_size)
    b = overlay_code(target, ref_address, variance_size)
    require(normalize_thumb_calls(a) == normalize_thumb_calls(b), "variance instructions")
    ac, bc = dict(thumb_call_targets(a, address)), dict(thumb_call_targets(b, ref_address))
    require(ac.keys() == bc.keys() == {6, 28}, "variance calls")
    require(ac[6] == syms["BattleSystem_RandNext"][0] and ac[28] == syms["_s32_div_f"][0],
            "variance build targets")
    rng_address, rng_size = syms["BattleSystem_RandNext"]
    require(normalize_thumb_calls(overlay_code(build, rng_address, rng_size))
            == normalize_thumb_calls(overlay_code(target, bc[6], rng_size)), "variance RNG helper")
    a = syms["_s32_div_f"][0]
    length = syms["_drdiv"][0] - a
    require(arm9_code(build_arm9, build_base, a, length)
            == arm9_code(target_arm9, target_base, bc[28], length), "variance division helper")
    return {"money_routine_bytes": size, "money_normalized_instruction_bytes": size - 4,
            "badge_multiplier_values": table_size, "money_helper_bytes": helpers,
            "variance_instruction_bytes": variance_size, "variance_rng_bytes": rng_size,
            "division_bytes": length,
            "scope": "Routine bodies and selected direct helpers. Further nested calls and runtime are not fully verified."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "reference", "elf"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    args = parser.parse_args()
    print(json.dumps(verify(args.build, args.reference, args.elf, args.nm), indent=2))


if __name__ == "__main__":
    main()
