#!/usr/bin/env python3
"""Compare named Thumb functions in overlays whose linked lengths differ.

Original addresses are taken from decompilation symbol names. Only complete
functions fitting before the next named target are considered. Relocations
are accepted only for calls to mapped function entries or identical absolute
destinations. This is a byte comparison with relocation checks, not a proof
of runtime equivalence.
"""
import argparse
from collections import Counter
import json
from pathlib import Path
import re

from audit_engine_patches import read_overlays
from audit_overlay_relocations import thumb_call
from audit_symbol_relocations import symbols

GROUPS = {61: "overlay61", 66: "overlay66", 97: "main_menu"}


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


def compare_function(source, target, source_address, target_address, destinations):
    if len(source) != len(target):
        return False, 0
    calls = 0
    offset = 0
    while offset < len(source):
        a = thumb_call(source, offset, source_address)
        b = thumb_call(target, offset, target_address)
        if a is not None or b is not None:
            if (a is None or b is None
                    or source[offset + 3] & 0xf8 != target[offset + 3] & 0xf8):
                return False, calls
            internal = (source_address <= a < source_address + len(source)
                        and b - target_address == a - source_address)
            if a != b and destinations.get(a) != b and not internal:
                return False, calls
            calls += source[offset:offset + 4] != target[offset:offset + 4]
            offset += 4
            continue
        if source[offset:offset + 2] == target[offset:offset + 2]:
            offset += 2
            continue
        return False, calls
    return True, calls


def audit(build, target, groups):
    report = {}
    for ident, group in GROUPS.items():
        base, _, _, data = build[ident]
        target_base, _, _, target_data = target[ident]
        functions = named_functions(groups[group], ident, target_base, len(target_data))
        destinations = {address: original for address, original, _, _ in functions}
        counts = Counter()
        unresolved = []
        for i, (address, original, size, name) in enumerate(functions):
            next_original = functions[i + 1][1] if i + 1 < len(functions) else target_base + len(target_data)
            a, b = address - base, original - target_base
            if (size % 2 or a < 0 or a + size > len(data) or b + size > len(target_data)
                    or original + size > next_original):
                counts["excluded_functions"] += 1
                continue
            left, right = data[a:a + size], target_data[b:b + size]
            ok, calls = compare_function(left, right, address, original, destinations)
            if ok:
                counts["matched_functions"] += 1
                counts["matched_bytes"] += size
                counts["relocated_calls"] += calls
            else:
                counts["unresolved_functions"] += 1
                unresolved.append(name)
        report[str(ident)] = {"counts": dict(counts), "unresolved": unresolved}
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build", type=Path)
    parser.add_argument("target", type=Path)
    parser.add_argument("map", type=Path)
    args = parser.parse_args()
    print(json.dumps(audit(read_overlays(args.build), read_overlays(args.target), symbols(args.map)), indent=2))


if __name__ == "__main__":
    main()
