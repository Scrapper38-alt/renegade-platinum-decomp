#!/usr/bin/env python3
"""Compare two native copy wrappers and their ARM helper after relocation."""
import argparse
import json
from pathlib import Path
import re
import struct

from verify_engine_reconstruction import arm9_image


def symbols(map_text):
    result = {}
    for address, size, name in re.findall(
            r'^\s*([0-9A-Fa-f]{8})\s+([0-9A-Fa-f]{8})\s+\.text\s+(\w+)\s',
            map_text, re.MULTILINE):
        result[name] = (int(address, 16), int(size, 16))
    return result


def compare(built, reference, clean, map_text):
    syms = symbols(map_text)
    helper, size = syms["MI_CpuCopy8"]
    images = [arm9_image(path) for path in (built, reference, clean)]

    def read(image, address, length):
        base, data = image
        offset = address - base
        if offset < 0 or offset + length > len(data):
            raise ValueError("Address outside ARM9")
        return data[offset:offset + length]

    result = {}
    for name in ("Mail_Copy", "BallCapsule_Copy"):
        address, length = syms[name]
        if length != 12:
            raise ValueError(f"Unexpected wrapper size for {name}")
        wrappers = [read(image, address, length) for image in images]
        # LDR r3, [pc, #4], MOVS r2, #size, BX r3, alignment, literal.
        if any(w[:2] != bytes.fromhex("014b") or w[4:6] != bytes.fromhex("1847")
               for w in wrappers):
            raise ValueError(f"Unexpected wrapper instructions for {name}")
        if not all(w[:8] == wrappers[0][:8] for w in wrappers):
            raise ValueError(f"Wrapper instructions differ for {name}")
        targets = [struct.unpack_from("<I", w, 8)[0] for w in wrappers]
        if targets[0] != helper or any(target & 3 for target in targets):
            raise ValueError("Unexpected helper address")
        bodies = [read(image, target, size) for image, target in zip(images, targets)]
        if not all(body == bodies[0] for body in bodies):
            raise ValueError("ARM helper bodies differ")
        result[name] = {"wrapper_instruction_bytes": 8, "helper_bytes": size,
                        "helper_addresses": [hex(t) for t in targets]}
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("built", "reference", "clean", "map"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    print(json.dumps(compare(args.built, args.reference, args.clean, args.map.read_text()), indent=2))


if __name__ == "__main__":
    main()
