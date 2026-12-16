#!/usr/bin/env python3
"""Check honey-tree selection routines and encounter archive against the reference."""
import argparse
import json
from pathlib import Path
import re
import struct

from audit_engine_patches import read_overlays
from import_encounters import narc_members
from nds_diff import parse_fnt
from verify_engine_reconstruction import arm9_image, normalize_thumb_calls, thumb_call_targets
from verify_encounter_call_graph import compare_rng_routine


def find_unique(code, image, base):
    normalized = normalize_thumb_calls(code)
    matches = [i for i in range(0, len(image) - len(code) + 1, 2)
               if image[i:i + 2] == code[:2]
               and normalize_thumb_calls(image[i:i + len(code)]) == normalized]
    if len(matches) != 1:
        raise ValueError(f"Expected one matching routine, found {len(matches)}")
    return base + matches[0], image[matches[0]:matches[0] + len(code)]


def archive(path, name):
    rom = path.read_bytes()
    fnt, size = struct.unpack_from("<II", rom, 0x40)
    fat = struct.unpack_from("<I", rom, 0x48)[0]
    index = parse_fnt(rom, fnt, size)[name]
    start, end = struct.unpack_from("<II", rom, fat + index * 8)
    return rom[start:end]


def overlay_bytes(overlay, address, size):
    offset = address - overlay[0]
    if offset < 0 or offset + size > len(overlay[3]):
        raise ValueError("Address outside overlay")
    return overlay[3][offset:offset + size]


def verify_species_lookup(left, right, species_address):
    """Resolve the relocated tree-ID and encounter-table pointers."""
    code = overlay_bytes(left, species_address, 0x4c)
    target_address, other = find_unique(code[:0x48], right[3], right[0])
    calls = dict(thumb_call_targets(code[:0x48], species_address))
    target_calls = dict(thumb_call_targets(other, target_address))
    if calls.keys() != target_calls.keys() or 8 not in calls:
        raise ValueError("Unexpected species lookup calls")
    for pos in calls:
        if pos != 8 and calls[pos] != target_calls[pos]:
            raise ValueError("Species lookup external call differs")
    tree = overlay_bytes(left, calls[8], 0x24)
    target_tree = overlay_bytes(right, target_calls[8], 0x24)
    if normalize_thumb_calls(tree[:0x20]) != normalize_thumb_calls(target_tree[:0x20]):
        raise ValueError("Tree ID lookup differs")
    # Both functions end in a PC-relative literal referring to a local table.
    tree_ptr = struct.unpack_from("<I", tree, 0x20)[0]
    target_tree_ptr = struct.unpack_from("<I", target_tree, 0x20)[0]
    if overlay_bytes(left, tree_ptr, 21 * 4) != overlay_bytes(right, target_tree_ptr, 21 * 4):
        raise ValueError("Honey-tree map ID table differs")
    table_ptr = struct.unpack_from("<I", code, 0x48)[0]
    target_ptr = struct.unpack_from("<I", overlay_bytes(right, target_address, 0x4c), 0x48)[0]
    expected = struct.pack("<3I", 2, 3, 4)
    if overlay_bytes(left, table_ptr, 12) != expected or overlay_bytes(right, target_ptr, 12) != expected:
        raise ValueError("Honey-tree encounter table indexes differ")
    return calls[8], target_calls[8]


def verify_slather(left, right, arm_left, arm_right, text, tree_pair):
    """Check all calls in the routine that updates the saved tree state."""
    def symbol(name):
        rows = re.findall(rf"^  ([0-9A-Fa-f]{{8}}) ([0-9A-Fa-f]{{8}}) \.text\s+{name}\s+\(", text, re.M)
        if len(rows) != 1:
            raise ValueError(f"Missing or ambiguous symbol {name}")
        return tuple(int(value, 16) for value in rows[0])

    start, size = symbol("HoneyTree_SlatherTree")
    code = overlay_bytes(left, start, size)
    target_start, target_code = find_unique(code, right[3], right[0])
    calls = dict(thumb_call_targets(code, start))
    target_calls = dict(thumb_call_targets(target_code, target_start))
    if calls.keys() != target_calls.keys():
        raise ValueError("Slather call sites differ")
    local = dict([tree_pair])
    for name in ("GetTreeEncounterGroup", "GetTreeEncounterSlot",
                 "GetEncounterTableFromGroup", "GetShakesFromGroup", "IsMunchlaxTree"):
        address, size = symbol(name)
        destination, _ = find_unique(overlay_bytes(left, address, size), right[3], right[0])
        local[address] = destination
    checked = set()
    for offset, address in calls.items():
        destination = target_calls[offset]
        if address in local:
            if destination != local[address]:
                raise ValueError("Slather local call points to the wrong routine")
            continue
        # These three callees are checked separately by verify().
        if address in {symbol(n)[0] for n in ("LCRNG_Next", "_s32_div_f", "ErrorHandling_AssertFail")}:
            continue
        if address != destination:
            raise ValueError("Slather external call moved unexpectedly")
        if address in checked:
            continue
        rows = re.findall(rf"^  {address:08X} ([0-9A-Fa-f]{{8}}) \.text\s+\w+\s+\(", text, re.M | re.I)
        sizes = {int(value, 16) for value in rows if int(value, 16)}
        if len(sizes) != 1:
            raise ValueError(f"Missing external routine size at {address:#x}")
        length = sizes.pop()
        a, b = address - arm_left[0], destination - arm_right[0]
        if a < 0 or b < 0 or len(arm_left[1][a:a + length]) != length or arm_left[1][a:a + length] != arm_right[1][b:b + length]:
            raise ValueError(f"Slather external routine differs at {address:#x}")
        checked.add(address)
    return len(calls), len(checked)


