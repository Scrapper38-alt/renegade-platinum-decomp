#!/usr/bin/env python3
"""Compare a selected inventory of native battle routines with the reference."""
import argparse
import json
from pathlib import Path
import struct

from audit_engine_patches import read_overlays
from verify_critical_hits import symbols
from verify_engine_reconstruction import arm9_image, normalize_thumb_calls, thumb_call_targets

# The three routines contain relocated data pointers. Other entries are located
# by their unique normalized instruction bodies in the reference battle overlay.
RELOCATIONS = {
    "BattleSystem_CalcCriticalMulti": (0x1fda4, (0x10c,)),
    "BattleSystem_CalcEffectiveness": (0x1a194, (0x120,)),
    "BattleSystem_CalcMoneyPenalty": (0x47c4, (0x30,)),
}
NAMES = """
BattleSystem_CalcCriticalMulti
BattleSystem_CalcDamageVariance
BattleSystem_CalcEffectiveness
BattleSystem_CalcMoneyPenalty
BattleSystem_CheckInvalidMoves
BattleSystem_CheckRedirectionAbilities
BattleSystem_CheckTrainerMessage
BattleSystem_GetBackgroundTimeOffset
BattleSystem_GetBattlerOfType
BattleSystem_GetChatotCry
BattleSystem_GetEnemyInSlot
BattleSystem_GetPartner
BattleSystem_GetParty
BattleSystem_GetPartyCount
BattleSystem_GetPartyPokemon
BattleSystem_GetRecordedChatter
BattleSystem_GetTextSpeed
BattleSystem_GetTrainer
BattleSystem_GetTrainerInfo
Battler_Ability
Battler_CanEscape
Battler_CanPickCommand
Battler_CheckTruant
Battler_CryModulation
Battler_GetTrainerID
Battler_HeldItem
Battler_HeldItemPower
Battler_IgnorableAbility
Battler_IsTrapped
Battler_IsTrappedMsg
Battler_ItemFlingEffect
Battler_ItemFlingPower
Battler_LockMoveChoice
Battler_MonType
Battler_SelectedMove
Battler_StatusCondition
Battler_UnlockMoveChoice
""".split()


