#!/usr/bin/env python3
"""Compare the native wild-encounter call graph with the US Complete reference."""

import argparse
from collections import defaultdict
import json
from pathlib import Path
import struct
import subprocess

from audit_engine_patches import read_overlays
from compare_startup_rng import rng_addresses
from verify_engine_reconstruction import arm9_image, normalize_thumb_calls, thumb_call_targets


# Entry points already identified in the reference by verify_engine_reconstruction.
ROOTS = {
    "ShouldGetRandomEncounter": 0x3688,
    "CheckEncounterRateSuccess": 0x379c,
    "WildEncounters_TryWildEncounter": 0x2c1c,
    "TryGenerateWildMon": 0x3c84,
    "InitEncounterFieldParams": 0x44f4,
    "GetGrassEncounterRate": 0x400c,
}


def text_symbols(nm, path):
    rows = subprocess.check_output([nm, "-S", "--defined-only", str(path)], text=True)
    return [(int(f[0], 16) & ~1, int(f[1], 16), f[3])
            for line in rows.splitlines() if len(f := line.split()) == 4 and f[2] in ("t", "T")]


def compare_unown_tables(build, target, table_offset):
    """Verify counts, relocated pointers and the bytes of every referenced form."""
    counts = (20, 1, 1, 1, 1, 1, 1, 2)
    for i, count in enumerate(counts):
        offset = table_offset + 8 * i
        n, p = struct.unpack_from("<II", build[3], offset)
        m, q = struct.unpack_from("<II", target[3], offset)
        a, b = p - build[0], q - target[0]
        if (n != count or m != count or a != b or a < 0
                or a + count > min(len(build[3]), len(target[3]))
                or build[3][a:a + count] != target[3][b:b + count]):
            raise ValueError(f"Unown form group {i} differs")
    return {"groups": len(counts), "form_entries": sum(counts)}


def compare_rng_routine(build_arm9, target_arm9, build_address, target_address):
    """Compare LCRNG_Next after checking its relocated state pointer."""
    routines = []
    for (base, image), address in ((build_arm9, build_address), (target_arm9, target_address)):
        offset = address - base
        code = bytearray(image[offset:offset + 36])
        if offset < 0 or len(code) != 36:
            raise ValueError("LCRNG_Next outside ARM9")
        # LDR r2, [r1, #4] reads the seed from the structure in the literal.
        if code[4:6] != bytes.fromhex("4a68"):
            raise ValueError("Unexpected LCRNG seed load")
        pointer = struct.unpack_from("<I", code, 24)[0]
        if pointer + 4 != rng_addresses(image, base)["rng"]:
            raise ValueError("LCRNG_Next does not read the InitRNG seed")
        code[24:28] = bytes(4)
        routines.append(code)
    if routines[0] != routines[1]:
        raise ValueError("LCRNG_Next instructions differ")


def verify(build_path, target_path, elf, obj, nm):
    build = read_overlays(build_path)[6]
    target = read_overlays(target_path)[6]
    object_symbols = {name: size for _, size, name in text_symbols(nm, obj)}
    functions = {}
    for address, size, name in text_symbols(nm, elf):
        if (object_symbols.get(name) == size and size > 0
                and build[0] <= address < address + size <= build[0] + len(build[3])):
            if address in functions:
                raise ValueError(f"Ambiguous function address {address:#x}")
            functions[address] = (name, size)
    by_name = {name: address for address, (name, _) in functions.items()}
    if not ROOTS.keys() <= by_name.keys():
        raise ValueError("Missing encounter entry point")
    tables = [(a, s) for a, s, n in text_symbols(nm, elf)
              if n == "WildEncounters_UnownTables" and build[0] <= a < build[0] + len(build[3])]
    if len(tables) != 1 or tables[0][1] != 64:
        raise ValueError("Missing or ambiguous Unown table")
    table_offset = tables[0][0] - build[0]
    table_report = compare_unown_tables(build, target, table_offset)
    pending = [(by_name[name], target[0] + offset) for name, offset in ROOTS.items()]
    seen = {}
    external = defaultdict(set)
    internal_calls = external_calls = relocated_literals = 0
    while pending:
        address, reference = pending.pop()
        if address in seen:
            if seen[address] != reference:
                raise ValueError("Conflicting encounter function mapping")
            continue
        seen[address] = reference
        name, size = functions[address]
        a, b = address - build[0], reference - target[0]
        if b < 0 or b + size > len(target[3]):
            raise ValueError(f"Reference function outside overlay: {name}")
        left, right = build[3][a:a + size], target[3][b:b + size]
        x, y = bytearray(normalize_thumb_calls(left)), bytearray(normalize_thumb_calls(right))
        if name == "AddWildMonToParty":
            # These literals point to the Unown table and its first pointer.
            for offset, delta in ((0xb8, 0), (0xbc, 4)):
                p = struct.unpack_from("<I", x, offset)[0]
                q = struct.unpack_from("<I", y, offset)[0]
                if (p != build[0] + table_offset + delta
                        or q != target[0] + table_offset + delta):
                    raise ValueError("Unexpected Unown table literal")
                x[offset:offset + 4] = y[offset:offset + 4] = bytes(4)
                relocated_literals += 1
        if x != y:
            raise ValueError(f"Encounter instructions differ: {name}")
        calls = dict(thumb_call_targets(left, address))
        reference_calls = dict(thumb_call_targets(right, reference))
        if calls.keys() != reference_calls.keys():
            raise ValueError(f"Call positions differ: {name}")
        for offset, destination in calls.items():
            other = reference_calls[offset]
            if destination in functions:
                if not target[0] <= other < target[0] + len(target[3]):
                    raise ValueError(f"Internal call leaves overlay: {name}")
                pending.append((destination, other))
                internal_calls += 1
            else:
                external[destination].add(other)
                external_calls += 1
    if any(len(values) != 1 for values in external.values()):
        raise ValueError("Inconsistent external call mapping")
    rng_symbols = [(a, s) for a, s, n in text_symbols(nm, elf) if n == "LCRNG_Next"]
    if len(rng_symbols) != 1 or rng_symbols[0][1] != 36 or rng_symbols[0][0] not in external:
        raise ValueError("Missing or ambiguous LCRNG_Next call target")
    rng_address = rng_symbols[0][0]
    compare_rng_routine(arm9_image(build_path), arm9_image(target_path),
                        rng_address, next(iter(external[rng_address])))
    return {"root_functions": len(ROOTS), "matched_functions": len(seen),
            "internal_call_sites": internal_calls, "external_call_sites": external_calls,
            "distinct_external_targets": len(external), "relocated_literals": relocated_literals,
            "unown_table": table_report, "rng_routine_bytes": 36,
            "scope": "Thumb calls and the two Unown table literals are normalized. Internal callees "
                     "are compared recursively within wild_encounters.c. LCRNG_Next is compared "
                     "with its verified seed relocation. Other external target pairs are checked "
                     "for consistency, not for callee equivalence."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("built", "target", "elf", "object"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    args = parser.parse_args()
    print(json.dumps(verify(args.built, args.target, args.elf, args.object, args.nm), indent=2))


if __name__ == "__main__":
    main()
