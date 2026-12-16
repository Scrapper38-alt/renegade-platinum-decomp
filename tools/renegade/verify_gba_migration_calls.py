#!/usr/bin/env python3
"""Check GBA migration call destinations and relocated Thumb code in overlay 97."""

import argparse
import json
from pathlib import Path
import re
import struct

from audit_engine_patches import read_overlays
from verify_engine_reconstruction import arm9_image, normalize_thumb_calls, thumb_call_targets
from verify_gba_migration_tables import table_symbols

SIZES = {
    "GBABoxPokemon_GetLevel": 40,
    "GBABoxPokemon_GetData": 894,
    "GetGBASubstruct": 1242,
    "GBAPokemon_ConvertSpeciesToDS": 48,
    "GBADecryptBoxMon": 32,
    "GBAEncryptBoxMon": 32,
    "CalculateGBABoxMonChecksum": 134,
}
CALLS = {
    "GBABoxPokemon_GetLevel": {
        8: "GBABoxPokemon_GetData", 12: "GBAPokemon_ConvertSpeciesToDS",
        24: "GBABoxPokemon_GetData", 34: "Pokemon_GetSpeciesLevelAt",
    },
    "GBABoxPokemon_GetData": {
        0x1c: "GetGBASubstruct", 0x28: "GetGBASubstruct",
        0x34: "GetGBASubstruct", 0x40: "GetGBASubstruct",
        0x48: "GBADecryptBoxMon", 0x4e: "CalculateGBABoxMonChecksum",
        0x374: "GBAEncryptBoxMon",
    },
    "GetGBASubstruct": {12: "_u32_div_f"},
    "CalculateGBABoxMonChecksum": {
        12: "GetGBASubstruct", 26: "GetGBASubstruct",
        40: "GetGBASubstruct", 54: "GetGBASubstruct",
    },
}
EXTERNAL = {"Pokemon_GetSpeciesLevelAt": 34, "_u32_div_f": 484}


def external_symbol(mapping, name):
    matches = re.findall(r"(?m)^\s*([0-9a-fA-F]{8})\s+[0-9a-fA-F]{8}\s+\.text\s+" + name + r"\s", mapping)
    addresses = {int(value, 16) for value in matches}
    if len(addresses) != 1:
        raise ValueError("Missing or ambiguous external symbol " + name)
    return addresses.pop()


def verify(build, reference, build_arm9, reference_arm9, mapping):
    symbols = table_symbols(mapping, SIZES, "text")
    tables = table_symbols(mapping)
    base, _, _, image = build
    ref_base, _, _, ref = reference

    def build_code(name):
        address, size = symbols[name]
        offset = address - base
        if size != SIZES[name] or offset < 0 or offset + size > len(image):
            raise ValueError("Invalid build symbol " + name)
        return address, image[offset:offset + size]

    # Locate the entry point without assuming a fixed reference offset.
    _, entry = build_code("GBABoxPokemon_GetLevel")
    normalized = normalize_thumb_calls(entry)
    candidates = [
        offset for offset in range(0, len(ref) - len(entry) + 1, 2)
        if ref[offset:offset + 8] == entry[:8]
        and normalize_thumb_calls(ref[offset:offset + len(entry)]) == normalized
    ]
    if len(candidates) != 1:
        raise ValueError("Cannot uniquely locate GBABoxPokemon_GetLevel")
    targets = {"GBABoxPokemon_GetLevel": ref_base + candidates[0]}
    build_targets = {name: address for name, (address, _) in symbols.items()}
    build_targets.update({name: external_symbol(mapping, name) for name in EXTERNAL})
    pending = ["GBABoxPokemon_GetLevel"]
    checked = {}
    while pending:
        name = pending.pop()
        if name in checked:
            continue
        address, code = build_code(name)
        offset = targets[name] - ref_base
        if offset < 0 or offset + len(code) > len(ref):
            raise ValueError("Reference function outside overlay: " + name)
        other = ref[offset:offset + len(code)]
        left, right = bytearray(code), bytearray(other)
        if name == "GBAPokemon_ConvertSpeciesToDS":
            table_address, table_size = tables["sGBAToDSSpecies"]
            start = table_address - base
            if table_size != 576 or start < 0 or start + table_size > len(image):
                raise ValueError("Invalid species conversion table bounds")
            payload = image[start:start + table_size]
            ref_table = ref.find(payload)
            if ref_table < 0 or ref.find(payload, ref_table + 1) >= 0:
                raise ValueError("Cannot locate species conversion table")
            for pos, delta in ((40, 0), (44, 2)):
                if (struct.unpack_from("<I", left, pos)[0] != table_address + delta
                        or struct.unpack_from("<I", right, pos)[0] != ref_base + ref_table + delta):
                    raise ValueError("Species table pointer mismatch")
                right[pos:pos + 4] = left[pos:pos + 4]
        expected = CALLS.get(name, {})
        a = dict(thumb_call_targets(code, address))
        b = dict(thumb_call_targets(other, targets[name]))
        if a.keys() != b.keys() or a.keys() != expected.keys():
            raise ValueError("Unexpected call sites: " + name)
        for pos, callee in expected.items():
            if a[pos] != build_targets[callee]:
                raise ValueError("Unexpected build call: " + callee)
            if callee in targets and targets[callee] != b[pos]:
                raise ValueError("Inconsistent reference call: " + callee)
            targets[callee] = b[pos]
            left[pos:pos + 4] = right[pos:pos + 4] = bytes(4)
            if callee in SIZES:
                pending.append(callee)
        if left != right:
            raise ValueError("Unexplained instruction or data differences: " + name)
        checked[name] = {"bytes": len(code), "calls": len(expected)}
    if checked.keys() != SIZES.keys():
        raise ValueError("Incomplete migration call graph")
    for name, size in EXTERNAL.items():
        a = build_targets[name] - build_arm9[0]
        b = targets[name] - reference_arm9[0]
        if (min(a, b) < 0 or a + size > len(build_arm9[1]) or b + size > len(reference_arm9[1])
                or build_arm9[1][a:a + size] != reference_arm9[1][b:b + size]):
            raise ValueError("External routine differs: " + name)
    return {"routines": checked, "external_exact_bytes": EXTERNAL}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build", "reference", "map"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    result = verify(read_overlays(args.build)[97], read_overlays(args.reference)[97],
                    arm9_image(args.build), arm9_image(args.reference), args.map.read_text())
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