def verify(build_path, reference_path, elf, nm):
    build = read_overlays(build_path)[16]
    overlays = read_overlays(reference_path)
    target = overlays[16]
    syms = symbols(elf, nm)
    normalized_target = normalize_thumb_calls(target[3])
    entries = {}
    mapping = {}

    def require(condition, label):
        if not condition:
            raise ValueError("Battle inventory comparison failed: " + label)

    def extract(overlay, address, size):
        offset = address - overlay[0]
        require(size > 0 and 0 <= offset <= len(overlay[3]) - size, "overlay range")
        return bytearray(overlay[3][offset:offset + size])

    for name in NAMES:
        address, size = syms[name]
        a = extract(build, address, size)
        pointer_offsets = ()
        if name in RELOCATIONS:
            offset, pointer_offsets = RELOCATIONS[name]
        else:
            needle = normalize_thumb_calls(a)[:8]
            matches = []
            pos = 0
            while (offset := normalized_target.find(needle, pos)) >= 0:
                pos = offset + 1
                if offset % 2 == 0 and offset + size <= len(target[3]):
                    b = target[3][offset:offset + size]
                    if normalize_thumb_calls(a) == normalize_thumb_calls(b):
                        matches.append(offset)
            require(len(matches) == 1, name + " unique reference body")
            offset = matches[0]
        ref = target[0] + offset
        b = extract(target, ref, size)
        original_a, original_b = bytes(a), bytes(b)
        for pos in pointer_offsets:
            pa, pb = struct.unpack_from("<I", a, pos)[0], struct.unpack_from("<I", b, pos)[0]
            if name == "BattleSystem_CalcCriticalMulti":
                require(pa == syms["sCriticalStageRates"][0], name + " rate pointer")
                require(extract(build, pa, 5) == extract(target, pb, 5), name + " rates")
            elif name == "BattleSystem_CalcEffectiveness":
                require(pa == syms["sTypeMatchupMultipliers"][0] and pb == overlays[21][0] + 0x19200,
                        name + " chart pointer")
            else:
                require(extract(build, pa, 9) == extract(target, pb, 9), name + " money rates")
            a[pos:pos + 4] = b[pos:pos + 4] = bytes(4)
        require(normalize_thumb_calls(a) == normalize_thumb_calls(b), name + " instructions")
        require(address not in mapping, name + " duplicate build address")
        mapping[address] = ref
        entries[name] = (address, ref, size, original_a, original_b, len(pointer_offsets))

    total_calls = mapped_calls = 0
    external = {}
    for name, (address, ref, size, a, b, _) in entries.items():
        ac, bc = dict(thumb_call_targets(a, address)), dict(thumb_call_targets(b, ref))
        require(ac.keys() == bc.keys(), name + " call sites")
        for pos, destination in ac.items():
            total_calls += 1
            if destination in mapping:
                require(mapping[destination] == bc[pos], name + " mapped call")
                mapped_calls += 1
            else:
                require(destination not in external or external[destination] == bc[pos],
                        name + " external call correspondence")
                external[destination] = bc[pos]
    # Compare bodies of the external targets as well. Resolve aliases by
    # preferring named functions over compiler-generated local symbols.
    all_pairs = {**mapping, **external}
    reverse = {}
    for name, (address, size) in syms.items():
        if size and not name.startswith(("@", "ov", "v2$", "cookie$")):
            reverse.setdefault(address, []).append((name, size))
    build_base, build_arm9 = arm9_image(build_path)
    target_base, target_arm9 = arm9_image(reference_path)
    external_bytes = 0
    external_sites = 0
    further = {}
    for address, ref in external.items():
        if address == syms["_s32_div_f"][0]:
            size = syms["_drdiv"][0] - address
            x, y = address - build_base, ref - target_base
            require(size > 0 and x >= 0 and y >= 0
                    and build_arm9[x:x + size] == target_arm9[y:y + size]
                    and len(target_arm9[y:y + size]) == size, "division helper")
            external_bytes += size
            continue
        candidates = reverse.get(address, [])
        require(bool(candidates), "external symbol " + hex(address))
        name, size = max(candidates, key=lambda pair: pair[1])
        if build_base <= address < build_base + len(build_arm9):
            x, y = address - build_base, ref - target_base
            require(y >= 0 and x + size <= len(build_arm9) and y + size <= len(target_arm9), name + " range")
            a, b = bytearray(build_arm9[x:x + size]), bytearray(target_arm9[y:y + size])
        else:
            a, b = extract(build, address, size), extract(target, ref, size)
        original_a, original_b = bytes(a), bytes(b)
        if name == "BattleSystem_GetBattlerType":
            require(struct.unpack_from("<I", a, 0xc)[0] == syms["BattlerData_GetBattlerType"][0] | 1
                    and struct.unpack_from("<I", b, 0xc)[0] == all_pairs[syms["BattlerData_GetBattlerType"][0]] | 1,
                    "battler callback")
            a[0xc:0x10] = b[0xc:0x10] = bytes(4)
        if name == "NoImmunityOverrides":
            for pos, delta in ((0x48, 1), (0x4c, 2)):
                require(struct.unpack_from("<I", a, pos)[0] == syms["sTypeMatchupMultipliers"][0] + delta
                        and struct.unpack_from("<I", b, pos)[0] == overlays[21][0] + 0x19200 + delta,
                        "immunity chart")
                a[pos:pos + 4] = b[pos:pos + 4] = bytes(4)
        if name in ("Move_FailsInHighGravity", "Move_HealBlocked"):
            pos, table = ((0x30, "sMovesAffectedByGravity") if name == "Move_FailsInHighGravity"
                          else (0x34, "sMovesAffectedByHealBlock"))
            ta, tb = struct.unpack_from("<I", a, pos)[0], struct.unpack_from("<I", b, pos)[0]
            table_a, table_size = syms[table]
            require(ta == table_a and extract(build, ta, table_size) == extract(target, tb, table_size),
                    name + " move table")
            a[pos:pos + 4] = b[pos:pos + 4] = bytes(4)
        require(normalize_thumb_calls(a) == normalize_thumb_calls(b), name + " instructions")
        ac, bc = dict(thumb_call_targets(original_a, address)), dict(thumb_call_targets(original_b, ref))
        require(ac.keys() == bc.keys(), name + " call sites")
        for pos, dest in ac.items():
            external_sites += 1
            if dest in all_pairs:
                require(all_pairs[dest] == bc[pos], name + " known target")
            else:
                require(dest not in further or further[dest] == bc[pos], name + " nested target")
                further[dest] = bc[pos]
        external_bytes += size

    return {"routines": len(entries), "routine_bytes": sum(e[2] for e in entries.values()),
            "relocated_pointer_bytes": 4 * sum(e[5] for e in entries.values()),
            "call_sites": total_calls, "calls_to_inventory": mapped_calls,
            "external_target_pairs": len(external), "external_body_bytes": external_bytes,
            "external_call_sites": external_sites, "further_target_pairs": len(further), "names": list(entries),
            "scope": "Selected battle routines and their direct external helper bodies. "
                     "Further nested targets and runtime behavior are not fully verified."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "reference", "elf"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    args = parser.parse_args()
    print(json.dumps(verify(args.build, args.reference, args.elf, args.nm), indent=2))


if __name__ == "__main__":
    main()
