#!/usr/bin/env python3
"""Compare a selected inventory of native battle routines with the reference."""
import argparse
import json
from pathlib import Path
import struct

from audit_engine_patches import read_overlays
from verify_critical_hits import symbols
from verify_engine_reconstruction import (arm9_image, normalize_thumb_calls, thumb_call_targets,
                                          overlay_symbol_owners, require_overlay_symbols)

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


def verify(build_path, reference_path, elf, nm, clean_path=None):
    build = read_overlays(build_path)[16]
    overlays = read_overlays(reference_path)
    target = overlays[16]
    clean_overlays = read_overlays(clean_path) if clean_path else None
    syms = symbols(elf, nm)
    owners = overlay_symbol_owners(Path(str(elf) + ".xMAP").read_text())
    require_overlay_symbols(owners, NAMES, 16)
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
        # Other overlays share the same virtual addresses with the battle overlay.
        if (size and owners.get(name, set()) & {None, 16}
                and not name.startswith(("@", "ov", "v2$", "cookie$"))):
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

    # Follow the next layer, including the error screen's configuration.
    nested_bytes = nested_calls = 0
    unverified = []
    next_pairs = {**all_pairs, **further}
    remaining = {}
    remaining_callers = {}
    for address, ref in further.items():
        candidates = reverse.get(address, [])
        require(bool(candidates), "nested symbol " + hex(address))
        name, size = max(candidates, key=lambda pair: pair[1])
        if build_base <= address < build_base + len(build_arm9):
            x, y = address - build_base, ref - target_base
            require(y >= 0 and x + size <= len(build_arm9) and y + size <= len(target_arm9),
                    name + " ARM9 range")
            a, b = bytearray(build_arm9[x:x + size]), bytearray(target_arm9[y:y + size])
        else:
            a, b = extract(build, address, size), extract(target, ref, size)
        original_a, original_b = bytes(a), bytes(b)
        if name == "ErrorMessageReset_PrintErrorAndReset":
            configs = {
                0x210: ("sErrorMessagePrinterLock", False),
                0x214: ("sErrorMessageHeapParams", True),
                0x234: ("sErrorMessageBanksConfig", True),
                0x238: ("sErrorMessageBgModeSet", True),
                0x23c: ("sErrorMessageBgTemplate", True),
                0x248: ("sErrorMessageWindowTemplate", True),
            }
            for pos, (symbol, compare_data) in configs.items():
                pa, pb = struct.unpack_from("<I", a, pos)[0], struct.unpack_from("<I", b, pos)[0]
                expected, length = syms[symbol]
                require(pa == expected and 0x02000000 <= pb < 0x02400000, symbol + " pointer")
                if compare_data:
                    x, y = pa - build_base, pb - target_base
                    require(x >= 0 and y >= 0 and len(target_arm9[y:y + length]) == length
                            and build_arm9[x:x + length] == target_arm9[y:y + length], symbol + " data")
                a[pos:pos + 4] = b[pos:pos + 4] = bytes(4)
            pa, pb = struct.unpack_from("<I", a, 0x218)[0], struct.unpack_from("<I", b, 0x218)[0]
            require(pa & 1 and pb & 1, "error screen interrupt callback mode")
            x, y = (pa & ~1) - build_base, (pb & ~1) - target_base
            require(x >= 0 and y >= 0 and build_arm9[x:x + 28] == target_arm9[y:y + 28]
                    and len(target_arm9[y:y + 32]) == 32, "error screen interrupt callback")
            irq_a = struct.unpack_from("<I", build_arm9, x + 28)[0]
            irq_b = struct.unpack_from("<I", target_arm9, y + 28)[0]
            require(0x02000000 <= irq_a < 0x02400000 and 0x02000000 <= irq_b < 0x02400000,
                    "error screen interrupt state pointer")
            a[0x218:0x21c] = b[0x218:0x21c] = bytes(4)
            pa, pb = struct.unpack_from("<I", a, 0x224)[0], struct.unpack_from("<I", b, 0x224)[0]
            require(pa == syms["gSystem"][0] + 0x60 and 0x02000060 <= pb < 0x02400000,
                    "error screen system state")
            a[0x224:0x228] = b[0x224:0x228] = bytes(4)
        narc_offsets = {"NARC_ReadFromMemberByIndexPair": 0x18,
                        "NARC_GetMemberSizeByIndexPair": 0xc8, "NARC_ctor": 0x80}
        if name in narc_offsets:
            pos = narc_offsets[name]
            ta, tb = struct.unpack_from("<I", a, pos)[0], struct.unpack_from("<I", b, pos)[0]
            table, length = syms["sNarcPaths"]
            require(ta == table and length % 4 == 0, "NARC path pointer")
            xa, xb = ta - build_base, tb - target_base
            require(xa >= 0 and xb >= 0 and xa + length <= len(build_arm9)
                    and xb + length <= len(target_arm9), "NARC path table range")
            for pa, pb in zip(struct.iter_unpack("<I", build_arm9[xa:xa + length]),
                              struct.iter_unpack("<I", target_arm9[xb:xb + length])):
                ia, ib = pa[0] - build_base, pb[0] - target_base
                require(ia >= 0 and ib >= 0, "NARC path string range")
                ea = build_arm9.find(b"\0", ia, ia + 512)
                eb = target_arm9.find(b"\0", ib, ib + 512)
                require(ea >= 0 and eb >= 0 and build_arm9[ia:ea] == target_arm9[ib:eb], "NARC path string")
            a[pos:pos + 4] = b[pos:pos + 4] = bytes(4)
        if name == "CommManager_IsInitialized":
            pa, pb = struct.unpack_from("<I", a, 0x10)[0], struct.unpack_from("<I", b, 0x10)[0]
            require(pa == syms["sCommMan"][0] and 0x02000000 <= pb < 0x02400000, "communication state pointer")
            a[0x10:0x14] = b[0x10:0x14] = bytes(4)
        if name == "Item_FileID":
            table, length = syms["sItemArchiveIDs"]
            table_ref = struct.unpack_from("<I", b, 0x7c)[0]
            for pos, delta in ((0x7c, 0), (0x88, 2), (0x90, 4), (0x94, 6)):
                require(struct.unpack_from("<I", a, pos)[0] == table + delta
                        and struct.unpack_from("<I", b, pos)[0] == table_ref + delta, "item table pointer")
                a[pos:pos + 4] = b[pos:pos + 4] = bytes(4)
            x, y = table - build_base, table_ref - target_base
            require(x >= 0 and y >= 0 and build_arm9[x:x + length] == target_arm9[y:y + length]
                    and len(target_arm9[y:y + length]) == length, "item archive IDs")
        require(normalize_thumb_calls(a) == normalize_thumb_calls(b), name + " nested instructions")
        ac, bc = dict(thumb_call_targets(original_a, address)), dict(thumb_call_targets(original_b, ref))
        require(ac.keys() == bc.keys(), name + " nested call sites")
        for pos, destination in ac.items():
            nested_calls += 1
            if destination in next_pairs:
                require(next_pairs[destination] == bc[pos], name + " nested target")
            else:
                require(destination not in remaining or remaining[destination] == bc[pos],
                        name + " remaining target correspondence")
                remaining[destination] = bc[pos]
                remaining_callers.setdefault(destination, set()).add(name)
                next_pairs[destination] = bc[pos]
        nested_bytes += size

    remaining_targets = []
    for address, ref in sorted(remaining.items()):
        candidates = reverse.get(address, [])
        name, size = max(candidates, key=lambda pair: pair[1]) if candidates else (None, None)
        if size is None:
            aliases = [symbol for symbol, (start, symbol_size) in syms.items()
                       if start == address and symbol_size == 0
                       and not symbol.startswith(("$", "@", "ov", "v2$", "cookie$"))]
            if aliases:
                name = aliases[0]
                later = [start for symbol, (start, _) in syms.items()
                         if start > address and start < build_base + len(build_arm9)
                         and not symbol.startswith(("$", "@", "ov", "v2$", "cookie$"))]
                if later:
                    size = min(later) - address
        remaining_targets.append({"build": hex(address), "target": hex(ref),
                                  "symbol": name, "bytes": size,
                                  "called_from": sorted(remaining_callers.get(address, ()))})

    build_reference_rows = []
    for row in remaining_targets:
        address, ref, size = int(row["build"], 16), int(row["target"], 16), row["bytes"]
        if size is None:
            state = "symbol_size_unavailable"
        else:
            if build_base <= address < build_base + len(build_arm9):
                left = build_arm9[address - build_base:address - build_base + size]
                right = target_arm9[ref - target_base:ref - target_base + size]
            elif (build[0] <= address <= build[0] + len(build[3]) - size
                  and target[0] <= ref <= target[0] + len(target[3]) - size):
                # Overlay load addresses overlap. These helpers belong to the
                # battle overlay, as established by the preceding call graph.
                left = build[3][address - build[0]:address - build[0] + size]
                right = target[3][ref - target[0]:ref - target[0] + size]
            else:
                left = right = b""
            if len(left) != size or len(right) != size:
                state = "range_unavailable"
            elif left == right:
                state = "byte_identical"
            elif normalize_thumb_calls(left) == normalize_thumb_calls(right):
                state = "same_after_call_normalization"
            else:
                state = "different_after_call_normalization"
        build_reference_rows.append({**row, "comparison": state})
    build_reference_counts = {}
    for row in build_reference_rows:
        state = row["comparison"]
        build_reference_counts[state] = build_reference_counts.get(state, 0) + 1

    baseline_summary = None
    if clean_overlays is not None:
        clean_base, clean_arm9 = arm9_image(clean_path)
        target_base, target_arm9 = arm9_image(reference_path)
        baseline_rows = []
        for row in remaining_targets:
            address, ref, size = int(row["build"], 16), int(row["target"], 16), row["bytes"]
            name = row["symbol"]
            if size is None:
                baseline_rows.append({**row, "baseline": "symbol_size_unavailable"})
                continue
            if target_base <= ref < target_base + len(target_arm9):
                offset = ref - target_base
                left = target_arm9[offset:offset + size]
                right = clean_arm9[offset:offset + size]
                region = "arm9"
            else:
                if not target[0] <= ref <= target[0] + len(target[3]) - size or not clean_overlays.get(16):
                    baseline_rows.append({**row, "baseline": "region_unavailable"})
                    continue
                offset = ref - target[0]
                left = target[3][offset:offset + size]
                right = clean_overlays[16][3][offset:offset + size]
                region = "overlay16"
            if len(left) != size or len(right) != size:
                state = "range_unavailable"
            elif left == right:
                state = "same_as_clean"
            elif normalize_thumb_calls(left) == normalize_thumb_calls(right):
                state = "same_as_clean_after_call_normalization"
            else:
                state = "differs_from_clean"
            baseline_rows.append({"symbol": name, "build": hex(address), "target": hex(ref),
                                  "bytes": size, "region": region, "baseline": state})
        counts = {}
        for row in baseline_rows:
            counts[row["baseline"]] = counts.get(row["baseline"], 0) + 1
        baseline_summary = {"counts": counts, "targets": baseline_rows,
                            "scope": "Target helper bytes compared with clean Platinum at the corresponding target image offsets. "
                                     "This classifies patch coverage, not runtime semantics."}

    result = {"routines": len(entries), "routine_bytes": sum(e[2] for e in entries.values()),
            "relocated_pointer_bytes": 4 * sum(e[5] for e in entries.values()),
            "call_sites": total_calls, "calls_to_inventory": mapped_calls,
            "external_target_pairs": len(external), "external_body_bytes": external_bytes,
            "external_call_sites": external_sites, "further_target_pairs": len(further),
            "nested_helpers_compared": len(further) - len(unverified), "nested_helper_bytes": nested_bytes,
            "nested_call_sites": nested_calls, "unverified_nested_helpers": unverified,
            "remaining_target_pairs": len(remaining_targets), "remaining_targets": remaining_targets,
            "build_reference_comparison": {"counts": build_reference_counts,
                                            "targets": build_reference_rows},
            "names": list(entries),
            "scope": "Selected battle routines and their direct external helper bodies. "
                     "Selected nested helpers are compared; remaining targets and runtime behavior are unverified."}
    if baseline_summary is not None:
        result["clean_baseline"] = baseline_summary
        result["scope"] = ("Selected battle routines and helper bodies are compared with the reference. "
                           "The clean baseline classifies remaining target pairs at their target offsets. "
                           "Runtime outcomes remain unverified.")
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "reference", "elf"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--clean", type=Path,
                        help="clean Platinum ROM for a target-offset baseline classification")
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    args = parser.parse_args()
    print(json.dumps(verify(args.build, args.reference, args.elf, args.nm, args.clean), indent=2))


if __name__ == "__main__":
    main()
