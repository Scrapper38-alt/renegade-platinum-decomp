#!/usr/bin/env python3
"""Compare named Thumb functions in overlays whose linked lengths differ.

Original addresses are taken from decompilation symbol names. Only complete
functions fitting before the next named target are considered. Relocations
are accepted only for calls to mapped function entries or identical absolute
destinations. This is a byte comparison with relocation checks, not a proof
of runtime equivalence.
"""
import argparse
from bisect import bisect_right
from collections import Counter
import json
from pathlib import Path
import re
import struct

from audit_engine_patches import read_overlays
from audit_overlay_relocations import thumb_call
from audit_symbol_relocations import symbols
from verify_engine_reconstruction import arm9_image

GROUPS = {61: "overlay61", 66: "overlay66", 97: "main_menu"}


def mapping_modes(path):
    """Read the linker's ARM, Thumb and data markers, including zero-size symbols."""
    groups = {}
    group = None
    for line in path.read_text().splitlines():
        heading = re.fullmatch(r"# \.([\w.]+)", line)
        if heading:
            group = heading[1]
        marker = re.match(r"  ([0-9A-Fa-f]{8}) 00000000 \.text\s+\$([atd])(?:\s|$)", line)
        if marker and group in GROUPS.values():
            groups.setdefault(group, {})[int(marker[1], 16)] = marker[2]
    return {group: (sorted(points), points) for group, points in groups.items()}


def mode_at(modes, address):
    addresses, points = modes
    index = bisect_right(addresses, address) - 1
    return points[addresses[index]] if index >= 0 else None


def named_objects(entries, ident, target_base, target_size):
    pattern = re.compile(rf"(?:Unk_)?ov{ident}_([0-9A-Fa-f]{{8}})$")
    result = []
    for address, size, _, name, _ in entries:
        match = pattern.fullmatch(name)
        if match:
            original = int(match[1], 16)
            if target_base <= original < target_base + target_size:
                result.append((address, original, size))
    return result


def bounded_bss_objects(entries, ident):
    """Infer intervening BSS symbols only between contiguous, equal-shift anchors."""
    pattern = re.compile(rf"(?:Unk_)?ov{ident}_([0-9A-Fa-f]{{8}})$")
    entries = sorted(entries)
    anchors = []
    for index, (address, size, _, name, _) in enumerate(entries):
        match = pattern.fullmatch(name)
        if match:
            anchors.append((index, address, int(match[1], 16)))
    result = []
    for (i, start, original), (j, end, next_original) in zip(anchors, anchors[1:]):
        if j == i + 1 or end - start != next_original - original or end - start > 256:
            continue
        cursor = start
        for address, size, _, _, _ in entries[i:j]:
            if address != cursor or size <= 0:
                break
            cursor += size
        else:
            if cursor == end:
                for address, size, _, _, _ in entries[i + 1:j]:
                    result.append((address, original + address - start, size))
    return result


def mapped_word(source, target, objects):
    if source == target:
        return True
    for address, original, size in objects:
        if address <= source < address + size and target - original == source - address:
            return True
    return False


def literal_relocations(source_address, target_address, source, target, overlay_base,
                        overlay_data, target_base, target_data, objects, modes, external_match=None):
    """Identify corresponding literal words referenced by PC-relative loads."""
    words = {}
    for offset in range(0, len(source) - 1, 2):
        mode = mode_at(modes, source_address + offset)
        if mode == "t":
            x = struct.unpack_from("<H", source, offset)[0]
            y = struct.unpack_from("<H", target, offset)[0]
            if x != y or x & 0xf800 != 0x4800:
                continue
            a = ((source_address + offset + 4) & ~3) + (x & 255) * 4
            b = ((target_address + offset + 4) & ~3) + (y & 255) * 4
        elif mode == "a" and (source_address + offset) % 4 == 0 and offset + 4 <= len(source):
            x = struct.unpack_from("<I", source, offset)[0]
            y = struct.unpack_from("<I", target, offset)[0]
            if x != y or x & 0x0f7f0000 != 0x051f0000:
                continue
            displacement = (x & 0xfff) * (1 if x & 0x800000 else -1)
            a = source_address + offset + 8 + displacement
            b = target_address + offset + 8 + displacement
        else:
            continue
        i, j = a - overlay_base, b - target_base
        if (i < 0 or j < 0 or i + 4 > len(overlay_data) or j + 4 > len(target_data)
                or mode_at(modes, a) != "d"):
            continue
        left = struct.unpack_from("<I", overlay_data, i)[0]
        right = struct.unpack_from("<I", target_data, j)[0]
        # A literal may also point to an ARM9 function, including a Thumb
        # function pointer. Preserve the instruction-set bit and require the
        # complete callee bytes to match before accepting a relocation.
        external = (external_match and (left & 1) == (right & 1)
                    and external_match(left & ~1, right & ~1))
        if mapped_word(left, right, objects) or external:
            relative = a - source_address
            if relative == b - target_address and 0 <= relative <= len(source) - 4:
                words[relative] = (left, right)
    return words


