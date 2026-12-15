#!/usr/bin/env python3
"""Inventory clean-to-target changes in the five US Renegade ARM9 overlays."""

import argparse
import json
from pathlib import Path
import struct

from audit_engine_patches import read_overlays
from audit_gts_overlay_relocation import audit as audit_gts

TYPE_POINTERS = (0x19e60, 0x19e64, 0x1a18c, 0x1a2b4, 0x1a300,
                 0x1a304, 0x1a780, 0x1a784, 0x1a788, 0x1a7d4)
TYPE_COLUMNS = (1, 2, 0, 0, 1, 2, 0, 1, 2, 0)


def differences(a, b):
    return [i for i, (x, y) in enumerate(zip(a, b)) if x != y]


def audit(clean, target):
    if clean.keys() != target.keys():
        raise ValueError("Overlay IDs differ")
    changed = [i for i in sorted(clean) if clean[i][3] != target[i][3]]
    if changed != [11, 16, 21, 73, 94]:
        raise ValueError(f"Unexpected changed overlays: {changed}")
    result = {}
    for ident in changed:
        a, b = clean[ident][3], target[ident][3]
        offsets = differences(a, b)
        if ident == 11:
            if len(a) != len(b) or offsets != list(range(0x290, 0x2a0)):
                raise ValueError("Unexpected move palette changes")
            details = {"region": "Fairy move palette", "changed_bytes": len(offsets)}
        elif ident == 16:
            allowed = {0x13090} | {pos + n for pos in TYPE_POINTERS for n in range(4)}
            if len(a) != len(b) or not set(offsets) <= allowed:
                raise ValueError("Unexpected battle overlay changes")
            chart = target[21][0] + len(clean[21][3])
            if any(struct.unpack_from("<I", b, pos)[0] != chart + column
                   for pos, column in zip(TYPE_POINTERS, TYPE_COLUMNS)):
                raise ValueError("Unexpected type chart pointers")
            if a[0x13090:0x13092] != bytes.fromhex("0828") or b[0x13090:0x13092] != bytes.fromhex("0028"):
                raise ValueError("Unexpected obedience comparison")
            details = {"region": "Obedience and type chart pointers", "changed_bytes": len(offsets),
                       "pointer_sites": len(TYPE_POINTERS)}
        elif ident == 21:
            if len(b) - len(a) != 992 or len(offsets) != 44 or not all(0xe400 <= i < 0xe478 for i in offsets):
                raise ValueError("Unexpected Pokédex overlay changes")
            if b[len(a) + 990:] != bytes.fromhex("ffff"):
                raise ValueError("Unexpected chart padding")
            details = {"region": "Type animation switch and appended type table",
                       "changed_bytes_in_original_range": len(offsets), "appended_table_bytes": 990,
                       "appended_padding_bytes": 2}
        elif ident == 73:
            if (len(a) != len(b) or offsets != [0xf54, 0xf55, 0x1588, 0x1589]
                or any(a[pos:pos + 2] != bytes.fromhex("ab01")
                       or b[pos:pos + 2] != bytes.fromhex("8500") for pos in (0xf54, 0x1588))):
                raise ValueError("Unexpected Rowan intro changes")
            details = {"region": "Intro species literals", "changed_bytes": len(offsets)}
        else:
            layout = audit_gts(clean[ident], target[ident])
            if layout["unexplained"]:
                raise ValueError("Unexplained GTS overlay differences")
            details = {"region": "GTS level window and layout relocations", "layout": layout}
        result[str(ident)] = details
    return {"overlay_count": len(clean), "unchanged_payloads": len(clean) - len(changed),
            "changed_payloads": result,
            "note": "This inventories clean-to-target patch regions. Verify the rebuilt routines "
                    "with verify_engine_reconstruction.py. Full overlay semantics remain unverified."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("clean", type=Path)
    parser.add_argument("target", type=Path)
    args = parser.parse_args()
    print(json.dumps(audit(read_overlays(args.clean), read_overlays(args.target)), indent=2))


if __name__ == "__main__":
    main()
