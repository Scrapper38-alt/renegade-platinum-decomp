#!/usr/bin/env python3
"""Compare the critical-hit routine, rate table and direct helpers with the US reference."""
import argparse
import json
from pathlib import Path
import struct
import subprocess

from audit_engine_patches import read_overlays
from verify_engine_reconstruction import (arm9_image, normalize_thumb_calls, thumb_call_targets,
                                          overlay_symbol_owners, require_overlay_symbols)

# Entry in the reference battle overlay, identified by instruction comparison.
REFERENCE_OFFSET = 0x1fda4
CALLS = {0x14: "Battler_HeldItem", 0x1e: "BattleSystem_GetItemData",
         0xa8: "BattleSystem_RandNext", 0xb0: "_s32_div_f",
         0xc0: "Battler_IgnorableAbility", 0xd0: "Battler_IgnorableAbility",
         0xfa: "Battler_Ability"}


def symbols(elf, nm):
    result = {}
    for line in subprocess.check_output([nm, "-S", str(elf)], text=True).splitlines():
        fields = line.split()
        if len(fields) == 4:
            try:
                result[fields[3]] = (int(fields[0], 16) & ~1, int(fields[1], 16))
            except ValueError:
                continue
        elif len(fields) == 3:
            try:
                result[fields[2]] = (int(fields[0], 16) & ~1, 0)
            except ValueError:
                continue
    return result