def named_functions(entries, ident, target_base, target_size):
    pattern = re.compile(rf"ov{ident}_([0-9A-Fa-f]{{8}})$")
    result = []
    for address, size, section, name, _ in entries:
        match = pattern.fullmatch(name)
        if section == ".text" and match:
            original = int(match[1], 16)
            if target_base <= original < target_base + target_size:
                result.append((address, original, size, name))
    return sorted(result, key=lambda row: row[1])


def arm_branch(word, address):
    if word & 0x0e000000 != 0x0a000000 or word >> 28 == 15:
        return None
    displacement = (word & 0xffffff) << 2
    if displacement & 0x2000000:
        displacement -= 0x4000000
    return address + 8 + displacement


def compare_function(source, target, source_address, target_address, destinations, literals=None, modes=None,
                     external_match=None):
    if len(source) != len(target):
        return False, 0
    calls = 0
    offset = 0
    while offset < len(source):
        if literals and offset in literals:
            offset += 4
            continue
        mode = mode_at(modes, source_address + offset) if modes else "t"
        if mode == "a":
            if (source_address + offset) % 4 or offset + 4 > len(source):
                return False, calls
            x = struct.unpack_from("<I", source, offset)[0]
            y = struct.unpack_from("<I", target, offset)[0]
            a, b = arm_branch(x, source_address + offset), arm_branch(y, target_address + offset)
            if a is not None or b is not None:
                if a is None or b is None or x >> 24 != y >> 24:
                    return False, calls
                internal = (source_address <= a < source_address + len(source)
                            and b - target_address == a - source_address)
                if (a != b and destinations.get(a) != b and not internal
                        and not (external_match and external_match(a, b))):
                    return False, calls
                calls += x != y
            elif x != y:
                return False, calls
            offset += 4
            continue
        if mode != "t":
            if source[offset:offset + 2] != target[offset:offset + 2]:
                return False, calls
            offset += 2
            continue
        a = thumb_call(source, offset, source_address)
        b = thumb_call(target, offset, target_address)
        if a is not None or b is not None:
            if (a is None or b is None
                    or source[offset + 3] & 0xf8 != target[offset + 3] & 0xf8):
                return False, calls
            internal = (source_address <= a < source_address + len(source)
                        and b - target_address == a - source_address)
            if (a != b and destinations.get(a) != b and not internal
                    and not (external_match and external_match(a, b))):
                return False, calls
            calls += source[offset:offset + 4] != target[offset:offset + 4]
            offset += 4
            continue
        if source[offset:offset + 2] == target[offset:offset + 2]:
            offset += 2
            continue
        return False, calls
    return True, calls


