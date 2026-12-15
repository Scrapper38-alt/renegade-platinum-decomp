#!/usr/bin/env python3
"""Diagnose possible relocations in overlays unchanged by Renegade."""
import argparse
from collections import Counter
import json
from pathlib import Path
import struct

from audit_engine_patches import read_overlays


def thumb_call(data, offset, base):
    if offset + 4 > len(data):
        return None
    first, second = struct.unpack_from("<HH", data, offset)
    if first & 0xf800 != 0xf000 or second & 0xf800 not in (0xf800, 0xe800):
        return None
    delta = ((first & 0x7ff) << 12) | ((second & 0x7ff) << 1)
    if delta & 0x400000:
        delta -= 0x800000
    target = base + offset + 4 + delta
    return target & ~3 if second & 0xf800 == 0xe800 else target


def classify(build_base, build, target_base, target):
    """Classify aligned byte patterns without asserting instruction semantics."""
    if len(build) != len(target):
        return {"lengths": [len(build), len(target)], "skipped": True}
    counts = Counter()
    examples = []
    offset = 0
    while offset + 2 <= len(build):
        if offset % 4 == 0 and offset + 4 <= len(build):
            a = struct.unpack_from("<I", build, offset)[0]
            b = struct.unpack_from("<I", target, offset)[0]
            if (a != b and build_base <= (a & ~1) < build_base + len(build)
                    and b - a == target_base - build_base):
                counts["candidate_internal_pointer_bytes"] += 4
                offset += 4
                continue
        a = thumb_call(build, offset, build_base)
        b = thumb_call(target, offset, target_base)
        same_call_kind = (offset + 4 <= len(build)
                          and (struct.unpack_from("<H", build, offset + 2)[0] & 0xf800)
                          == (struct.unpack_from("<H", target, offset + 2)[0] & 0xf800))
        if a is not None and b is not None and same_call_kind:
            if build[offset:offset + 4] == target[offset:offset + 4]:
                counts["equal_bytes"] += 4
            elif a == b:
                counts["same_absolute_call_target_bytes"] += 4
            elif build_base <= a < build_base + len(build) and b - a == target_base - build_base:
                counts["candidate_internal_call_bytes"] += 4
            else:
                counts["unresolved_call_bytes"] += 4
            offset += 4
            continue
        if build[offset:offset + 2] == target[offset:offset + 2]:
            counts["equal_bytes"] += 2
        else:
            counts["unexplained_bytes"] += 2
            if len(examples) < 12:
                examples.append({"offset": hex(offset), "build": build[offset:offset + 2].hex(),
                                 "target": target[offset:offset + 2].hex()})
        offset += 2
    if offset < len(build):
        counts["equal_bytes" if build[offset:] == target[offset:] else "unexplained_bytes"] += len(build) - offset
    return {"lengths": [len(build), len(target)], "counts": dict(counts), "examples": examples}


def audit(clean, build, target):
    if clean.keys() != build.keys() or clean.keys() != target.keys():
        raise ValueError("Overlay IDs differ")
    rows = {}
    base_build_only = []
    totals = Counter()
    for ident in sorted(clean):
        if clean[ident][3] != target[ident][3]:
            continue
        if len(build[ident][3]) != len(clean[ident][3]):
            base_build_only.append({
                "id": ident,
                "clean_length": len(clean[ident][3]),
                "build_length": len(build[ident][3]),
                "build_minus_clean_bytes": len(build[ident][3]) - len(clean[ident][3]),
            })
        row = classify(build[ident][0], build[ident][3], target[ident][0], target[ident][3])
        rows[str(ident)] = row
        totals.update(row.get("counts", {}))
    return {"clean_unchanged_overlays": len(rows),
            "base_build_only_differences": base_build_only,
            "different_length_overlays": [int(k) for k, v in rows.items() if v.get("skipped")],
            "pattern_byte_counts": dict(totals), "overlays": rows,
            "scope": "Halfword patterns in mixed code and data. Candidate relocations are not "
                     "semantic proofs. External calls and unexplained bytes need separate review."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("clean", "build", "target"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    result = audit(*(read_overlays(path) for path in (args.clean, args.build, args.target)))
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: v for k, v in result.items() if k != "overlays"}, indent=2))


if __name__ == "__main__":
    main()