def verify(build, target, link_map):
    left, right = read_overlays(build)[5], read_overlays(target)[5]
    arm_left, arm_right = arm9_image(build), arm9_image(target)
    text = link_map.read_text()
    routines = {"GetTreeEncounterGroup": 0x60, "GetTreeEncounterSlot": 0x54,
                "GetEncounterTableFromGroup": 0x14, "IsMunchlaxTree": 0x96,
                "GetShakesFromGroup": 0x98, "GetShakingValue": 0x24,
                "SixHoursSinceSlathered": 0x18}
    destinations = {}
    for name, size in routines.items():
        matches = re.findall(rf"^  ([0-9A-Fa-f]{{8}}) ([0-9A-Fa-f]{{8}}) \.text\s+{name}\s+\(src_overlay005_honey_tree.c.o\)", text, re.M)
        if len(matches) != 1 or int(matches[0][1], 16) != size:
            raise ValueError(f"Unexpected linked symbol {name}")
        start = int(matches[0][0], 16)
        offset = start - left[0]
        code = left[3][offset:offset + size]
        if offset < 0 or len(code) != size:
            raise ValueError(f"{name} outside overlay")
        other_start, other = find_unique(code, right[3], right[0])
        calls = dict(thumb_call_targets(code, start))
        other_calls = dict(thumb_call_targets(other, other_start))
        if calls.keys() != other_calls.keys():
            raise ValueError(f"Call sites differ in {name}")
        for pos, address in calls.items():
            destination = other_calls[pos]
            if address in destinations and destinations[address] != destination:
                raise ValueError(f"Inconsistent call relocation in {name}")
            destinations[address] = destination

    # Resolve the shared callees by the symbols in the linked build.
    def symbol(name):
        rows = re.findall(rf"^  ([0-9A-Fa-f]{{8}}) [0-9A-Fa-f]{{8}} \.text\s+{name}\s+\(", text, re.M)
        addresses = set(int(x, 16) for x in rows)
        if len(addresses) != 1:
            raise ValueError(f"Missing or ambiguous {name}")
        return addresses.pop()

    rng, divide, assertion = (symbol(n) for n in ("LCRNG_Next", "_s32_div_f", "ErrorHandling_AssertFail"))
    if set(destinations) != {rng, divide, assertion}:
        raise ValueError(f"Unexpected callees: {destinations}")
    compare_rng_routine(arm_left, arm_right, rng, destinations[rng])
    def arm_bytes(image, start, size):
        base, data = image
        offset = start - base
        if offset < 0 or offset + size > len(data):
            raise ValueError("ARM9 routine outside image")
        return data[offset:offset + size]

    if arm_bytes(arm_left, divide, 0x20c) != arm_bytes(arm_right, destinations[divide], 0x20c):
        raise ValueError("Division routine differs")
    # Assertion dispatch is compared with relocated calls. Debug reporting callees
    # are outside the successful encounter-selection path and remain unverified.
    a = arm_bytes(arm_left, assertion, 24)
    b = arm_bytes(arm_right, destinations[assertion], 24)
    if normalize_thumb_calls(a) != normalize_thumb_calls(b):
        raise ValueError("Assertion dispatch differs")
    tree_pair = verify_species_lookup(left, right, symbol("HoneyTree_GetSpecies"))
    slather_calls, helpers = verify_slather(left, right, arm_left, arm_right, text, tree_pair)
    a = narc_members(archive(build, "arc/encdata_ex.narc"))
    b = narc_members(archive(target, "arc/encdata_ex.narc"))
    if a != b:
        raise ValueError("Encounter archive differs")
    for index in (2, 3, 4):
        if len(a[index]) != 24:
            raise ValueError("Unexpected honey-tree table size")
    root = Path(__file__).resolve().parents[2]
    species = (root / "generated/species.txt").read_text().splitlines()
    source = json.loads((root / "res/field/maps/encounters_honey_tree.json").read_text())
    for index, key in zip((2, 3, 4), ("common", "uncommon", "rare")):
        ids = struct.unpack("<6I", a[index])
        if [species[i] for i in ids] != source[key]:
            raise ValueError(f"Source species differ for honey-tree group {key}")
    return len(routines), sum(len(a[i]) // 4 for i in (2, 3, 4)), slather_calls, helpers


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build", type=Path)
    parser.add_argument("target", type=Path)
    parser.add_argument("link_map", type=Path)
    args = parser.parse_args()
    routines, slots, calls, helpers = verify(args.build, args.target, args.link_map)
    print(f"{routines}/7 selection and timing routines, species lookup and {slots}/18 honey-tree slots match; "
          f"{calls} slather calls checked, {helpers} external helper bodies equal; "
          "assertion debug callees not checked")


if __name__ == "__main__":
    main()
