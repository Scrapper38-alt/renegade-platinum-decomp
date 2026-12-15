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
from verify_engine_reconstruction import arm9_image, normalize_arm_calls, normalize_thumb_calls, thumb_call_targets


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


def compare_network_overlays(pairs, symbols, build, target, rebuilt_path, target_path, system, target_system):
    """Check GTS callees exported by the Nintendo WFC and HTTP overlays."""
    by_address = defaultdict(list)
    for line in symbols.splitlines():
        fields = line.split()
        if len(fields) == 4 and fields[2] in ("T", "t"):
            by_address[int(fields[0], 16) & ~1].append((int(fields[1], 16), fields[3]))
    memory = {i: (len(build[i][3]) + overlay_bss(rebuilt_path, i),
                  len(target[i][3]) + overlay_bss(target_path, i)) for i in (4, 60)}
    matched, unresolved = [], []
    for address, other in pairs:
        found = False
        for size, name in by_address.get(address, ()):
            if name.startswith(("NintendoWFC_", "DWC_", "WCM_")):
                ident = 4
            elif name.startswith("HTTP_"):
                ident = 60
            else:
                continue
            left, right = build[ident], target[ident]
            offset = address - left[0]
            if (offset < 0 or offset != other - right[0] or offset + size > len(left[3])
                    or offset + size > len(right[3])):
                continue
            for mode in ("thumb", "arm"):
                def normalized(overlay, memory_size, system_address):
                    if mode == "thumb":
                        return normalize_function(overlay[3], offset, size, overlay[0], memory_size,
                                                  {system_address: 0x10000000})
                    if size % 4 or offset % 4:
                        return None
                    code = bytearray(normalize_arm_calls(overlay[3][offset:offset + size]))
                    for pos in range(0, size - 3, 4):
                        value = struct.unpack_from("<I", code, pos)[0]
                        if overlay[0] <= value < overlay[0] + memory_size:
                            struct.pack_into("<I", code, pos, value - overlay[0])
                        elif value == system_address:
                            struct.pack_into("<I", code, pos, 0x10000000)
                    return code

                a = normalized(left, memory[ident][0], system)
                b = normalized(right, memory[ident][1], target_system)
                if a is not None and a == b:
                    matched.append({"symbol": name, "overlay": ident, "mode": mode})
                    found = True
                    break
            if found:
                break
        if not found:
            unresolved.append([hex(address), hex(other)])
    return {"normalized_matches": len(matched), "matches": matched, "unresolved": unresolved}


def fp_sections(map_text):
    """Return ARM floating-point library section bounds from the linker map."""
    rows = re.findall(r"^\s*([0-9A-Fa-f]{8}) ([0-9A-Fa-f]{8}) \.text\s+\.text\s+\(FP_fastI_v5t_LE\.a [^)]*\)",
                      map_text, re.MULTILINE)
    return [(int(address, 16), int(address, 16) + int(size, 16))
            for address, size in rows if int(size, 16)]


def arm_entries(map_text):
    return {int(address, 16) for address in re.findall(
        r"^\s*([0-9A-Fa-f]{8}) 00000000 \.text\s+\$a\s+\(", map_text, re.MULTILINE)}


def bss_relocation_candidates(map_text, start, end, delta):
    """Infer a uniform BSS shift from gSystem. Target symbols are not available."""
    rows = re.findall(r"^\s*([0-9A-Fa-f]{8}) ([0-9A-Fa-f]{8}) \.bss\s+\w+\s+\(",
                      map_text, re.MULTILINE)
    return {pos: pos + delta for address, size in rows
            for lo, length in [(int(address, 16), int(size, 16))]
            if start <= lo < end and lo + length <= end
            for pos in range(lo + (lo % 2), lo + length, 2)}


def data_relocation_candidates(map_text, build_base, build, target_base, target, delta, extra_shift=8):
    """Find data symbols whose bytes match at the inferred layout displacement."""
    rows = re.findall(r"^\s*([0-9A-Fa-f]{8}) ([0-9A-Fa-f]{8}) \.(?:data|rodata)\s+\S+\s+\(",
                      map_text, re.MULTILINE)
    candidates = {}
    for address, size in rows:
        address, size = int(address, 16), int(size, 16)
        a = address - build_base
        if not (4 <= size <= 4096 and 0 <= a <= len(build) - size):
            continue
        data = build[a:a + size]
        for shift in (delta, delta + extra_shift):
            b = address + shift - target_base
            if 0 <= b <= len(target) - size and len(set(data)) > 2 and data == target[b:b + size]:
                candidates.update({pos: pos + shift for pos in range(address + address % 2, address + size, 2)})
                break
    return candidates


def text_ranges(map_text):
    rows = re.findall(r"^\s*([0-9A-Fa-f]{8}) ([0-9A-Fa-f]{8}) \.text\s+(\w+)\s+\(",
                      map_text, re.MULTILINE)
    return [(int(address, 16), int(address, 16) + int(size, 16), name)
            for address, size, name in rows if int(size, 16)]


