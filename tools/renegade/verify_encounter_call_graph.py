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
from elf_code_compare import is_data_range, main_mapping_symbols, normalize_mapped_calls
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


def text_symbols(nm, path, clear_thumb=True):
    rows = subprocess.check_output([nm, "-S", "--defined-only", str(path)], text=True)
    return [(int(f[0], 16) & (~1 if clear_thumb else -1), int(f[1], 16), f[3])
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


def compare_external_arm9(build_arm9, target_arm9, symbols, external):
    """Find byte-identical ARM9 function bodies at paired call destinations.

    Relative calls are left intact. This is a byte comparison of each body,
    and does not establish equivalence of its callees.
    """
    (base, image), (other_base, other_image) = build_arm9, target_arm9
    by_address = defaultdict(list)
    for address, size, name in symbols:
        by_address[address].append((size, name))
    matches = []
    for address, destinations in sorted(external.items()):
        destination = next(iter(destinations))
        for size, name in by_address[address]:
            a, b = address - base, destination - other_base
            if (size > 0 and 0 <= a <= len(image) - size
                    and 0 <= b <= len(other_image) - size
                    and image[a:a + size] == other_image[b:b + size]):
                matches.append({"symbol": name, "bytes": size})
                break
    return matches


def compare_data_literals(x, y, address, destination, build_arm9, target_arm9, data_symbols, mappings):
    """Resolve differing data pointers only when the entire referenced object matches."""
    (base, image), (other_base, other_image) = build_arm9, target_arm9
    left, right = bytearray(x), bytearray(y)
    references = []
    for offset in range((-address) % 4, len(x) - 3, 4):
        if left[offset:offset + 4] == right[offset:offset + 4]:
            continue
        if ((destination + offset) % 4 or not is_data_range(mappings, address + offset, 4)):
            continue
        pointer = struct.unpack_from("<I", left, offset)[0]
        other = struct.unpack_from("<I", right, offset)[0]
        for start, size, name in data_symbols:
            if not start <= pointer < start + size:
                continue
            other_start = other - (pointer - start)
            a, b = start - base, other_start - other_base
            if (0 <= a <= len(image) - size and 0 <= b <= len(other_image) - size
                    and image[a:a + size] == other_image[b:b + size]):
                references.append({"symbol": name, "bytes": size, "offset": pointer - start})
                left[offset:offset + 4] = right[offset:offset + 4] = bytes(4)
                break
    return (left == right, references)


def compare_mapped_external_arm9(build_arm9, target_arm9, symbols, external, mappings, data_symbols=()):
    """Compare bodies using ELF code/data boundaries and collect nested call pairs."""
    (base, image), (other_base, other_image) = build_arm9, target_arm9
    by_address = defaultdict(list)
    for address, size, name in symbols:
        by_address[address].append((size, name))
    matches = []
    pairs = defaultdict(set)
    unmatched = []
    for address, destinations in sorted(external.items()):
        destination = next(iter(destinations))
        found = False
        for size, name in by_address[address]:
            a, b = address - base, destination - other_base
            if not (size > 0 and 0 <= a <= len(image) - size
                    and 0 <= b <= len(other_image) - size):
                continue
            x, left_calls = normalize_mapped_calls(image[a:a + size], address, address, mappings)
            y, right_calls = normalize_mapped_calls(other_image[b:b + size], destination, address, mappings)
            references = []
            if x != y and data_symbols:
                equal, references = compare_data_literals(
                    x, y, address, destination, build_arm9, target_arm9, data_symbols, mappings)
                if not equal:
                    continue
            elif x != y:
                continue
            if [p for p, _ in left_calls] != [p for p, _ in right_calls]:
                continue
            matches.append({"symbol": name, "bytes": size, "call_sites": len(left_calls),
                            "data_relocations": references})
            found = True
            for (_, left), (_, right) in zip(left_calls, right_calls):
                pairs[left].add(right)
            break
        if not found:
            unmatched.append({"build": hex(address), "target": hex(destination),
                              "symbols": [name for _, name in by_address[address]]})
    conflicts = [{"build": hex(a), "targets": [hex(x) for x in sorted(values)]}
                 for a, values in sorted(pairs.items())
                 if len(values | external.get(a, set())) > 1]
    report = {"matched_bodies": matches, "nested_call_sites": sum(m["call_sites"] for m in matches),
              "distinct_nested_targets": len(pairs), "target_mapping_conflicts": conflicts,
              "unmatched_targets": unmatched}
    return report, pairs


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
    symbols = text_symbols(nm, elf)
    rng_symbols = [(a, s) for a, s, n in symbols if n == "LCRNG_Next"]
    if len(rng_symbols) != 1 or rng_symbols[0][1] != 36 or rng_symbols[0][0] not in external:
        raise ValueError("Missing or ambiguous LCRNG_Next call target")
    rng_address = rng_symbols[0][0]
    build_arm9, target_arm9 = arm9_image(build_path), arm9_image(target_path)
    compare_rng_routine(build_arm9, target_arm9, rng_address, next(iter(external[rng_address])))
    exact_external = compare_external_arm9(build_arm9, target_arm9, symbols, external)
    mappings = main_mapping_symbols(elf)
    data_symbols = [(a, s, n) for a, s, n in text_symbols(nm, elf, clear_thumb=False)
                    if s >= 4 and is_data_range(mappings, a, s)]
    mapped_external, nested = compare_mapped_external_arm9(
        build_arm9, target_arm9, symbols, external, mappings, data_symbols)
    if mapped_external["target_mapping_conflicts"]:
        raise ValueError("Conflicting nested ARM9 call targets")
    new_targets = {a: destinations for a, destinations in nested.items() if a not in external}
    if any(len(destinations) != 1 for destinations in new_targets.values()):
        raise ValueError("Ambiguous nested ARM9 call target")
    second_layer, deeper = compare_mapped_external_arm9(
        build_arm9, target_arm9, symbols, new_targets, mappings, data_symbols)
    if second_layer["target_mapping_conflicts"]:
        raise ValueError("Conflicting second-layer ARM9 call targets")
    for address, destinations in deeper.items():
        if len(destinations | nested.get(address, set()) | external.get(address, set())) > 1:
            raise ValueError(f"Conflicting cross-layer target at {address:#x}")
    return {"root_functions": len(ROOTS), "matched_functions": len(seen),
            "internal_call_sites": internal_calls, "external_call_sites": external_calls,
            "distinct_external_targets": len(external), "relocated_literals": relocated_literals,
            "unown_table": table_report, "rng_routine_bytes": 36,
            "byte_identical_external_arm9_functions": len(exact_external),
            "byte_identical_external_arm9_bodies": exact_external,
            "mapped_external_arm9": mapped_external,
            "second_layer_arm9": {"distinct_new_targets": len(new_targets), **second_layer},
            "scope": "Internal callees are compared within wild_encounters.c. LCRNG_Next is "
                     "compared with its verified seed relocation. ARM9 comparisons use ELF "
                     "ARM/Thumb/data boundaries, mask decoded call displacements and verify "
                     "relocated data references against complete referenced objects. Two external "
                     "layers are compared. Deeper callees and full behavior remain unverified."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("built", "target", "elf", "object"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    args = parser.parse_args()
    print(json.dumps(verify(args.built, args.target, args.elf, args.object, args.nm), indent=2))


if __name__ == "__main__":
    main()
