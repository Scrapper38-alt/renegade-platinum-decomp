#!/usr/bin/env python3
"""Compare the walking friendship routines with the US Complete reference."""
import argparse
import json
from pathlib import Path
import re
import struct

from audit_engine_patches import read_overlays
from audit_symbol_relocations import symbols
from verify_engine_reconstruction import arm9_image, normalize_thumb_calls, thumb_call_targets


def read_at(image, base, address, size):
    offset = address - base
    if offset < 0 or offset + size > len(image):
        raise ValueError("Address outside image")
    return image[offset:offset + size]


def compare_code(left, right, left_address, right_address, expected_calls, literals=()):
    """Compare instructions, checking each relocated call and specified literal."""
    if len(left) != len(right):
        raise ValueError("Different function sizes")
    a, b = bytearray(left), bytearray(right)
    calls_a = dict(thumb_call_targets(left, left_address))
    calls_b = dict(thumb_call_targets(right, right_address))
    if calls_a.keys() != calls_b.keys() or set(calls_a) != set(expected_calls):
        raise ValueError("Unexpected call sites")
    for offset, (source, target) in expected_calls.items():
        if (calls_a[offset], calls_b[offset]) != (source, target):
            raise ValueError(f"Unexpected call destination at {offset:#x}")
    for offset, source, target in literals:
        if (struct.unpack_from("<I", a, offset)[0],
                struct.unpack_from("<I", b, offset)[0]) != (source, target):
            raise ValueError(f"Unexpected literal at {offset:#x}")
        a[offset:offset + 4] = b[offset:offset + 4] = bytes(4)
    if normalize_thumb_calls(a) != normalize_thumb_calls(b):
        raise ValueError("Function instructions differ")


def verify(build, reference, linkmap):
    groups = symbols(linkmap)

    def symbol(group, name):
        found = [(a, size) for a, size, _, n, _ in groups[group] if n == name]
        if len(found) != 1:
            raise ValueError(f"Missing or ambiguous symbol {name}")
        return found[0]

    def runtime_symbol(name):
        found = set(int(address, 16) for address in re.findall(
            r"^\s*([0-9A-Fa-f]{8})\s+[0-9A-Fa-f]{8}\s+\.text\s+" +
            re.escape(name) + r"\s", linkmap.read_text(), re.M))
        if len(found) != 1:
            raise ValueError(f"Missing or ambiguous runtime symbol {name}")
        return found.pop()

    bb, bi = arm9_image(build)
    tb, ti = arm9_image(reference)
    bo, to = read_overlays(build)[5], read_overlays(reference)[5]
    main = lambda name: symbol("main", name)[0]
    # Reference addresses are for v1.3.0 Complete US Rev 0. The function
    # bodies and their call destinations are checked before accepting them.
    routines = [
        ("Field_UpdateFriendship", "overlay5", 0x021d2b2c, {
            0x06: ("SaveData_GetVarsFlags", 0x020507e4),
            0x0c: ("SystemVars_GetFriendshipStepCount", 0x0206b44c),
            0x20: ("SystemVars_SetFriendshipStepCount", 0x0206b45c)}),
        ("Field_CalculateFriendship", "overlay5", 0x021d2b54, {
            0x06: ("SaveData_GetParty", 0x0207a268),
            0x10: ("MapHeader_GetMapLabelTextID", 0x0203a138),
            0x1a: ("Party_GetCurrentCount", 0x0207a0f8),
            0x2a: ("Party_GetPokemonBySlotIndex", 0x0207a0fc),
            0x32: ("Pokemon_UpdateFriendship", 0x02075c74)}),
        ("Pokemon_UpdateFriendship", "main", 0x02075c74, {
            0x0e: ("LCRNG_Next", 0x0201d2e8),
            0x1e: ("Pokemon_GetValue", 0x02074470),
            0x34: ("Pokemon_GetValue", 0x02074470),
            0x40: ("Item_LoadParam", 0x0207cff0),
            0x50: ("Pokemon_GetValue", 0x02074470),
            0x84: ("Pokemon_GetValue", 0x02074470),
            0x9c: ("Pokemon_GetValue", 0x02074470),
            0xba: ("_s32_div_f", 0x020e1f6c),
            0xe8: ("Pokemon_SetValue", 0x02074b30)})]
    results = {}
    for name, group, target, calls in routines:
        address, size = symbol(group, name)
        if group == "main":
            left = read_at(bi, bb, address, size)
            right = read_at(ti, tb, target, size)
        else:
            left = read_at(bo[3], bo[0], address, size)
            right = read_at(to[3], to[0], target, size)
        pairs = {}
        for offset, (callee, destination) in calls.items():
            source = runtime_symbol(callee) if callee == "_s32_div_f" else main(callee)
            pairs[offset] = source, destination
        literals = []
        if name == "Pokemon_UpdateFriendship":
            table, table_size = symbol("main", "sFriendshipChangeTable")
            target_table = 0x020f05a0
            if table_size != 30 or read_at(bi, bb, table, table_size) != read_at(ti, tb, target_table, table_size):
                raise ValueError("Friendship change table differs")
            literals.append((0xf4, table, target_table))
        compare_code(left, right, address, target, pairs, literals)
        results[name] = {"matching_instruction_bytes": size, "checked_call_sites": len(pairs)}
    seed, _ = symbol("main.bss", "sLCRNGState")
    bss_base, _ = symbol("main.bss", "sCRC16Table")
    if seed != bss_base + 4:
        raise ValueError("Unexpected RNG state layout")
    target_bss_base = struct.unpack_from("<I", read_at(ti, tb, 0x0201d2e8, 36), 0x18)[0]
    # These instructions load a BSS base and access the seed at offset 4.
    if not 0x02000000 <= target_bss_base < 0x02400000:
        raise ValueError("Invalid reference RNG state address")
    rng_bytes = 0
    for name, target, literal in (
            ("LCRNG_GetSeed", 0x0201d2d0, 8),
            ("LCRNG_SetSeed", 0x0201d2dc, 8),
            ("LCRNG_Next", 0x0201d2e8, 0x18)):
        address, size = symbol("main", name)
        left = bytearray(read_at(bi, bb, address, size))
        right = bytearray(read_at(ti, tb, target, size))
        if (struct.unpack_from("<I", left, literal)[0],
                struct.unpack_from("<I", right, literal)[0]) != (bss_base, target_bss_base):
            raise ValueError(f"Unexpected RNG state pointer in {name}")
        left[literal:literal + 4] = right[literal:literal + 4] = bytes(4)
        if left != right:
            raise ValueError(f"{name} differs")
        rng_bytes += size
    return {"routines": results, "friendship_table_bytes": 30, "rng_bytes": rng_bytes,
            "scope": "Instruction and literal comparison. Other callees and historical RNG state are not executed."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build", type=Path)
    parser.add_argument("reference", type=Path)
    parser.add_argument("linkmap", type=Path)
    args = parser.parse_args()
    print(json.dumps(verify(args.build, args.reference, args.linkmap), indent=2))


if __name__ == "__main__":
    main()
