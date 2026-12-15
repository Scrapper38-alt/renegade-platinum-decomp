#!/usr/bin/env python3
"""Compare GTS functions in a build with the US Complete reference."""

import argparse
from collections import defaultdict
import json
from pathlib import Path
import re
import struct
import subprocess

from audit_engine_patches import read_overlays
from verify_engine_reconstruction import arm9_image, normalize_thumb_calls, thumb_call_targets


def overlay_bss(path, ident):
    with path.open("rb") as stream:
        stream.seek(0x50)
        offset, size = struct.unpack("<II", stream.read(8))
        if size % 32:
            raise ValueError("Invalid overlay table")
        stream.seek(offset)
        for _ in range(size // 32):
            row = struct.unpack("<8I", stream.read(32))
            if row[0] == ident:
                return row[3]
    raise ValueError(f"Missing overlay {ident}")


def normalize_function(data, offset, size, base, memory_size, external):
    code = bytearray(normalize_thumb_calls(data[offset:offset + size]))
    for pos in range((-offset) % 4, len(code) - 3, 4):
        value = struct.unpack_from("<I", code, pos)[0]
        if base <= value < base + memory_size:
            struct.pack_into("<I", code, pos, value - base)
        elif value in external:
            struct.pack_into("<I", code, pos, external[value])
    return code


def compare_external_arm9(pairs, symbols, build_base, build, target_base, target):
    """Compare candidate ARM9 callees by symbol size, masking Thumb calls."""
    by_address = defaultdict(list)
    for line in symbols.splitlines():
        fields = line.split()
        if len(fields) == 4 and fields[2] in ("T", "t"):
            by_address[int(fields[0], 16) & ~1].append((int(fields[1], 16), fields[3]))

    def matches(address, other, seen):
        if (address, other) in seen:
            return True
        if len(seen) >= 8 or not (build_base <= address < build_base + len(build)
                                   and target_base <= other < target_base + len(target)):
            return False
        for size, _ in by_address.get(address, ()):
            a, b = address - build_base, other - target_base
            if size < 2 or a + size > len(build) or b + size > len(target):
                continue
            left = bytearray(normalize_thumb_calls(build[a:a + size]))
            right = bytearray(normalize_thumb_calls(target[b:b + size]))
            for pos in range((-address) % 4, size - 3, 4):
                x = struct.unpack_from("<I", left, pos)[0]
                y = struct.unpack_from("<I", right, pos)[0]
                if (x != y and (x & 1) == (y & 1)
                        and matches(x & ~1, y & ~1, seen | {(address, other)})):
                    struct.pack_into("<I", left, pos, 0)
                    struct.pack_into("<I", right, pos, 0)
            if left == right:
                return True
        return False

    matched, unresolved, outside = [], [], []
    literal_matches = 0
    for address, other in sorted(pairs):
        if not (build_base <= address < build_base + len(build)
                and target_base <= other < target_base + len(target)):
            outside.append([hex(address), hex(other)])
            continue
        candidates = by_address[address]
        for size, name in candidates:
            a, b = address - build_base, other - target_base
            if (size >= 2 and a + size <= len(build) and b + size <= len(target)
                    and normalize_thumb_calls(build[a:a + size])
                    == normalize_thumb_calls(target[b:b + size])):
                matched.append(name)
                break
        else:
            if matches(address, other, set()):
                literal_matches += 1
            else:
                unresolved.append({"build": hex(address), "target": hex(other),
                                   "symbols": [name for _, name in candidates]})
    return {"normalized_matches": len(matched), "referenced_symbol_matches": literal_matches,
            "unresolved": unresolved, "outside_arm9": outside}


def audit(target, rebuilt, map_path, elf, nm):
    build = read_overlays(rebuilt)[94]
    reference = read_overlays(target)[94]
    build_memory = len(build[3]) + overlay_bss(rebuilt, 94)
    target_memory = len(reference[3]) + overlay_bss(target, 94)
    symbols = subprocess.check_output([nm, "-S", str(elf)], text=True)

    def symbol(name):
        rows = [line.split() for line in symbols.splitlines() if line.split()[-1:] == [name]]
        if len(rows) != 1:
            raise ValueError(f"Missing or ambiguous symbol {name}")
        return int(rows[0][0], 16) & ~1, int(rows[0][1], 16)

    system, _ = symbol("gSystem")
    summary, summary_size = symbol("gPokemonSummaryScreenApp")
    target_system, target_summary = 0x21bf67c, 0x20f410c
    build_arm_base, build_arm = arm9_image(rebuilt)
    target_arm_base, target_arm = arm9_image(target)
    # Verify the relocated summary descriptor against the target's three
    # function pointers. The system address is also used by the RNG literal.
    rng, _ = symbol("LCRNG_Next")
    if (struct.unpack_from("<I", build_arm, rng - build_arm_base + 24)[0] != system + 0x494
            or struct.unpack_from("<I", target_arm, 0x1d2e8 + 24)[0] != target_system + 0x494):
        raise ValueError("System relocation could not be verified")
    if summary_size != 16:
        raise ValueError("Unexpected summary descriptor size")
    desc = struct.unpack_from("<4I", build_arm, summary - build_arm_base)
    target_desc = struct.unpack_from("<4I", target_arm, target_summary - target_arm_base)
    for name, pointer, target_pointer in zip(
            ("PokemonSummaryScreen_Init", "PokemonSummaryScreen_Main", "PokemonSummaryScreen_Exit"),
            desc[:3], target_desc[:3]):
        address, size = symbol(name)
        if pointer != address | 1 or not target_pointer & 1:
            raise ValueError("Unexpected summary descriptor pointer")
        a = address - build_arm_base
        b = (target_pointer & ~1) - target_arm_base
        if normalize_thumb_calls(build_arm[a:a + 16]) != normalize_thumb_calls(target_arm[b:b + 16]):
            raise ValueError(f"Summary descriptor target differs for {name}")
    if desc[3] != target_desc[3]:
        raise ValueError("Summary descriptor terminator differs")

    build_external = {system: 0x10000000, summary: 0x10000004}
    target_external = {target_system: 0x10000000, target_summary: 0x10000004}
    rows = re.findall(r"^\s*([0-9A-Fa-f]{8}) ([0-9A-Fa-f]{8}) \.text\s+(\w+)\s+\(src_gts_application_[^)]*\)",
                      map_path.read_text(errors="replace"), re.MULTILINE)
    if not rows:
        raise ValueError("No GTS functions in linker map")
    failures = []
    external_pairs = defaultdict(set)
    internal_calls = external_calls = matched = 0
    for address, size, name in rows:
        offset, size = int(address, 16) - build[0], int(size, 16)
        if offset < 0 or offset + size > len(build[3]) or offset + size > len(reference[3]):
            raise ValueError(f"Function outside overlay: {name}")
        a = normalize_function(build[3], offset, size, build[0], build_memory, build_external)
        b = normalize_function(reference[3], offset, size, reference[0], target_memory, target_external)
        if a == b:
            matched += 1
        else:
            failures.append(name)
        calls = dict(thumb_call_targets(build[3][offset:offset + size], build[0] + offset))
        target_calls = dict(thumb_call_targets(reference[3][offset:offset + size], reference[0] + offset))
        if calls.keys() != target_calls.keys():
            failures.append(name + " call positions")
            continue
        for pos, destination in calls.items():
            other = target_calls[pos]
            if build[0] <= destination < build[0] + len(build[3]):
                internal_calls += 1
                if destination - build[0] != other - reference[0]:
                    failures.append(name + " internal call")
            else:
                external_calls += 1
                external_pairs[destination].add(other)
    conflicts = [hex(address) for address, values in external_pairs.items() if len(values) != 1]
    pairs = {(address, other) for address, values in external_pairs.items() for other in values}
    external_arm9 = compare_external_arm9(pairs, symbols, build_arm_base, build_arm,
                                          target_arm_base, target_arm)
    return {"functions": len(rows), "normalized_matches": matched, "internal_calls": internal_calls,
            "external_calls": external_calls, "external_destination_pairs": len(external_pairs),
            "conflicting_external_destinations": conflicts, "failures": failures,
            "external_arm9": external_arm9,
            "scope": "Same-offset GTS functions from the build linker map. Calls and known relocated "
                     "literals are normalized. Internal call destinations are checked. External "
                     "destinations are checked for consistency, not full behavioral equivalence."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("target", "rebuilt", "map", "elf"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    parser.add_argument("--details", action="store_true", help="Include unresolved external destinations")
    args = parser.parse_args()
    result = audit(args.target, args.rebuilt, args.map, args.elf, args.nm)
    if not args.details:
        for key in ("unresolved", "outside_arm9"):
            result["external_arm9"][key] = len(result["external_arm9"][key])
    print(json.dumps(result, indent=2))
    if result["failures"] or result["conflicting_external_destinations"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
