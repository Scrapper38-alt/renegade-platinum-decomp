#!/usr/bin/env python3
"""Execute TrainerAI_MoveType for Hidden Power in both ROMs."""
import argparse
import json
from pathlib import Path
import re

from audit_engine_patches import read_overlays
from audit_symbol_relocations import symbols
from verify_engine_reconstruction import thumb_call_targets
from verify_hidden_power_battle import execute
from verify_hidden_power_field import expected


def verify(build, target, map_path):
    groups = symbols(map_path)
    rows = [r for r in groups["trainer_ai"] if r[3] == "TrainerAI_MoveType"]
    divs = re.findall(r'^\s*([0-9a-fA-F]{8})\s+[0-9a-fA-F]{8}\s+\.text\s+_s32_div_f\s',
                      map_path.read_text(), re.MULTILINE)
    if len(rows) != 1 or len(divs) != 1:
        raise ValueError("Missing or ambiguous symbols")
    entry, size = rows[0][:2]
    images = []
    for path, address, divide in ((build, entry, int(divs[0], 16)), (target, None, 0x020e1f6c)):
        base, _, _, data = read_overlays(path)[14]
        if address is None:
            address = base + 0x365c
        offset = address - base
        if size != 376 or not 0 <= offset <= len(data) - size:
            raise ValueError("Routine outside overlay")
        code = data[offset:offset + size]
        if dict(thumb_call_targets(code, address)).get(0x106) != divide:
            raise ValueError("Unexpected division target")
        images.append((code, address, None, divide))

    cases = 0
    for bits in range(4096):
        ivs = tuple((bits >> (2 * i)) & 3 for i in range(6))
        type_ = expected(ivs, False, True)[1]
        for attacker in range(4):
            for image in images:
                actual = execute(*image, ivs, attacker, ai_move=237)
                if actual != type_:
                    raise ValueError(f"AI type mismatch for {ivs}, attacker {attacker}: {actual} != {type_}")
            cases += 1
    return {"matching_cases": cases, "total_cases": 16384,
            "scope": "Hidden Power path of TrainerAI_MoveType, all low-two-bit IV combinations and four battlers. Division is modeled."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "target", "map"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    print(json.dumps(verify(args.build, args.target, args.map), indent=2))


if __name__ == "__main__":
    main()
