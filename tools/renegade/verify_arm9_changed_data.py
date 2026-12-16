#!/usr/bin/env python3
"""Verify the native data covering clean-to-target US ARM9 changes."""

import argparse
import json
from pathlib import Path
import struct
import subprocess

from audit_arm9_patch_inventory import patch_groups
from verify_engine_reconstruction import arm9_image, thumb_call_targets, thumb_literal_load
from verify_shiny_thumb import verify as verify_shiny
from verify_otid_retry import verify_cases


DATA_SYMBOLS = (
    "sMapHeaders", "sPokemonIconPaletteIndex", "sTMHMMoves",
    "sGameCornerPrizeData", "VeilstoneDeptStoreStock_3F_UP", "VeilstoneDeptStoreStock_3F_DOWN",
)


def unique_offset(image, payload):
    if not payload:
        raise ValueError("Empty symbol")
    offset = image.find(payload)
    if offset < 0 or image.find(payload, offset + 1) >= 0:
        raise ValueError("Target data is absent or ambiguous")
    return offset


def covers(group, spans):
    return any(start <= group[0] and group[-1] < end for start, end in spans)


def verify_otid_loop(code, address, rng_address):
    """Check that the OT-ID retry uses XOR < 8 and returns to the RNG draws."""
    calls = dict(thumb_call_targets(code, address))
    matches = []
    for offset in range(0, len(code) - 3, 2):
        compare, branch = struct.unpack_from("<HH", code, offset)
        if compare != 0x2808 or branch & 0xff00 != 0xd300:
            continue
        displacement = branch & 255
        if displacement >= 128:
            displacement -= 256
        retry = offset + 6 + displacement * 2
        if calls.get(retry) == rng_address and calls.get(retry + 6) == rng_address:
            matches.append(offset)
    if len(matches) != 1:
        raise ValueError("Missing or ambiguous OT-ID retry threshold")
    return matches[0]


def verify_otid_generation(build_base, build, target_base, target, elf, nm):
    rows = subprocess.check_output([nm, "-S", str(elf)], text=True).splitlines()
    def symbol_row(name):
        matches = [r.split() for r in rows if r.split()[-1:] == [name]]
        if len(matches) != 1 or len(matches[0]) != 4:
            raise ValueError(f"Missing or ambiguous symbol {name}")
        return matches[0]
    def symbol(name):
        return int(symbol_row(name)[0], 16) & ~1
    row = symbol_row("BoxPokemon_InitWith")
    address, size = int(row[0], 16) & ~1, int(row[1], 16)
    start = address - build_base
    target_start = 0x02073e18 - target_base
    if min(start, target_start) < 0:
        raise ValueError("OT-ID routine outside ARM9")
    build_loop = build[start:start + 0x80]
    target_loop = target[target_start:target_start + 0x80]
    # Check the compiler-specific setup used by the bounded retry interpreter.
    if (struct.unpack_from("<H", build_loop, 0x28)[0] != 0x900b
            or struct.unpack_from("<H", target_loop, 0x28)[0] != 0x900d
            or struct.unpack_from("<H", target_loop, 0x3c)[0] != 0x1c3e):
        raise ValueError("Unexpected OT-ID retry setup")
    mask_register, mask = thumb_literal_load(target, target_start + 0x3a)
    if mask_register != 7 or mask != 0xffff0000:
        raise ValueError("Unexpected OT-ID retry mask")
    build_compare = verify_otid_loop(build_loop, address, symbol("LCRNG_Next"))
    target_compare = verify_otid_loop(target_loop, 0x02073e18, 0x0201d2e8)
    cases = verify_cases(build_loop, address, symbol("LCRNG_Next"), build_compare,
                         target_loop, 0x02073e18, 0x0201d2e8, target_compare, mask)
    # The compiler uses different register allocation in this routine. Check
    # corresponding call sites and require repeated callees to map consistently.
    build_calls = list(thumb_call_targets(build[start:start + size], address))
    target_calls = list(thumb_call_targets(target[target_start:target_start + 0x22c], 0x02073e18))
    if len(build_calls) != len(target_calls) or len(build_calls) != 41:
        raise ValueError("Unexpected Pokémon initialization call count")
    destinations = {}
    for (_, left), (_, right) in zip(build_calls, target_calls):
        if left in destinations and destinations[left] != right:
            raise ValueError("Conflicting Pokémon initialization call targets")
        destinations[left] = right
    for name, reference in (("LCRNG_Next", 0x0201d2e8), ("BoxPokemon_SetValue", 0x02074c60)):
        if destinations.get(symbol(name)) != reference:
            raise ValueError(f"Unexpected Pokémon initialization call: {name}")
    return len(build_calls), cases


def verify(clean, target, built, elf, nm):
    clean_base, clean_image = arm9_image(clean)
    target_base, target_image = arm9_image(target)
    built_base, built_image = arm9_image(built)
    if clean_base != target_base:
        raise ValueError("Clean and target ARM9 load addresses differ")
    symbols = subprocess.check_output([nm, "-S", str(elf)], text=True)
    rows = []
    spans = []
    for wanted in DATA_SYMBOLS:
        matches = []
        for line in symbols.splitlines():
            fields = line.split()
            if len(fields) == 4 and (fields[3] == wanted or fields[3].startswith(wanted + "$")):
                matches.append((int(fields[0], 16), int(fields[1], 16), fields[3]))
        if len(matches) != 1:
            raise ValueError(f"Missing or ambiguous build symbol {wanted}")
        address, size, name = matches[0]
        start = address - built_base
        if size <= 0 or start < 0 or start + size > len(built_image):
            raise ValueError(f"Symbol outside ARM9: {name}")
        offset = unique_offset(target_image, built_image[start:start + size])
        spans.append((offset, offset + size))
        rows.append({"symbol": name, "bytes": size, "build": hex(address),
                     "target": hex(target_base + offset)})

    groups = patch_groups(clean_image, target_image)
    data_groups = [group for group in groups if covers(group, spans)]
    remaining = [group for group in groups if not covers(group, spans)]
    # The sole remaining group is the shiny threshold instruction.
    if (len(remaining) != 1 or remaining[0] != [0x75e50]
            or clean_image[0x75e50:0x75e52] != bytes.fromhex("0828")
            or target_image[0x75e50:0x75e52] != bytes.fromhex("8028")):
        raise ValueError("Unaccounted ARM9 patch groups: " + str([hex(g[0]) for g in remaining]))
    shiny_cases = verify_shiny(target, built, elf, nm)
    otid_calls, otid_cases = verify_otid_generation(built_base, built_image, target_base, target_image, elf, nm)
    return {"data_symbols": rows, "data_bytes_compared": sum(row["bytes"] for row in rows),
            "patch_groups": len(groups), "data_patch_groups": len(data_groups),
            "shiny_patch_groups": len(remaining), "shiny_xor_cases": shiny_cases,
            "otid_retry_threshold": 8, "otid_retry_cases": otid_cases, "pokemon_init_call_pairs": otid_calls,
            "unaccounted_patch_groups": 0,
            "scope": "Clean-to-target ARM9 changed groups. Data is matched in full by unique payload. "
                     "This does not establish equivalence of all compiled ARM9 code."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("clean", "target", "built", "elf"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    result = verify(args.clean, args.target, args.built, args.elf, args.nm)
    encoded = json.dumps(result, indent=2) + "\n"
    if args.output:
        args.output.write_text(encoded)
    else:
        print(encoded, end="")


if __name__ == "__main__":
    main()