def verify(build_path, reference_path, elf, nm):
    build = read_overlays(build_path)[16]
    target = read_overlays(reference_path)[16]
    syms = symbols(elf, nm)
    owners = overlay_symbol_owners(Path(str(elf) + ".xMAP").read_text())
    require_overlay_symbols(owners, (set(CALLS.values()) - {"_s32_div_f"})
                            | {"BattleSystem_CalcCriticalMulti", "sCriticalStageRates"}, 16)

    def require(condition, label):
        if not condition:
            raise ValueError("Critical-hit comparison failed: " + label)

    def code(overlay, address, size):
        offset = address - overlay[0]
        require(size > 0 and 0 <= offset <= len(overlay[3]) - size, "overlay range")
        return overlay[3][offset:offset + size]

    address, size = syms["BattleSystem_CalcCriticalMulti"]
    reference_address = target[0] + REFERENCE_OFFSET
    left = bytearray(code(build, address, size))
    right = bytearray(code(target, reference_address, size))
    require(size == 0x110, "routine size")
    build_calls = dict(thumb_call_targets(left[:0x10c], address))
    target_calls = dict(thumb_call_targets(right[:0x10c], reference_address))
    require(build_calls.keys() == target_calls.keys() == CALLS.keys(), "call sites")
    mapping = {}
    for offset, name in CALLS.items():
        require(build_calls[offset] == syms[name][0], "build call " + name)
        require(name not in mapping or mapping[name] == target_calls[offset], "repeated call " + name)
        mapping[name] = target_calls[offset]

    build_table = struct.unpack_from("<I", left, 0x10c)[0]
    target_table = struct.unpack_from("<I", right, 0x10c)[0]
    require(build_table == syms["sCriticalStageRates"][0], "table pointer")
    rate_table_size = syms["sCriticalStageRates"][1]
    require(rate_table_size == 5 and code(build, build_table, rate_table_size) == code(target, target_table, rate_table_size),
            "critical rates")
    left[0x10c:] = right[0x10c:] = bytes(4)
    require(normalize_thumb_calls(left) == normalize_thumb_calls(right), "routine instructions")

    helper_bytes = 0
    helper_calls = 0
    for name in sorted(set(CALLS.values()) - {"_s32_div_f"}):
        a, n = syms[name]
        b = mapping[name]
        x, y = code(build, a, n), code(target, b, n)
        require(normalize_thumb_calls(x) == normalize_thumb_calls(y), "helper instructions " + name)
        xc, yc = dict(thumb_call_targets(x, a)), dict(thumb_call_targets(y, b))
        require(xc.keys() == yc.keys(), "helper call sites " + name)
        # Directly shared helpers must keep the same target correspondence.
        for pos, destination in xc.items():
            for known, reference_destination in mapping.items():
                if destination == syms[known][0]:
                    require(yc[pos] == reference_destination, "helper call " + known)
        helper_bytes += n
        helper_calls += len(xc)

    build_base, build_arm9 = arm9_image(build_path)
    target_base, target_arm9 = arm9_image(reference_path)
    division_size = syms["_drdiv"][0] - syms["_s32_div_f"][0]
    a = syms["_s32_div_f"][0] - build_base
    b = mapping["_s32_div_f"] - target_base
    require(division_size > 0 and a >= 0 and b >= 0
            and build_arm9[a:a + division_size] == target_arm9[b:b + division_size]
            and len(target_arm9[b:b + division_size]) == division_size, "division helper")
    # Follow the item lookup used for critical-hit held-item effects into ARM9.
    item_address, item_size = syms["BattleSystem_GetItemData"]
    item_code = code(build, item_address, item_size)
    item_target = mapping["BattleSystem_GetItemData"]
    item_ref = code(target, item_target, item_size)
    item_calls = dict(thumb_call_targets(item_code, item_address))
    item_ref_calls = dict(thumb_call_targets(item_ref, item_target))
    item_helpers = {0x0a: "Item_FileID", 0x14: "ItemTable_Index", 0x1a: "Item_Get"}
    require(item_calls.keys() == item_ref_calls.keys() == item_helpers.keys(), "item lookup calls")

    def arm9_code(image, base, address, length):
        offset = address - base
        require(length > 0 and 0 <= offset <= len(image) - length, "ARM9 range")
        return image[offset:offset + length]

    for offset, name in item_helpers.items():
        a, n = syms[name]
        require(item_calls[offset] == a, "item helper target " + name)
        b = item_ref_calls[offset]
        x = bytearray(arm9_code(build_arm9, build_base, a, n))
        y = bytearray(arm9_code(target_arm9, target_base, b, n))
        if name == "Item_FileID":
            table_a, table_size = syms["sItemArchiveIDs"]
            table_b = struct.unpack_from("<I", y, 0x7c)[0]
            for pos, delta in ((0x7c, 0), (0x88, 2), (0x90, 4), (0x94, 6)):
                require(struct.unpack_from("<I", x, pos)[0] == table_a + delta
                        and struct.unpack_from("<I", y, pos)[0] == table_b + delta, "item table pointer")
                x[pos:pos + 4] = y[pos:pos + 4] = bytes(4)
            require(arm9_code(build_arm9, build_base, table_a, table_size)
                    == arm9_code(target_arm9, target_base, table_b, table_size), "item archive table")
        require(normalize_thumb_calls(x) == normalize_thumb_calls(y), "ARM9 helper " + name)
        if name == "Item_Get":
            xc, yc = dict(thumb_call_targets(x, a)), dict(thumb_call_targets(y, b))
            nested, nested_size = syms["ItemPartyParam_Get"]
            require(xc == {0x92: nested} and yc.keys() == xc.keys(), "item parameter call")
            nested_code = arm9_code(build_arm9, build_base, nested, nested_size)
            nested_ref = arm9_code(target_arm9, target_base, yc[0x92], nested_size)
            require(normalize_thumb_calls(nested_code) == normalize_thumb_calls(nested_ref), "item parameter helper")

    return {"routine_bytes": size, "normalized_instruction_bytes": size - 4,
            "rate_table_bytes": rate_table_size, "direct_call_sites": len(CALLS),
            "direct_overlay_helpers": 5, "overlay_helper_bytes": helper_bytes,
            "overlay_helper_call_sites": helper_calls, "division_helper_bytes": division_size,
            "item_arm9_helpers": len(item_helpers) + 1, "item_archive_table_bytes": table_size,
            "scope": "Critical-hit routine, direct helpers and item lookup helpers. Other nested semantics and runtime remain unverified."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "reference", "elf"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    args = parser.parse_args()
    print(json.dumps(verify(args.build, args.reference, args.elf, args.nm), indent=2))


if __name__ == "__main__":
    main()
