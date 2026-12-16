#!/usr/bin/env python3
"""Audit selected overlay differences against the linked symbol map.

The target has no symbol map. A match proves equality of the referenced
initialized symbol bytes; BSS references are reported separately as evidence,
not as verified target symbol identities.
"""
import argparse
from bisect import bisect_right
from collections import Counter, defaultdict
from pathlib import Path
import re
import struct
import json

from audit_engine_patches import read_overlays
from audit_overlay_relocations import thumb_call


def symbols(path):
    groups = defaultdict(list)
    group = None
    for line in path.read_text().splitlines():
        heading = re.fullmatch(r"# \.([\w.]+)", line)
        if heading:
            group = heading[1]
            continue
        match = re.match(r"  ([0-9A-Fa-f]{8}) ([0-9A-Fa-f]{8}) (\.[\w.]+)\s+(\S+)\s+\(([^\n]+)\)", line)
        if match and group:
            address, size = int(match[1], 16), int(match[2], 16)
            if size:
                groups[group].append((address, size, match[3], match[4], match[5].strip()))
    return groups


def arm_mapping(path):
    """Read the linker mapping symbols that distinguish ARM code from data."""
    group = None
    points = {}
    for line in path.read_text().splitlines():
        heading = re.fullmatch(r"# \.([\w.]+)", line)
        if heading:
            group = heading[1]
        if group != "main":
            continue
        match = re.match(r"  ([0-9A-Fa-f]{8}) 00000000 \.text\s+\$([atd])(?:\s|$)", line)
        if match:
            points[int(match[1], 16)] = match[2]
    addresses = sorted(points)

    def mode(address):
        i = bisect_right(addresses, address) - 1
        return points[addresses[i]] if i >= 0 else None
    return mode


def relocated_sdk_symbol(root, target_start, main, sb, sd, tb, td, mode, known_bss=None):
    """Compare complete symbols with bounded ARM BL and literal relocations.

    A referenced symbol must itself compare in full. BSS, unknown pointers,
    Thumb instructions and changes to other instructions are rejected.
    """
    visited = set()

    def visit(symbol, start, depth):
        address, size, section, _, _ = symbol
        key = address, start
        if key in visited:
            return True
        minimum = 4 if section in (".data", ".rodata") else 8
        if depth > 6 or len(visited) >= 128 or not minimum <= size <= 4096:
            return False
        a, b = address - sb, start - tb
        if a < 0 or b < 0 or a + size > len(sd) or b + size > len(td):
            return False
        visited.add(key)
        source, target = sd[a:a + size], td[b:b + size]
        if source == target:
            return True
        if section not in (".text", ".data", ".rodata") or address % 4 or start % 4 or size % 4:
            return False
        for offset in range(0, size, 4):
            x, y = struct.unpack_from("<I", source, offset)[0], struct.unpack_from("<I", target, offset)[0]
            if x == y:
                continue
            kind = mode(address + offset) if section == ".text" else "d"
            if kind == "a" and x >> 24 == 0xeb and y >> 24 == 0xeb:
                def destination(word, pc):
                    delta = (word & 0xffffff) << 2
                    if delta & 0x2000000:
                        delta -= 0x4000000
                    return pc + 8 + delta
                sx = destination(x, address + offset)
                ty = destination(y, start + offset)
            elif kind == "d" and known_bss and known_bss(x, y):
                # This pair also occurs in an independently compared overlay.
                # The identity of the target BSS symbol remains inferred.
                continue
            elif kind == "d" and x & 1 == y & 1:
                sx, ty = x & ~1, y & ~1
            else:
                return False
            child = containing(main, sx)
            if not child or child[2] == ".bss":
                return False
            child_start = ty - (sx - child[0])
            if not visit(child, child_start, depth + 1):
                return False
        return True

    if not root or root[2] not in (".text", ".data", ".rodata") or not root[4].startswith(("lib", "MSL_C_NITRO_")):
        return False
    return visit(root, target_start, 0)


def containing(entries, address):
    return next((s for s in entries if s[0] <= address < s[0] + s[1]), None)


def bss_reference_match(pairs, symbols_bss):
    """Return a conservative, explicitly inferred BSS relocation predicate."""
    targets = defaultdict(set)
    for source, target in pairs:
        targets[source].add(target)
    anchors = sorted((source, next(iter(values))) for source, values in targets.items()
                     if len(values) == 1)
    addresses = [x for x, _ in anchors]
    conflicts = sorted(source for source, values in targets.items() if len(values) > 1)

    def matches(source, target):
        symbol = containing(symbols_bss, source)
        if not symbol:
            return False
        if source in targets:
            return targets[source] == {target}
        i = bisect_right(addresses, source)
        if not 0 < i < len(anchors):
            return False
        left, right = anchors[i - 1], anchors[i]
        if bisect_right(conflicts, left[0]) != bisect_right(conflicts, right[0]):
            return False
        return (right[0] - left[0] <= 0x8000
                and left[1] - left[0] == target - source == right[1] - right[0])

    return matches