def bss_start(map_text, base, end):
    rows = re.findall(r"^\s*([0-9A-Fa-f]{8}) ([0-9A-Fa-f]{8}) \.bss\s+\w+\s+\(",
                      map_text, re.MULTILINE)
    return min(int(address, 16) for address, size in rows
               if base <= int(address, 16) < end and int(size, 16))


def arm_call_targets(code, base):
    for offset in range(0, len(code) - 3, 4):
        instruction = struct.unpack_from("<I", code, offset)[0]
        if instruction & 0x0f000000 == 0x0b000000 and instruction >> 28 != 15:
            displacement = (instruction & 0xffffff) << 2
            if displacement & 0x2000000:
                displacement -= 0x4000000
            yield offset, base + offset + 8 + displacement


def collect_arm9_edges(pairs, symbols, build_base, build, target_base, target, sections, arm_code):
    sizes = defaultdict(list)
    for line in symbols.splitlines():
        fields = line.split()
        if len(fields) == 4 and fields[2] in ("T", "t"):
            sizes[int(fields[0], 16) & ~1].append(int(fields[1], 16))
    edges = set()
    checked = calls = 0
    skipped = []
    for address, other in sorted(pairs):
        if not (build_base <= address < build_base + len(build)
                and target_base <= other < target_base + len(target)):
            continue
        candidates = sizes.get(address, ())
        size = max(candidates, default=0)
        fp = next((end - address for start, end in sections if start <= address < end), 0)
        size = size or fp
        a, b = address - build_base, other - target_base
        if not size or a + size > len(build) or b + size > len(target):
            skipped.append([hex(address), hex(other)])
            continue
        decode = arm_call_targets if (address in arm_code or fp) and size % 4 == 0 else thumb_call_targets
        left = dict(decode(build[a:a + size], address))
        right = dict(decode(target[b:b + size], other))
        if left.keys() != right.keys():
            skipped.append([hex(address), hex(other)])
            continue
        checked += 1
        calls += len(left)
        edges.update((destination, right[offset]) for offset, destination in left.items())
    return checked, calls, edges, skipped


def compare_external_arm9(pairs, symbols, build_base, build, target_base, target, arm_sections=(),
                          known_literals=None, arm_code_entries=(), ranges=()):
    """Compare candidate ARM9 callees by symbol size, masking Thumb calls."""
    by_address = defaultdict(list)
    data_symbols = defaultdict(list)
    for line in symbols.splitlines():
        fields = line.split()
        if len(fields) == 4 and fields[2] in ("T", "t"):
            by_address[int(fields[0], 16) & ~1].append((int(fields[1], 16), fields[3]))
        elif len(fields) == 4 and fields[2] in ("D", "d", "R", "r"):
            data_symbols[int(fields[0], 16)].append(int(fields[1], 16))

    def arm_match(address, other):
        if not (build_base <= address < build_base + len(build)
                and target_base <= other < target_base + len(target)):
            return False
        for start, end in arm_sections:
            if start <= address < end and address % 4 == 0:
                size = end - address
                a, b = address - build_base, other - target_base
                if size % 4 == 0 and a + size <= len(build) and b + size <= len(target):
                    return normalize_arm_calls(build[a:a + size]) == normalize_arm_calls(target[b:b + size])
        return False

    def matches(address, other, seen):
        if known_literals and known_literals.get(address) == other:
            return True
        if (address, other) in seen:
            return True
        if arm_match(address, other):
            return True
        if len(seen) >= 8 or not (build_base <= address < build_base + len(build)
                                   and target_base <= other < target_base + len(target)):
            return False
        for size in data_symbols.get(address, ()):
            a, b = address - build_base, other - target_base
            if 4 <= size <= 4096 and a + size <= len(build) and b + size <= len(target):
                left, right = build[a:a + size], target[b:b + size]
                if left == right and len(set(left)) > 2:
                    return True
        for size, _ in function_candidates(address):
            a, b = address - build_base, other - target_base
            if size < 2 or a + size > len(build) or b + size > len(target):
                continue
            normalize = (normalize_arm_calls if address in arm_code_entries and size % 4 == 0
                         and address % 4 == other % 4 == 0 else normalize_thumb_calls)
            left = bytearray(normalize(build[a:a + size]))
            right = bytearray(normalize(target[b:b + size]))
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

    def function_candidates(address):
        if address in by_address:
            return by_address[address]
        containing = [(end - address, name) for start, end, name in ranges if start <= address < end]
        return [min(containing)] if containing else []

    matched, unresolved, outside = [], [], []
    literal_matches = arm_matches = 0
    for address, other in sorted(pairs):
        if not (build_base <= address < build_base + len(build)
                and target_base <= other < target_base + len(target)):
            outside.append([hex(address), hex(other)])
            continue
        candidates = function_candidates(address)
        for size, name in candidates:
            a, b = address - build_base, other - target_base
            if (size >= 2 and a + size <= len(build) and b + size <= len(target)
                    and normalize_thumb_calls(build[a:a + size])
                    == normalize_thumb_calls(target[b:b + size])):
                matched.append(name)
                break
        else:
            if arm_match(address, other):
                arm_matches += 1
            elif matches(address, other, set()):
                literal_matches += 1
            else:
                unresolved.append({"build": hex(address), "target": hex(other),
                                   "symbols": [name for _, name in candidates]})
    return {"normalized_matches": len(matched), "arm_library_matches": arm_matches,
            "referenced_symbol_matches": literal_matches,
            "unresolved": unresolved, "outside_arm9": outside}


