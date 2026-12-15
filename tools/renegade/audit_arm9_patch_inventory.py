#!/usr/bin/env python3
"""Locate clean-to-reference ARM9 changes in reconstructed symbols.

Addresses are inferred from unique unchanged byte anchors. The map header
table is located independently using its first 96 bytes. This is a diagnostic
inventory and does not prove equivalence of compiled functions.
"""

import argparse
import bisect
from collections import Counter
import json
from pathlib import Path
import re
import subprocess

from verify_engine_reconstruction import arm9_image


def patch_groups(clean, target):
    if len(clean) != len(target):
        raise ValueError("Clean and target ARM9 sizes must agree")
    groups = []
    for offset, (a, b) in enumerate(zip(clean, target)):
        if a != b:
            if groups and offset - groups[-1][-1] <= 8:
                groups[-1].append(offset)
            else:
                groups.append([offset])
    return groups


def symbol_ranges(elf, nm):
    output = subprocess.check_output([nm, "-n", "-S", str(elf)], text=True)
    rows = []
    for line in output.splitlines():
        match = re.fullmatch(r"([0-9a-fA-F]+) ([0-9a-fA-F]+) \w (\S+)", line)
        if match:
            rows.append((int(match[1], 16) & ~1, int(match[2], 16), match[3]))
    return sorted(rows)


def anchor_shift(clean, target, rebuilt, offset):
    votes = Counter()
    for pos in range(max(0, offset - 80) & ~3, min(len(clean) - 16, offset + 80), 4):
        chunk = clean[pos:pos + 16]
        if target[pos:pos + 16] != chunk:
            continue
        found = rebuilt.find(chunk)
        if found >= 0 and rebuilt.find(chunk, found + 1) < 0:
            votes[found - pos] += 1
    return votes.most_common(1)[0] if votes else (None, 0)


def inventory(clean, target, rebuilt, base, symbols, map_address, map_count):
    map_offset = map_address - base
    signature = rebuilt[map_offset:map_offset + 96]
    reference_map = target.find(signature)
    if reference_map < 0 or target.find(signature, reference_map + 1) >= 0:
        raise ValueError("Map header signature is absent or ambiguous")
    if reference_map + map_count * 24 > len(target):
        raise ValueError("Map header table extends beyond ARM9")
    addresses = [row[0] for row in symbols]
    rows = []
    exact_data = {}
    map_size = map_count * 24
    if target[reference_map:reference_map + map_size] == rebuilt[map_offset:map_offset + map_size]:
        exact_data["sMapHeaders"] = (reference_map, map_size)
    for group in patch_groups(clean, target):
        offset = group[0]
        if reference_map <= offset and group[-1] < reference_map + map_count * 24:
            shift, votes, name = map_offset - reference_map, 0, "sMapHeaders"
            method = "table_offset"
        else:
            shift, votes = anchor_shift(clean, target, rebuilt, offset)
            name, method = None, "unmapped"
            if shift is not None:
                address = base + offset + shift
                index = bisect.bisect_right(addresses, address) - 1
                if index >= 0:
                    start, size, candidate = symbols[index]
                    if address < start + size:
                        name, method = candidate, "unique_byte_anchor"
                        ref_start = start - base - shift
                        rebuilt_start = start - base
                        if (ref_start >= 0 and
                            target[ref_start:ref_start + size] == rebuilt[rebuilt_start:rebuilt_start + size]):
                            exact_data[name] = (ref_start, size)
        rows.append({"start": offset, "end": group[-1] + 1,
                     "changed_bytes": len(group), "symbol": name,
                     "mapping": method, "anchor_votes": votes})
    # Dense changed tables may lack a unique local anchor. Extend only
    # mappings whose entire symbol payload has already matched the target.
    for row in rows:
        if row["symbol"] is None:
            for name, (start, size) in exact_data.items():
                if start <= row["start"] and row["end"] <= start + size:
                    row.update(symbol=name, mapping="verified_table_range")
                    break
    return {"changed_bytes": sum(row["changed_bytes"] for row in rows),
            "groups": len(rows), "unmapped_groups": sum(row["symbol"] is None for row in rows),
            "map_header_count": map_count,
            "exact_data_symbols": sorted(exact_data),
            "note": "Groups join changed bytes separated by at most seven unchanged bytes. "
                    "Symbol attribution uses byte anchors or the map table and is diagnostic.",
            "patches": rows}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("clean", "target", "rebuilt", "elf", "names"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    clean_base, clean = arm9_image(args.clean)
    target_base, target = arm9_image(args.target)
    base, rebuilt = arm9_image(args.rebuilt)
    if clean_base != target_base:
        parser.error("Clean and target ARM9 load addresses must agree")
    symbols = symbol_ranges(args.elf, args.nm)
    maps = [address for address, _, name in symbols if name == "sMapHeaders"]
    if len(maps) != 1:
        parser.error("Expected one sMapHeaders symbol")
    report = inventory(clean, target, rebuilt, base, symbols, maps[0],
                       len(args.names.read_text().splitlines()))
    args.output.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({key: value for key, value in report.items() if key != "patches"}))


if __name__ == "__main__":
    main()