def arm9(path):
    rom = path.read_bytes()
    offset, _, base, size = struct.unpack_from("<4I", rom, 0x20)
    return base, rom[offset:offset + size]


def overlay_bounds(path):
    rom = path.read_bytes()
    offset, size = struct.unpack_from("<II", rom, 0x50)
    return {entry[0]: (entry[1], entry[2], entry[3])
            for entry in struct.iter_unpack("<8I", rom[offset:offset + size])}


def symbol_bytes_equal(symbol, source_base, source, target_base, target, target_address):
    address, size = symbol[:2]
    a = address - source_base
    b = target_address - target_base
    # target_address denotes the start of the corresponding symbol.
    limit = 65536 if symbol[2] in (".rodata", ".data") else 4096
    minimum = 4 if symbol[2] in (".data", ".rodata") else 8
    return (minimum <= size <= limit and 0 <= a <= len(source) - size
            and 0 <= b <= len(target) - size
            and source[a:a + size] == target[b:b + size])


def other_overlay_candidates(row, names, groups, build, target):
    """Find byte-equal symbols without assuming which overlay is resident."""
    x, y = int(row["source"], 16), int(row["target"], 16)
    if (x & 1) != (y & 1):
        return []
    candidates = []
    for ident, group in enumerate(names):
        if ident == row["overlay"] or ident not in build or group not in groups:
            continue
        base, _, _, source = build[ident]
        tbase, _, _, target_data = target[ident]
        address = x & ~1
        if not base <= address < base + len(source):
            continue
        symbol = containing(groups[group], address)
        if not symbol or symbol[2] not in (".text", ".rodata", ".data"):
            continue
        start = (y & ~1) - (address - symbol[0])
        if symbol_bytes_equal(symbol, base, source, tbase, target_data, start):
            candidates.append({"overlay": ident, "symbol": symbol[3]})
    return candidates


def unexplained(a, base, b, target_base):
    """Yield the halfwords left by audit_overlay_relocations.classify."""
    p = 0
    while p + 2 <= len(a):
        if p % 4 == 0 and p + 4 <= len(a):
            x, y = struct.unpack_from("<I", a, p)[0], struct.unpack_from("<I", b, p)[0]
            if x != y and base <= (x & ~1) < base + len(a) and y - x == target_base - base:
                p += 4
                continue
        x, y = thumb_call(a, p, base), thumb_call(b, p, target_base)
        if (x is not None and y is not None
                and (struct.unpack_from("<H", a, p + 2)[0] & 0xf800)
                == (struct.unpack_from("<H", b, p + 2)[0] & 0xf800)):
            p += 4
            continue
        if a[p:p + 2] != b[p:p + 2]:
            yield p
        p += 2
    if p < len(a) and a[p:] != b[p:]:
        raise ValueError("Unexpected trailing byte")