def audit(target, rebuilt, map_path, elf, nm):
    build_overlays = read_overlays(rebuilt)
    target_overlays = read_overlays(target)
    build = build_overlays[94]
    reference = target_overlays[94]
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
    map_text = map_path.read_text(errors="replace")
    rows = re.findall(r"^\s*([0-9A-Fa-f]{8}) ([0-9A-Fa-f]{8}) \.text\s+(\w+)\s+\(src_gts_application_[^)]*\)",
                      map_text, re.MULTILINE)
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
    literals = {system: target_system, system + 0x494: target_system + 0x494, summary: target_summary}
    external_arm9 = compare_external_arm9(pairs, symbols, build_arm_base, build_arm,
                                          target_arm_base, target_arm, fp_sections(map_text), literals,
                                          arm_entries(map_text))
    # This second pass is explicitly tentative. Only the gSystem displacement
    # is known, so a uniform shift of other BSS symbols is an inference.
    bss_candidates = bss_relocation_candidates(map_text, bss_start(map_text, build_arm_base, build_overlays[4][0]),
                                               build_overlays[4][0],
                                               target_system - system)
    data_candidates = data_relocation_candidates(map_text, build_arm_base, build_arm,
                                               target_arm_base, target_arm, target_system - system,
                                               (target_summary - summary) - (target_system - system))
    remaining = {(int(row["build"], 16), int(row["target"], 16))
                 for row in external_arm9["unresolved"]}
    inferred = compare_external_arm9(remaining, symbols, build_arm_base, build_arm,
                                     target_arm_base, target_arm, fp_sections(map_text),
                                     {**literals, **bss_candidates, **data_candidates}, arm_entries(map_text))
    sections, arm_code, ranges = fp_sections(map_text), arm_entries(map_text), text_ranges(map_text)
    checked, call_count, edges, skipped = collect_arm9_edges(
        pairs, symbols, build_arm_base, build_arm, target_arm_base, target_arm, sections, arm_code)
    edge_strict = compare_external_arm9(edges, symbols, build_arm_base, build_arm,
                                        target_arm_base, target_arm, sections, literals, arm_code, ranges)
    edge_remaining = {(int(row["build"], 16), int(row["target"], 16))
                      for row in edge_strict["unresolved"]}
    edge_inferred = compare_external_arm9(edge_remaining, symbols, build_arm_base, build_arm,
                                          target_arm_base, target_arm, sections,
                                          {**literals, **bss_candidates, **data_candidates}, arm_code, ranges)
    network_pairs = [(int(a, 16), int(b, 16)) for a, b in external_arm9["outside_arm9"]]
    network = compare_network_overlays(network_pairs, symbols, build_overlays, target_overlays,
                                       rebuilt, target, system, target_system)
    return {"functions": len(rows), "normalized_matches": matched, "internal_calls": internal_calls,
            "external_calls": external_calls, "external_destination_pairs": len(external_pairs),
            "conflicting_external_destinations": conflicts, "failures": failures,
            "external_arm9": external_arm9,
            "inferred_layout_matches": (inferred["normalized_matches"] + inferred["arm_library_matches"]
                                        + inferred["referenced_symbol_matches"]),
            "remaining_after_layout_inference": inferred["unresolved"],
            "arm9_direct_edges": {
                "root_functions": checked, "call_instructions": call_count, "unique_targets": len(edges),
                "normalized_target_matches": edge_strict["normalized_matches"] + edge_strict["arm_library_matches"]
                    + edge_strict["referenced_symbol_matches"],
                "inferred_layout_matches": edge_inferred["normalized_matches"] + edge_inferred["arm_library_matches"]
                    + edge_inferred["referenced_symbol_matches"],
                "unresolved": edge_inferred["unresolved"], "outside_arm9": edge_inferred["outside_arm9"],
                "skipped_roots": skipped,
            },
            "network_overlays": network,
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
        for key in ("matches", "unresolved"):
            result["network_overlays"][key] = len(result["network_overlays"][key])
        result["remaining_after_layout_inference"] = len(result["remaining_after_layout_inference"])
        for key in ("unresolved", "outside_arm9", "skipped_roots"):
            result["arm9_direct_edges"][key] = len(result["arm9_direct_edges"][key])
    print(json.dumps(result, indent=2))
    if result["failures"] or result["conflicting_external_destinations"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
