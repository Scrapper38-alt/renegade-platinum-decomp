#!/usr/bin/env python3
"""Compare battle ability checks and on-hit handling in overlay 16."""
import argparse
import json
from pathlib import Path
import re

from audit_engine_patches import read_overlays
from verify_engine_reconstruction import (arm9_image, normalize_thumb_calls, thumb_call_targets,
                                          overlay_symbol_owners, require_overlay_symbols)

ROUTINES = ("BtlCmd_CheckAbility", "BtlCmd_CheckIgnorableAbility",
            "Battler_Ability", "Battler_IgnorableAbility", "BattleSystem_TriggerAbilityOnHit")


def verify(built, reference, map_text):
    owners = overlay_symbol_owners(map_text)
    require_overlay_symbols(owners, ROUTINES, 16)
    build = read_overlays(built)[16]
    target = read_overlays(reference)[16]
    symbols = {name: (int(address, 16), int(size, 16)) for address, size, name in re.findall(
        r'^\s*([0-9a-fA-F]{8})\s+([0-9a-fA-F]{8})\s+\.text\s+(\w+)\s',
        map_text, re.MULTILINE)}
    normalized_target = normalize_thumb_calls(target[3])
    matched, calls = {}, {}
    for name in ROUTINES:
        address, size = symbols[name]
        offset = address - build[0]
        if size <= 0 or offset < 0 or offset + size > len(build[3]):
            raise ValueError(f"{name} outside battle overlay")
        code = build[3][offset:offset+size]
        positions = []
        for length in (32, 24, 20, 16, 12, 8):
            signature = normalize_thumb_calls(code[:length])
            found = []
            pos = 0
            while (pos := normalized_target.find(signature, pos)) >= 0:
                if pos % 2 == 0:
                    found.append(pos)
                pos += 1
            if len(found) == 1:
                positions = found
                break
        if len(positions) != 1:
            raise ValueError(f"Ambiguous reference entry for {name}: {positions}")
        start = positions[0]
        other = target[3][start:start+size]
        if len(other) != size or normalize_thumb_calls(code) != normalize_thumb_calls(other):
            raise ValueError(f"Instruction mismatch for {name}")
        left = dict(thumb_call_targets(code, address))
        right = dict(thumb_call_targets(other, target[0] + start))
        if left.keys() != right.keys():
            raise ValueError(f"Call sites differ for {name}")
        matched[name] = {"build": address, "reference": target[0] + start, "bytes": size}
        calls[name] = (left, right)
    destinations = {entry["build"]: entry["reference"] for entry in matched.values()}
    linked = 0
    pairs = {}
    for name, (left, right) in calls.items():
        for offset, destination in left.items():
            if destination in pairs and pairs[destination] != right[offset]:
                raise ValueError(f"Inconsistent call target in {name} at {offset:#x}")
            pairs[destination] = right[offset]
            if destination in destinations:
                if right[offset] != destinations[destination]:
                    raise ValueError(f"Internal call mismatch in {name} at {offset:#x}")
                linked += 1
    # Names are resolved in overlay 16. The linker map also contains other
    # overlays at overlapping addresses, so use the named battle symbols.
    helper_names = ("BattleScript_Iter", "BattleScript_Read", "BattleSystem_GetMaxBattlers",
                    "Battler_Ability", "BattleScript_Battler", "Battler_IgnorableAbility",
                    "Battler_SubstituteWasHit", "BattleSystem_RandNext", "BattleMon_Get",
                    "BattleSystem_Divide", "BattleSystem_CountAbility")
    require_overlay_symbols(owners, helper_names, 16)
    helper_results = {}
    for name in helper_names:
        address, size = symbols[name]
        ref = pairs[address]
        x, y = address - build[0], ref - target[0]
        if size <= 0 or x < 0 or y < 0 or x + size > len(build[3]) or y + size > len(target[3]):
            raise ValueError(f"Invalid helper range for {name}")
        left, right = build[3][x:x+size], target[3][y:y+size]
        if normalize_thumb_calls(left) != normalize_thumb_calls(right):
            raise ValueError(f"Helper instructions differ for {name}")
        lc, rc = dict(thumb_call_targets(left, address)), dict(thumb_call_targets(right, ref))
        if lc.keys() != rc.keys():
            raise ValueError(f"Helper call sites differ for {name}")
        for offset, dest in lc.items():
            if dest in pairs and pairs[dest] != rc[offset]:
                raise ValueError(f"Nested call mismatch in {name}")
        helper_results[name] = size

    # The SDK division entry is an unsized linker label.
    address = symbols["_s32_div_f"][0]
    size = symbols["_u32_div_f"][0] - address
    ref = pairs[address]
    (ab, ad), (tb, td) = arm9_image(built), arm9_image(reference)
    x, y = address - ab, ref - tb
    if size <= 0 or x < 0 or y < 0 or x + size > len(ad) or y + size > len(td):
        raise ValueError("Invalid division helper range")
    if ad[x:x+size] != td[y:y+size]:
        raise ValueError("Division helper differs")
    helper_results["_s32_div_f"] = size
    if len(helper_results) != len(pairs):
        raise ValueError("Unverified direct helper")
    return {"routines": matched, "helper_bytes": sum(helper_results.values()),
            "direct_helpers": helper_results, "instruction_bytes": sum(x["bytes"] for x in matched.values()),
            "call_sites": sum(len(x[0]) for x in calls.values()),
            "verified_calls_within_selection": linked, "distinct_call_target_pairs": len(pairs),
            "direct_helper_bodies_verified": True, "deeper_call_bodies_verified": False, "runtime_tested": False}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("built", "reference", "map"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    print(json.dumps(verify(args.built, args.reference, args.map.read_text()), indent=2))


if __name__ == "__main__":
    main()