def audit(clean_path, build_path, target_path, map_path, lsf_path):
    clean, build, target = map(read_overlays, (clean_path, build_path, target_path))
    groups = symbols(map_path)
    names = re.findall(r"^Overlay (\w+)", lsf_path.read_text(), re.M)
    main = groups["main"] + groups["main.bss"]
    mode = arm_mapping(map_path)
    sdk_cache = {}

    def sdk_equal(sym, start):
        key = sym, start
        if key not in sdk_cache:
            sdk_cache[key] = relocated_sdk_symbol(sym, start, main, sb, sd, tb, td, mode)
        return sdk_cache[key]
    source_bounds, target_bounds = map(overlay_bounds, (build_path, target_path))
    sb, sd = arm9(build_path)
    tb, td = arm9(target_path)
    rows = []
    pending_sdk = []
    bss_pairs = defaultdict(set)
    for ident in sorted(clean):
        if clean[ident][3] != target[ident][3]:
            continue
        base, _, _, a = build[ident]
        tbase, _, _, b = target[ident]
        if len(a) != len(b):
            continue
        bad = set(unexplained(a, base, b, tbase))
        for p in sorted({v & ~3 for v in bad}):
            if p + 4 > len(a):
                continue
            x, y = struct.unpack_from("<I", a, p)[0], struct.unpack_from("<I", b, p)[0]
            size = 2 * sum(p <= v < p + 4 for v in bad)
            kind, sym = "open", None
            if x >> 24 == 0xeb and y >> 24 == 0xeb:
                def dest(word, start):
                    delta = (word & 0xffffff) << 2
                    if delta & 0x2000000:
                        delta -= 0x4000000
                    return start + p + 8 + delta
                x, y = dest(x, base), dest(y, tbase)
                sym = containing(main, x)
                group = names[ident] if ident < len(names) else ""
                site = containing(groups[group], base + p)
                if sym and sym[2] == ".text" and site and site[2] == ".text":
                    dest_start = y - (x - sym[0])
                    if symbol_bytes_equal(sym, sb, sd, tb, td, dest_start):
                        kind = "arm_bl_symbol_equal"
                    elif sdk_equal(sym, dest_start):
                        kind = "arm_bl_sdk_relocated"
            else:
                sym = containing(main, x & ~1)
                if sym and sym[2] != ".bss":
                    dest_start = (y & ~1) - ((x & ~1) - sym[0])
                    if (x & 1) == (y & 1) and symbol_bytes_equal(sym, sb, sd, tb, td, dest_start):
                        kind = "arm9_pointer_symbol_equal"
                    elif (x & 1) == (y & 1) and sdk_equal(sym, dest_start):
                        kind = "arm9_pointer_sdk_relocated"
                elif sym and sym[2] == ".bss" and clean[ident][3][p:p + 4] == b[p:p + 4]:
                    kind = "bss_reference"
                    bss_pairs[(sym[3], x, y)].add(ident)
                if kind == "open" and ident < len(names):
                    group = names[ident]
                    local = containing(groups[group] + groups[group + ".bss"], x & ~1)
                    if local and local[2] != ".bss":
                        dest_start = y - (x - local[0])
                        if symbol_bytes_equal(local, base, a, tbase, b, dest_start):
                            kind, sym = "overlay_pointer_symbol_equal", local
                    elif local and local[2] == ".bss" and y - x == tbase - base and clean[ident][3][p:p + 4] == b[p:p + 4]:
                        sbeg, ssize, sbss = source_bounds[ident]
                        tbeg, tsize, tbss = target_bounds[ident]
                        if (sbeg + ssize <= (x & ~1) < sbeg + ssize + sbss
                                and tbeg + tsize <= (y & ~1) < tbeg + tsize + tbss):
                            kind, sym = "overlay_bss_reference", local
            row = {"overlay": ident, "offset": hex(p), "bytes": size, "kind": kind,
                   "source": hex(x), "target": hex(y), "symbol": sym[3] if sym else None}
            rows.append(row)
            if kind == "open" and sym and sym[2] in (".text", ".data", ".rodata"):
                start = (y & ~1) - ((x & ~1) - sym[0])
                is_bl = (struct.unpack_from("<I", a, p)[0] >> 24 == 0xeb
                         and struct.unpack_from("<I", b, p)[0] >> 24 == 0xeb)
                pending_sdk.append((row, sym, start, "arm_bl" if is_bl else "arm9_pointer"))
    known_bss = bss_reference_match({(x, y) for _, x, y in bss_pairs}, groups["main.bss"])
    bss_sdk_cache = {}
    for row, sym, start, category in pending_sdk:
        key = sym, start
        if key not in bss_sdk_cache:
            bss_sdk_cache[key] = relocated_sdk_symbol(
                sym, start, main, sb, sd, tb, td, mode, known_bss)
        if bss_sdk_cache[key]:
            row["kind"] = category + "_sdk_bss_inferred"
    # Overlay address ranges overlap. Check complete symbols in other
    # overlays and retain the candidate IDs without asserting residency.
    for row in rows:
        if row["kind"] != "open":
            continue
        candidates = other_overlay_candidates(row, names, groups, build, target)
        if candidates:
            row["kind"] = "other_overlay_symbol_candidate"
            row["candidates"] = candidates
    for row in rows:
        if row["kind"] == "bss_reference":
            key = row["symbol"], int(row["source"], 16), int(row["target"], 16)
            row["distinct_overlays"] = len(bss_pairs[key])
    return {"scope": "Only unexplained halfwords from the existing relocation audit. BSS identities and cross-overlay residency remain inferred.",
            "counts": dict(Counter({k: sum(r["bytes"] for r in rows if r["kind"] == k)
                                    for k in sorted({r["kind"] for r in rows})})),
            "sites": rows}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("clean", "build", "target", "map", "lsf"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    report = audit(args.clean, args.build, args.target, args.map, args.lsf)
    if args.output:
        args.output.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report["counts"], indent=2))


if __name__ == "__main__":
    main()
