#!/usr/bin/env python3
"""Execute the Hidden Power branch of TrainerAI_CalcDamage in both ROMs."""
import argparse
import json
from pathlib import Path
import re
import struct

from audit_engine_patches import read_overlays
from audit_symbol_relocations import symbols
from verify_hidden_power_battle import execute
from verify_hidden_power_field import expected


def verify(build, target, map_path):
    groups = symbols(map_path)
    rows = [r for r in groups["trainer_ai"] if r[3] == "TrainerAI_CalcDamage"]
    divs = re.findall(r'^\s*([0-9a-fA-F]{8})\s+[0-9a-fA-F]{8}\s+\.text\s+_s32_div_f\s',
                      map_path.read_text(), re.MULTILINE)
    if len(rows) != 1 or len(divs) != 1:
        raise ValueError("Missing or ambiguous symbols")
    entry, size = rows[0][:2]
    images = []
    for path, address, divide in ((build, entry, int(divs[0], 16)), (target, None, 0x020e1f6c)):
        base, _, _, data = read_overlays(path)[14]
        if address is None:
            address = base + 0x3264
        offset = address - base
        if size != 1016 or not 0 <= offset <= len(data) - size:
            raise ValueError("Routine outside overlay")
        code = data[offset:offset + size]
        # Check that the move comparison branches to the tested block.
        cmp_op, branch = struct.unpack_from("<HH", code, 0x86)
        displacement = branch & 255
        destination = 0x88 + 4 + 2 * (displacement if displacement < 128 else displacement - 256)
        if cmp_op != 0x2ded or branch & 0xff00 != 0xd000 or destination != 0x164:
            raise ValueError("Unexpected Hidden Power dispatch")
        images.append((code, address, None, divide))

    cases = 0
    for bits in range(4096):
        ivs = tuple((bits >> (2 * i)) & 3 for i in range(6))
        result = expected(ivs, True, True)
        for image in images:
            actual = execute(*image, ivs, 0, damage_path=True)
            if actual != result:
                raise ValueError(f"AI damage parameters differ for {ivs}: {actual} != {result}")
        cases += 1
    return {"matching_cases": cases, "total_cases": 4096,
            "scope": "Hidden Power power/type branch of TrainerAI_CalcDamage in both ROMs. IV reads and division modeled; subsequent damage scoring excluded."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "target", "map"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    print(json.dumps(verify(args.build, args.target, args.map), indent=2))


if __name__ == "__main__":
    main()