def external_arm9_match(build_image, target_image, main_symbols, mode=None):
    """Check a relocated call against the complete named build callee."""
    build_base, build_data = build_image
    target_base, target_data = target_image
    functions = {}
    for address, size, section, name, _ in main_symbols:
        if section == ".text" and 4 <= size <= 4096:
            functions.setdefault(address, []).append((size, name))
    cache = {}
    evidence = {}

    def thumb_relocated(root, target_start):
        """Check complete Thumb bodies and recursively validate changed calls."""
        visited = set()

        def visit(address, start, depth):
            key = address, start
            if key in visited:
                return True
            candidates = functions.get(address, [])
            if depth > 6 or len(visited) >= 128 or len(candidates) != 1:
                return False
            size, name = candidates[0]
            a, b = address - build_base, start - target_base
            if (size % 2 or not 0 <= a <= len(build_data) - size
                    or not 0 <= b <= len(target_data) - size
                    or not mode or mode(address) != "t"):
                return False
            visited.add(key)
            left, right = build_data[a:a + size], target_data[b:b + size]
            offset = 0
            while offset < size:
                if mode(address + offset) == "t":
                    x = thumb_call(left, offset, address)
                    y = thumb_call(right, offset, start)
                    if x is not None and y is not None:
                        if left[offset + 3] & 0xf8 != right[offset + 3] & 0xf8:
                            return False
                        if x != y and not visit(x, y, depth + 1):
                            return False
                        offset += 4
                        continue
                if left[offset:offset + 2] != right[offset:offset + 2]:
                    return False
                offset += 2
            return True

        return visit(root, target_start, 0)

    def matches(source, target):
        key = source, target
        if key not in cache:
            candidates = functions.get(source, [])
            result = False
            if len(candidates) == 1:
                size, name = candidates[0]
                a, b = source - build_base, target - target_base
                result = (0 <= a <= len(build_data) - size
                          and 0 <= b <= len(target_data) - size
                          and build_data[a:a + size] == target_data[b:b + size])
                if not result and mode and 0 <= a <= len(build_data) - size and 0 <= b <= len(target_data) - size:
                    result = thumb_relocated(source, target)
                if result:
                    evidence[key] = {"name": name, "bytes": size,
                                     "build": hex(source), "target": hex(target)}
            cache[key] = result
        return cache[key]

    return matches, evidence


def audit(build, target, groups, modes=None, external_match=None):
    report = {}
    for ident, group in GROUPS.items():
        base, _, _, data = build[ident]
        target_base, _, _, target_data = target[ident]
        functions = named_functions(groups[group], ident, target_base, len(target_data))
        destinations = {address: original for address, original, _, _ in functions}
        objects = named_objects(groups[group] + groups.get(group + ".bss", []),
                                ident, target_base, len(target_data) + 0x10000)
        counts = Counter()
        unresolved = []
        inferred = []
        bss_objects = bounded_bss_objects(groups.get(group + ".bss", []), ident)
        for i, (address, original, size, name) in enumerate(functions):
            next_original = functions[i + 1][1] if i + 1 < len(functions) else target_base + len(target_data)
            a, b = address - base, original - target_base
            if (size % 2 or a < 0 or a + size > len(data) or b + size > len(target_data)
                    or original + size > next_original):
                counts["excluded_functions"] += 1
                continue
            left, right = data[a:a + size], target_data[b:b + size]
            literals = None
            if modes and group in modes:
                literals = literal_relocations(address, original, left, right, base, data,
                                               target_base, target_data, objects, modes[group],
                                               external_match)
            ok, calls = compare_function(left, right, address, original, destinations, literals,
                                         modes.get(group) if modes else None, external_match)
            if ok:
                counts["matched_functions"] += 1
                counts["matched_bytes"] += size
                counts["relocated_calls"] += calls
            else:
                if bss_objects and modes and group in modes:
                    literals = literal_relocations(address, original, left, right, base, data,
                                                   target_base, target_data, objects + bss_objects,
                                                   modes[group], external_match)
                    inferred_ok, _ = compare_function(left, right, address, original, destinations,
                                                       literals, modes[group], external_match)
                else:
                    inferred_ok = False
                if inferred_ok:
                    counts["inferred_functions"] += 1
                    inferred.append(name)
                else:
                    counts["unresolved_functions"] += 1
                    unresolved.append(name)
        report[str(ident)] = {"counts": dict(counts), "unresolved": unresolved,
                              "inferred_bss": inferred}
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build", type=Path)
    parser.add_argument("target", type=Path)
    parser.add_argument("map", type=Path)
    args = parser.parse_args()
    groups = symbols(args.map)
    from audit_symbol_relocations import arm_mapping
    match, evidence = external_arm9_match(arm9_image(args.build), arm9_image(args.target),
                                          groups["main"], arm_mapping(args.map))
    report = audit(read_overlays(args.build), read_overlays(args.target),
                   groups, mapping_modes(args.map), match)
    report["arm9_callee_evidence"] = list(evidence.values())
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
