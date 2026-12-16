#!/usr/bin/env python3
"""Compare the native trainer AI code, script and tables in overlay 14."""
import argparse
from collections import defaultdict
import json
from pathlib import Path
import re
import struct

from audit_engine_patches import read_overlays
from verify_engine_reconstruction import match_relocated_thumb, thumb_call_targets


def verify(build, reference, clean, map_text):
    a, b, c = [read_overlays(path)[14] for path in (build, reference, clean)]
    if b != c:
        raise ValueError("Reference overlay 14 differs from clean Platinum")
    pattern = (r"^\s*([0-9a-fA-F]{8})\s+([0-9a-fA-F]{8})\s+"
               r"\.(\w+)\s+(\w+)\s+\(([^)]+)\)")
    symbols = [(int(addr, 16), int(size, 16), section, name, obj)
               for addr, size, section, name, obj in re.findall(pattern, map_text, re.M)]
    functions = [(addr, size, name) for addr, size, section, name, obj in symbols
                 if section == "text" and size and obj == "src_battle_trainer_ai_trainer_ai.c.o"]
    if not functions:
        raise ValueError("Missing trainer AI symbols")
    failures = []
    calls = defaultdict(set)
    call_sites = 0
    for addr, size, name in functions:
        offset = addr - a[0]
        x, y = a[3][offset:offset + size], b[3][offset:offset + size]
        if offset < 0 or len(x) != size or not match_relocated_thumb(x, y, offset, a, b):
            failures.append(name)
            continue
        left = dict(thumb_call_targets(x, addr))
        right = dict(thumb_call_targets(y, b[0] + offset))
        if left.keys() != right.keys():
            failures.append(name + " call sites")
            continue
        call_sites += len(left)
        for site, dest in left.items():
            other = right[site]
            if a[0] <= dest < a[0] + a[1] and b[0] <= other < b[0] + b[1]:
                if dest - a[0] != other - b[0]:
                    failures.append(name + " internal call")
            calls[dest].add(other)
    reverse = defaultdict(set)
    for dest, others in calls.items():
        for other in others:
            reverse[other].add(dest)
    if any(len(v) != 1 for v in calls.values()) or any(len(v) != 1 for v in reverse.values()):
        failures.append("inconsistent call target mapping")
    script_start = next(addr for addr, _, _, name, obj in symbols
                        if name == "gTrainerAITable" and obj == "trainer_ai_script.o") - a[0]
    script_end = next(addr for addr, _, _, name, obj in symbols
                      if name == "sWeightToPower" and obj == "src_battle_trainer_ai_trainer_ai.c.o") - a[0]
    if not 0 <= script_start < script_end <= min(a[1], b[1]):
        raise ValueError("Invalid trainer AI script range")
    script_exact = a[3][script_start:script_end] == b[3][script_start:script_end]
    tables = {}
    for addr, size, section, name, obj in symbols:
        if section != "rodata" or obj != "src_battle_trainer_ai_trainer_ai.c.o" or not size:
            continue
        offset = addr - a[0]
        x, y = a[3][offset:offset + size], b[3][offset:offset + size]
        if name == "sAICommandTable":
            exact = size % 4 == 0 and all(
                struct.unpack_from("<I", x, i)[0] - a[0]
                == struct.unpack_from("<I", y, i)[0] - b[0]
                for i in range(0, size, 4))
        else:
            exact = x == y
        tables[name] = exact
    return {"functions": len(functions), "function_failures": failures,
            "script_bytes": script_end - script_start, "script_exact": script_exact,
            "tables": tables, "call_sites": call_sites, "unique_call_targets": len(calls),
            "call_target_mapping_consistent": not any(len(v) != 1 for v in calls.values())
            and not any(len(v) != 1 for v in reverse.values())}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "reference", "clean", "map"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    report = verify(args.build, args.reference, args.clean, args.map.read_text())
    print(json.dumps(report, indent=2))
    if (report["function_failures"] or not report["script_exact"] or not report["tables"]
            or not all(report["tables"].values()) or not report["call_target_mapping_consistent"]):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
