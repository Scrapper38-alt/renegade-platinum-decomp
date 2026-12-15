#!/usr/bin/env python3
"""Compare save table entries and their callback bodies with the US reference."""

import argparse
import json
from pathlib import Path
import struct

from compare_startup_rng import rng_addresses
from elf_code_compare import is_data_range, main_mapping_symbols, mapping_mode
from verify_encounter_call_graph import (
    compare_mapped_external_arm9, compare_rng_routine, compare_transitive_arm9, text_symbols,
    verified_state_anchors, verify_level_scratch_table, verify_mt_state,
)
from verify_engine_reconstruction import arm9_image, normalize_thumb_calls, thumb_literal_load


def verify(build_path, target_path, elf, nm, transitive=False):
    build, target = arm9_image(build_path), arm9_image(target_path)
    symbols = text_symbols(nm, elf)
    raw_symbols = text_symbols(nm, elf, clear_thumb=False)
    mappings = main_mapping_symbols(elf)

    def symbol(name, size):
        rows = [(a, s) for a, s, n in raw_symbols if n == name and s == size]
        if len(rows) != 1:
            raise ValueError(f"Missing or ambiguous {name}")
        return rows[0][0]

    def read(image, address, size):
        base, data = image
        offset = address - base
        if offset < 0 or offset + size > len(data):
            raise ValueError("Address outside ARM9")
        return data[offset:offset + size]

    routine = symbol("SaveTableEntry_BodySize", 0x38)
    a = bytearray(read(build, routine, 0x38))
    b = bytearray(read(target, 0x020251a4, 0x38))
    build_count, build_table = struct.unpack_from("<II", a, 0x30)
    target_count, target_table = struct.unpack_from("<II", b, 0x30)
    if build_count != symbol("gSaveTableSize", 4) or build_table != symbol("gSaveTable", 0x260):
        raise ValueError("Unexpected save table references")
    a[0x30:] = b[0x30:] = bytes(8)
    if normalize_thumb_calls(a) != normalize_thumb_calls(b):
        raise ValueError("Save table size routine differs")
    count = struct.unpack("<I", read(build, build_count, 4))[0]
    if count != 38 or read(build, build_count, 4) != read(target, target_count, 4):
        raise ValueError("Save table count differs")
    left = read(build, build_table, count * 16)
    right = read(target, target_table, count * 16)
    callbacks = {}
    for i in range(count):
        x = struct.unpack_from("<4I", left, i * 16)
        y = struct.unpack_from("<4I", right, i * 16)
        if x[:2] != y[:2]:
            raise ValueError(f"Save table entry {i} has different IDs")
        for p, q in zip(x[2:], y[2:]):
            if bool(p) != bool(q) or (p and (p & 1) != (q & 1)):
                raise ValueError(f"Save table callback type differs at {i}")
            if not p:
                continue
            p, q = p & ~1, q & ~1
            if not build[0] <= p < build[0] + len(build[1]) or not target[0] <= q < target[0] + len(target[1]):
                raise ValueError(f"Save table callback outside ARM9 at {i}")
            if mapping_mode(mappings, p) != "t" or (p in callbacks and callbacks[p] != {q}):
                raise ValueError(f"Conflicting save table callback at {i}")
            callbacks[p] = {q}
    data_symbols = [(a, s, n) for a, s, n in raw_symbols
                    if (s >= 4 or (s == 1 and n in ("gGameLanguage", "gGameVersion")))
                    and is_data_range(mappings, a, s)]
    # Locate the system object through the independently checked startup RNG.
    system = symbol("gSystem", 0x74)
    build_system = rng_addresses(build[1], build[0])["vblank"] - 0x2c
    target_system = rng_addresses(target[1], target[0])["vblank"] - 0x2c
    if system != build_system or not 0x02000000 <= target_system <= 0x02400000 - 0x74:
        raise ValueError("Unexpected system state address")
    anchors = {system + i: (target_system + i, f"gSystem+{i:#x}") for i in range(0x74)}

    # RecordMixedRNG_Init stores its argument through a relocated BSS pointer.
    rng_function = symbol("RecordMixedRNG_Init", 0x30)
    rng_state = symbol("sRNGCollection", 4)
    rng_codes, rng_pointers = [], []
    for image, address in ((build, rng_function), (target, 0x0202b3a8)):
        code = bytearray(read(image, address, 0x30))
        register, pointer = thumb_literal_load(code, 0x22)
        store = struct.unpack_from("<H", code, 0x24)[0]
        if register != 0 or store != 0x6004 or not 0x02000000 <= pointer <= 0x023ffffc or pointer % 4:
            raise ValueError("Unexpected record RNG state store")
        rng_pointers.append(pointer)
        code[0x2c:0x30] = bytes(4)
        rng_codes.append(normalize_thumb_calls(code))
    if rng_pointers[0] != rng_state or rng_codes[0] != rng_codes[1]:
        raise ValueError("Record RNG initialization differs")
    anchors[rng_state] = (rng_pointers[1], "sRNGCollection")
    bodies, nested = compare_mapped_external_arm9(build, target, symbols, callbacks, mappings, data_symbols, anchors)
    if bodies["target_mapping_conflicts"]:
        raise ValueError("Conflicting save table callback destinations")
    result = {"entries": count, "matching_id_and_block_pairs": count,
            "callback_slots": count * 2, "distinct_callbacks": len(callbacks),
            "matched_callback_bodies": len(bodies["matched_bodies"]),
            "nested_target_pairs": len(nested),
            "unmatched_callback_bodies": bodies["unmatched_targets"],
            "scope": "Entry IDs, block IDs and callback pointer correspondence are checked. Body matching "
                     "normalizes calls and verified data references. Nested callees and runtime behavior "
                     "are not verified by this tool."}
    if transitive:
        rng = symbol("LCRNG_Next", 36)
        compare_rng_routine(build, target, rng, 0x0201d2e8)
        more_anchors, _ = verified_state_anchors(build, target, symbols, rng, 0x0201d2e8, mappings)
        for address, value in more_anchors.items():
            if address in anchors and anchors[address][0] != value[0]:
                raise ValueError("Conflicting save table state anchors")
            anchors[address] = value
        anchors[build_count] = (target_count, "gSaveTableSize")
        anchors[build_table] = (target_table, "gSaveTable")
        level_anchors, _ = verify_level_scratch_table(build, target, symbols)
        anchors.update(level_anchors)
        mt_anchors, mt_evidence = verify_mt_state(build, target, symbols, mappings)
        for address, value in mt_anchors.items():
            if address in anchors and anchors[address][0] != value[0]:
                raise ValueError("Conflicting Mersenne Twister state anchors")
            anchors[address] = value
        graph = compare_transitive_arm9(build, target, symbols, callbacks, mappings, data_symbols, anchors)
        if graph["mapping_conflicts"] or any(layer["target_mapping_conflicts"] for layer in graph["layers"]):
            raise ValueError("Conflicting transitive save callback destinations")
        result["transitive"] = {
            "visited": graph["visited_targets"],
            "matched": sum(len(layer["matched_bodies"]) for layer in graph["layers"]),
            "unmatched_targets": [item for layer in graph["layers"] for item in layer["unmatched_targets"]],
            "mersenne_twister": mt_evidence,
            "scope": graph["scope"],
        }
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "target", "elf"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    parser.add_argument("--transitive", action="store_true", help="follow matched callback call targets")
    args = parser.parse_args()
    print(json.dumps(verify(args.build, args.target, args.elf, args.nm, args.transitive), indent=2))


if __name__ == "__main__":
    main()
