#!/usr/bin/env python3
"""Compare the native wild-encounter call graph with the US Complete reference."""

import argparse
from collections import defaultdict
import json
from pathlib import Path
import struct
import subprocess

from audit_engine_patches import read_overlays
from compare_startup_rng import rng_addresses
from elf_code_compare import (
    elf_section_symbols, is_data_range, main_mapping_symbols, mapping_mode, normalize_mapped_calls,
)
from verify_engine_reconstruction import arm9_image, normalize_thumb_calls, thumb_call_targets, thumb_literal_load
from verify_encounter_overlay import compare_overlay6


# Entry points already identified in the reference by verify_engine_reconstruction.
ROOTS = {
    "ShouldGetRandomEncounter": 0x3688,
    "CheckEncounterRateSuccess": 0x379c,
    "WildEncounters_TryWildEncounter": 0x2c1c,
    "TryGenerateWildMon": 0x3c84,
    "InitEncounterFieldParams": 0x44f4,
    "GetGrassEncounterRate": 0x400c,
}


def text_symbols(nm, path, clear_thumb=True):
    rows = subprocess.check_output([nm, "-S", "--defined-only", str(path)], text=True)
    return [(int(f[0], 16) & (~1 if clear_thumb else -1), int(f[1], 16), f[3])
            for line in rows.splitlines() if len(f := line.split()) == 4 and f[2] in ("t", "T")]


def compare_unown_tables(build, target, table_offset):
    """Verify counts, relocated pointers and the bytes of every referenced form."""
    counts = (20, 1, 1, 1, 1, 1, 1, 2)
    for i, count in enumerate(counts):
        offset = table_offset + 8 * i
        n, p = struct.unpack_from("<II", build[3], offset)
        m, q = struct.unpack_from("<II", target[3], offset)
        a, b = p - build[0], q - target[0]
        if (n != count or m != count or a != b or a < 0
                or a + count > min(len(build[3]), len(target[3]))
                or build[3][a:a + count] != target[3][b:b + count]):
            raise ValueError(f"Unown form group {i} differs")
    return {"groups": len(counts), "form_entries": sum(counts)}


def compare_rng_routine(build_arm9, target_arm9, build_address, target_address):
    """Compare LCRNG_Next after checking its relocated state pointer."""
    routines = []
    for (base, image), address in ((build_arm9, build_address), (target_arm9, target_address)):
        offset = address - base
        code = bytearray(image[offset:offset + 36])
        if offset < 0 or len(code) != 36:
            raise ValueError("LCRNG_Next outside ARM9")
        # LDR r2, [r1, #4] reads the seed from the structure in the literal.
        if code[4:6] != bytes.fromhex("4a68"):
            raise ValueError("Unexpected LCRNG seed load")
        pointer = struct.unpack_from("<I", code, 24)[0]
        if pointer + 4 != rng_addresses(image, base)["rng"]:
            raise ValueError("LCRNG_Next does not read the InitRNG seed")
        code[24:28] = bytes(4)
        routines.append(code)
    if routines[0] != routines[1]:
        raise ValueError("LCRNG_Next instructions differ")


def verify_level_scratch_table(build_arm9, target_arm9, symbols):
    """Verify the level loop's two references to its runtime experience buffer."""
    functions = [(a, s) for a, s, n in symbols if n == "SpeciesData_GetLevelAt"]
    tables = [(a, s) for a, s, n in symbols if n.startswith("monExpTable$")]
    if len(functions) != 1 or len(tables) != 1 or functions[0][1] != 0x30 or tables[0][1] != 404:
        raise ValueError("Missing or ambiguous experience buffer")
    address, size = functions[0]
    table, table_size = tables[0]
    bodies, pointers = [], []
    for (base, image), start in ((build_arm9, address), (target_arm9, 0x02075b9c)):
        offset = start - base
        code = image[offset:offset + size]
        if offset < 0 or len(code) != size:
            raise ValueError("Level routine outside ARM9")
        # Both PC-relative loads must address the two trailing literals.
        for instruction, register, literal in ((0x0a, 1, 0x28), (0x10, 2, 0x2c)):
            reg, value = thumb_literal_load(code, instruction)
            if reg != register or value != struct.unpack_from("<I", code, literal)[0]:
                raise ValueError("Unexpected level buffer load")
        first, second = struct.unpack_from("<II", code, 0x28)
        if first % 4 or second != first + 4 or not 0x02000000 <= first <= 0x02400000 - table_size:
            raise ValueError("Invalid level buffer pointers")
        pointers.append(first)
        bodies.append(normalize_thumb_calls(code[:0x28]))
    if pointers[0] != table or bodies[0] != bodies[1]:
        raise ValueError("Level buffer routine differs")
    return {pointers[0] + i: (pointers[1] + i, f"monExpTable+{i:#x}") for i in (0, 4)}, {
        "build": hex(pointers[0]), "target": hex(pointers[1]), "bytes": table_size,
        "routine_code_bytes": 0x28, "checked_pointer_offsets": [0, 4]}


def verify_mt_state(build_arm9, target_arm9, symbols, mappings):
    """Check the Mersenne Twister state references in both routines."""
    def symbol(name, size):
        rows = [a for a, s, n in symbols if n == name and s == size]
        if len(rows) != 1:
            raise ValueError(f"Missing or ambiguous {name}")
        return rows[0]

    index = symbol("sMTRNGIndex", 4)
    state = symbol("sMTRNGState", 0x9c0)
    xor = symbol("sMTRNGXor", 8)
    routines = (("MTRNG_SetSeed", 0x0201d318, 0x44, (0x34, 0x38, 0x3c)),
                ("MTRNG_Next", 0x0201d35c, 0x114, (0xe4, 0xec, 0xf0, 0x100, 0x104, 0x108)))
    build_pointers, target_pointers = [], []
    for name, target_address, size, offsets in routines:
        address = symbol(name, size)
        bodies = []
        for image, start, pointers in ((build_arm9, address, build_pointers),
                                       (target_arm9, target_address, target_pointers)):
            base, data = image
            offset = start - base
            code = bytearray(data[offset:offset + size])
            if offset < 0 or len(code) != size:
                raise ValueError("Mersenne Twister routine outside ARM9")
            if name == "MTRNG_Next":
                expected_seed = symbol("MTRNG_SetSeed", 0x44) if image is build_arm9 else 0x0201d318
                if dict(thumb_call_targets(code[:0xe4], start)).get(0x16) != expected_seed:
                    raise ValueError("Unexpected Mersenne Twister seed call")
            for literal in offsets:
                if not is_data_range(mappings, address + literal, 4):
                    raise ValueError("Mersenne Twister literal outside data")
                pointers.append(struct.unpack_from("<I", code, literal)[0])
                code[literal:literal + 4] = bytes(4)
            bodies.append(normalize_thumb_calls(code))
        if bodies[0] != bodies[1]:
            raise ValueError(f"Mersenne Twister instructions differ: {name}")
    # The optimizer also uses pointers into the state array and to its base - 8.
    expected = [state - 8, index, state + 4, index, state, xor,
                state + 0x978, state - 8, state + 0x5f8]
    if build_pointers != expected:
        raise ValueError("Unexpected Mersenne Twister build references")
    target_state, target_index, target_xor = target_pointers[0] + 8, target_pointers[1], target_pointers[5]
    expected_target = [target_state - 8, target_index, target_state + 4, target_index, target_state,
                       target_xor, target_state + 0x978, target_state - 8, target_state + 0x5f8]
    if (target_pointers != expected_target or target_state % 4
            or not 0x02000008 <= target_state <= 0x02400000 - 0x9c0):
        raise ValueError("Unexpected Mersenne Twister target references")
    for left, right, size in ((index, target_index, 4), (xor, target_xor, 8)):
        a, b = left - build_arm9[0], right - target_arm9[0]
        if a < 0 or b < 0 or build_arm9[1][a:a + size] != target_arm9[1][b:b + size]:
            raise ValueError("Mersenne Twister initial data differs")
        if len(build_arm9[1][a:a + size]) != size:
            raise ValueError("Mersenne Twister initial data outside ARM9")
    anchors = {state + i: (target_state + i, f"sMTRNGState+{i:#x}") for i in range(-8, 0x9c0)}
    anchors[index] = (target_index, "sMTRNGIndex")
    anchors[xor] = (target_xor, "sMTRNGXor")
    return anchors, {"routine_bytes": sum(r[2] for r in routines), "state_bytes": 0x9c0,
                     "initial_data_bytes": 12}


def verify_literal_state(build_arm9, target_arm9, symbols, mappings, state, state_size, accessors,
                         build_state_address=None, state_offset=0, field_offset=0):
    """Resolve a RAM object through independent accessors to the same literal."""
    state_symbols = [(a, s) for a, s, n in symbols if n == state and s == state_size
                     and (build_state_address is None or a == build_state_address)]
    if len(state_symbols) != 1 or state_symbols[0][1] != state_size or len(accessors) < 2:
        raise ValueError("Missing or ambiguous state or accessors")
    state_address = state_symbols[0][0]
    target_state = None
    evidence = []
    for name, target_address, literal_offset in accessors:
        functions = [(a, s) for a, s, n in symbols if n == name]
        if len(functions) != 1:
            raise ValueError(f"Missing or ambiguous accessor {name}")
        address, size = functions[0]
        bodies = []
        for (base, image), start in ((build_arm9, address), (target_arm9, target_address)):
            offset = start - base
            code = image[offset:offset + size]
            if offset < 0 or len(code) != size or literal_offset + 4 > size:
                raise ValueError(f"Invalid accessor range: {name}")
            bodies.append(code)
        left, right = bodies
        if not is_data_range(mappings, address + literal_offset, 4):
            raise ValueError(f"Accessor literal is not data: {name}")
        # Decode PC-relative loads in the instruction mode given by the ELF.
        loads = []
        for i in range(0, literal_offset - 1, 2):
            mode = mapping_mode(mappings, address + i)
            half = struct.unpack_from("<H", left, i)[0]
            if mode == "t" and half & 0xf800 == 0x4800:
                if ((address + i + 4) & ~3) + (half & 255) * 4 == address + literal_offset:
                    if state_offset:
                        following = struct.unpack_from("<H", left, i + 2)[0]
                        register = (half >> 8) & 7
                        if (following & 0xf800 != 0x6800 or (following >> 3) & 7 != register
                                or ((following >> 6) & 31) * 4 != state_offset):
                            continue
                    loads.append(i)
            elif mode == "a" and (address + i) % 4 == 0 and i + 4 <= literal_offset:
                word = struct.unpack_from("<I", left, i)[0]
                if word & 0x0f7f0000 != 0x051f0000:
                    continue
                delta = word & 0xfff
                if address + i + 8 + (delta if word & (1 << 23) else -delta) == address + literal_offset:
                    loads.append(i)
        if not loads:
            raise ValueError(f"Accessor does not load its literal: {name}")
        p = struct.unpack_from("<I", left, literal_offset)[0]
        q = struct.unpack_from("<I", right, literal_offset)[0]
        if (p + state_offset != state_address + field_offset or not 0x02000000 <= q
                or q + state_offset - field_offset + state_size > 0x02400000 or q % 4):
            raise ValueError(f"Unexpected state pointer: {name}")
        if target_state is not None and q + state_offset - field_offset != target_state:
            raise ValueError("Accessors disagree on target state")
        target_state = q + state_offset - field_offset
        a, b = bytearray(left), bytearray(right)
        a[literal_offset:literal_offset + 4] = b[literal_offset:literal_offset + 4] = bytes(4)
        call_pairs = []
        if state_offset:
            a, left_calls = normalize_mapped_calls(a, address, address, mappings)
            b, right_calls = normalize_mapped_calls(b, target_address, address, mappings)
            if [pos for pos, _ in left_calls] != [pos for pos, _ in right_calls]:
                raise ValueError(f"Accessor call positions differ: {name}")
            call_pairs = [(hex(p), hex(q)) for (_, p), (_, q) in zip(left_calls, right_calls)]
        if a != b:
            raise ValueError(f"Accessor instructions differ: {name}")
        evidence.append({"name": name, "build": hex(address), "target": hex(target_address),
                         "bytes": size, "literal_offset": literal_offset, "call_pairs": call_pairs})
    return (state_address, target_state), evidence


def find_state_initializer(build_arm9, target_arm9, symbols, mappings, initializer, state, state_size):
    """Locate an initializer and verify its references to one relocated state object."""
    init = [(a, s) for a, s, n in symbols if n == initializer]
    state_symbols = [(a, s) for a, s, n in symbols if n == state]
    if len(init) != 1 or len(state_symbols) != 1 or state_symbols[0][1] != state_size:
        raise ValueError(f"Missing or ambiguous {initializer} symbols")
    (base, image), (other_base, other_image) = build_arm9, target_arm9
    address, size = init[0]
    state_address = state_symbols[0][0]
    offset = address - base
    if offset < 0 or offset + size > len(image) or size < 12:
        raise ValueError(f"{initializer} outside ARM9")
    code = image[offset:offset + size]
    left, calls = normalize_mapped_calls(code, address, address, mappings)
    refs = [i for i in range((-address) % 4, size - 3, 4)
            if is_data_range(mappings, address + i, 4)
            and struct.unpack_from("<I", left, i)[0] == state_address]
    if not refs:
        raise ValueError(f"No {state} references in {initializer}")
    matches = []
    pos = 0
    while True:
        pos = other_image.find(code[:2], pos)
        if pos < 0:
            break
        other_address = other_base + pos
        if other_address % 4 == address % 4 and pos + size <= len(other_image):
            prefix, _ = normalize_mapped_calls(other_image[pos:pos + 12], other_address, address, mappings)
            if prefix != left[:12]:
                pos += 1
                continue
            right, other_calls = normalize_mapped_calls(other_image[pos:pos + size], other_address, address, mappings)
            other_state = struct.unpack_from("<I", right, refs[0])[0]
            x, y = bytearray(left), bytearray(right)
            for ref in refs:
                x[ref:ref + 4] = y[ref:ref + 4] = bytes(4)
            if (all(struct.unpack_from("<I", right, ref)[0] == other_state for ref in refs)
                    and 0x02000000 <= other_state < 0x02400000 and other_state % 4 == 0
                    and x == y and [p for p, _ in calls] == [p for p, _ in other_calls]):
                matches.append((other_address, other_state))
        pos += 1
    if len(matches) != 1:
        raise ValueError(f"{initializer} has {len(matches)} matching reference candidates")
    other_address, other_state = matches[0]
    return (state_address, other_state), {"initializer": initializer, "state": state,
                                        "initializer_bytes": size, "call_sites": len(calls),
                                        "state_references": len(refs), "build_initializer": hex(address),
                                        "target_initializer": hex(other_address),
                                        "build_state": hex(state_address), "target_state": hex(other_state)}


def verified_state_anchors(build_arm9, target_arm9, symbols, rng_address, other_rng_address, mappings):
    """Resolve the RNG state and gSystem from the matching InitRNG routine."""
    init = [(a, s) for a, s, n in symbols if n == "InitRNG"]
    named = {n: [(a, s) for a, s, symbol in symbols if symbol == n]
             for n in ("gSystem", "sLCRNGState")}
    if len(init) != 1 or init[0][1] != 68 or any(len(v) != 1 for v in named.values()):
        raise ValueError("Missing or ambiguous RNG state symbols")
    (base, image), (other_base, other_image) = build_arm9, target_arm9
    address = init[0][0]
    a = address - base
    left, right = image[a:a + 68], other_image[0x1028:0x1028 + 68]
    if a < 0 or len(left) != 68 or len(right) != 68 or normalize_thumb_calls(left[:-4]) != normalize_thumb_calls(right[:-4]):
        raise ValueError("InitRNG instructions differ")
    build_rng, target_rng = rng_addresses(image, base), rng_addresses(other_image, other_base)
    system = struct.unpack_from("<I", left, 64)[0]
    other_system = struct.unpack_from("<I", right, 64)[0]
    if (system != named["gSystem"][0][0] or system + 0x2c != build_rng["vblank"]
            or other_system + 0x2c != target_rng["vblank"]
            or named["sLCRNGState"][0][0] != build_rng["rng"]):
        raise ValueError("Unexpected InitRNG state references")
    # LCRNG_Next loads the structure base and reads the seed at offset 4.
    for (image_base, image_data), routine, seed in (
            (build_arm9, rng_address, build_rng["rng"]),
            (target_arm9, other_rng_address, target_rng["rng"])):
        if struct.unpack_from("<I", image_data, routine - image_base + 24)[0] + 4 != seed:
            raise ValueError("Unexpected LCRNG state base")
    heap, heap_evidence = find_state_initializer(
        build_arm9, target_arm9, symbols, mappings, "Heap_InitSystem", "sHeapInfo", 28)
    rtc, rtc_evidence = find_state_initializer(
        build_arm9, target_arm9, symbols, mappings, "InitRTC", "sRTCState", 72)
    unknown, unknown_evidence = find_state_initializer(
        build_arm9, target_arm9, symbols, mappings, "VarsFlags_GetFlagChunk", "sUnknownFlags", 8)
    # This accessor loads the unknown-flags array from its literal pool.
    # Its assertion calls must also resolve to the same ARM9 target.
    for (image_base, image), key in ((build_arm9, "build_initializer"),
                                    (target_arm9, "target_initializer")):
        address = int(unknown_evidence[key], 16)
        code = image[address - image_base:address - image_base + 72]
        if code[62:64] != bytes.fromhex("0148"):
            raise ValueError("Unexpected unknown-flags literal load")
        _, calls = normalize_mapped_calls(code, address, int(unknown_evidence["build_initializer"], 16), mappings)
        if key == "build_initializer":
            build_calls = calls
        elif calls != build_calls:
            raise ValueError("Unknown-flags accessor call targets differ")
    unknown_evidence["reference_kind"] = "accessor"
    sound, sound_evidence = verify_literal_state(
        build_arm9, target_arm9, symbols, mappings, "sCurrent", 4,
        (("NNS_SndArcGetCurrent", 0x020b9afc, 12),
         ("NNS_SndArcSetCurrent", 0x020b9ae4, 20)))
    comm, comm_evidence = verify_literal_state(
        build_arm9, target_arm9, symbols, mappings, "sCommMan", 4,
        (("CommManager_IsInitialized", 0x02036780, 16),
         ("CommManager_GetCommType", 0x0203895c, 20)))
    commands, command_evidence = verify_literal_state(
        build_arm9, target_arm9, symbols, mappings, "sFreeList", 4,
        (("SND_PushCommand", 0x020c584c, 52),
         ("SND_GetCurrentCommandTag", 0x020c5aac, 40)))
    save, save_evidence = verify_literal_state(
        build_arm9, target_arm9, symbols, mappings, "sSaveDataPtr", 4,
        (("SaveData_Ptr", 0x020245a4, 20),
         ("SaveData_SetFullSaveRequired", 0x02024804, 12)))
    comm_system, comm_system_evidence = verify_literal_state(
        build_arm9, target_arm9, symbols, mappings, "sCommunicationSystem", 4,
        (("CommSys_IsInitialized", 0x02035e38, 32),
         ("CommSys_CurNetId", 0x0203608c, 64)), state_offset=8)
    layers_b, layers_b_evidence = verify_literal_state(
        build_arm9, target_arm9, symbols, mappings, "sEngineBLayers", 4,
        (("GXLayers_DisableEngineBLayers", 0x0201ff68, 8),
         ("GXLayers_EngineBToggleLayers", 0x0201ff74, 0x30)))
    # The A accessor uses the adjacent B variable as its literal base.
    layer_a_symbols = [(a, s) for a, s, n in symbols if n == "sEngineALayers"]
    disable_a = [(a, s) for a, s, n in symbols if n == "GXLayers_DisableEngineALayers"]
    if len(layer_a_symbols) != 1 or layer_a_symbols[0] != (layers_b[0] + 4, 4) or len(disable_a) != 1:
        raise ValueError("Unexpected graphics layer state layout")
    for (base, image), address, pointer in ((build_arm9, disable_a[0][0], layers_b[0]),
                                           (target_arm9, 0x0201ff00, layers_b[1])):
        code = image[address - base:address - base + 12]
        if code[:8] != bytes.fromhex("0148002141607047") or thumb_literal_load(code, 0) != (0, pointer):
            raise ValueError("Unexpected graphics layer A store")
    layers_a = (layers_b[0] + 4, layers_b[1] + 4)
    layers_a_evidence = {"build_state": hex(layers_a[0]), "target_state": hex(layers_a[1]),
                         "reference_kind": "adjacent base plus four, verified store"}
    printers, printers_evidence = verify_literal_state(
        build_arm9, target_arm9, symbols, mappings, "sTextPrinterTasks", 32,
        (("Text_CreatePrinterTask", 0x0201d67c, 0x30),
         ("Text_ResetAllPrinters", 0x0201d710, 0x10)))
    fade, fade_evidence = verify_literal_state(
        build_arm9, target_arm9, symbols, mappings, "sScreenFadeManager", 0x154,
        (("SetScreenColorBrightness", 0x0200f344, 0x20),
         ("SetColorBrightness", 0x0200f370, 0x38)), field_offset=0x140)
    # Both routines load the base at +0x140 and access savedColor at +0x150.
    for (base, image), read_address, write_address in ((build_arm9, 0x0200f34c, 0x0200f39e),
                                                       (target_arm9, 0x0200f34c, 0x0200f39e)):
        if (image[read_address - base:read_address - base + 2] != bytes.fromhex("098a")
                or image[write_address - base:write_address - base + 2] != bytes.fromhex("0482")):
            raise ValueError("Unexpected saved screen color access")
    anchors = {comm_system[0] - 8: (comm_system[1] - 8, "CommSys BSS base"),
               build_rng["rng"]: (target_rng["rng"], "sLCRNGState"),
               build_rng["rng"] - 4: (target_rng["rng"] - 4, "LCRNG state base")}
    # Field addresses retain their offsets within the independently located objects.
    for address, other, size, name in ((system, other_system, named["gSystem"][0][1], "gSystem"),
                                       (fade[0] + 0x150, fade[1] + 0x150, 2, "saved screen color"),
                                       (heap[0], heap[1], 28, "sHeapInfo"),
                                       (rtc[0], rtc[1], 72, "sRTCState"),
                                       (unknown[0], unknown[1], 8, "sUnknownFlags"),
                                       (sound[0], sound[1], 4, "sCurrent"),
                                       (comm[0], comm[1], 4, "sCommMan"),
                                       (commands[0], commands[1], 4, "sFreeList"),
                                       (save[0], save[1], 4, "sSaveDataPtr"),
                                       (layers_a[0], layers_a[1], 4, "sEngineALayers"),
                                       (layers_b[0], layers_b[1], 4, "sEngineBLayers"),
                                       (printers[0], printers[1], 32, "sTextPrinterTasks"),
                                       (comm_system[0], comm_system[1], 4, "sCommunicationSystem")):
        for offset in range(size):
            label = name if offset == 0 else f"{name}+{offset:#x}"
            anchors[address + offset] = (other + offset, label)
    anchors[fade[0] + 0x140] = (fade[1] + 0x140, "saved screen color address base")
    # The error printer loads and stores its BSS lock before doing any work.
    printer = [(a, s) for a, s, n in symbols if n == "ErrorMessageReset_PrintErrorAndReset"]
    lock = [(a, s) for a, s, n in symbols if n == "sErrorMessagePrinterLock"]
    if len(printer) != 1 or printer[0][1] != 0x25c or len(lock) != 1 or lock[0][1] != 4:
        raise ValueError("Missing or ambiguous error printer lock")
    pointers = []
    for (image_base, image), address in ((build_arm9, printer[0][0]), (target_arm9, 0x0209b49c)):
        start = address - image_base
        code = image[start:start + 0x25c]
        if start < 0 or len(code) != 0x25c or code[6:8] != bytes.fromhex("0168") or code[16:18] != bytes.fromhex("0160"):
            raise ValueError("Unexpected error printer lock access")
        register, pointer = thumb_literal_load(code, 4)
        if register != 0 or not 0x02000000 <= pointer <= 0x023ffffc or pointer % 4:
            raise ValueError("Unexpected error printer lock pointer")
        pointers.append(pointer)
    if pointers[0] != lock[0][0]:
        raise ValueError("Error printer lock symbol differs")
    anchors[pointers[0]] = (pointers[1], "sErrorMessagePrinterLock")
    printer_evidence = {"build_function": hex(printer[0][0]), "target_function": "0x209b49c",
                        "build_state": hex(pointers[0]), "target_state": hex(pointers[1]),
                        "state_bytes": 4, "reference_kind": "literal load and store"}
    return anchors, {"heap": heap_evidence, "rtc": rtc_evidence, "unknown_flags": unknown_evidence,
                     "sound_archive_current": sound_evidence, "communication": comm_evidence,
                     "sound_command_list": command_evidence, "save_data": save_evidence,
                     "communication_system": comm_system_evidence, "error_printer_lock": printer_evidence,
                     "graphics_layers_a": layers_a_evidence, "graphics_layers_b": layers_b_evidence,
                     "text_printer_tasks": printers_evidence, "saved_screen_color": fade_evidence}


def compare_external_arm9(build_arm9, target_arm9, symbols, external):
    """Find byte-identical ARM9 function bodies at paired call destinations.

    Relative calls are left intact. This is a byte comparison of each body,
    and does not establish equivalence of its callees.
    """
    (base, image), (other_base, other_image) = build_arm9, target_arm9
    by_address = defaultdict(list)
    for address, size, name in symbols:
        by_address[address].append((size, name))
    matches = []
    for address, destinations in sorted(external.items()):
        destination = next(iter(destinations))
        for size, name in by_address[address]:
            a, b = address - base, destination - other_base
            if (size > 0 and 0 <= a <= len(image) - size
                    and 0 <= b <= len(other_image) - size
                    and image[a:a + size] == other_image[b:b + size]):
                matches.append({"symbol": name, "bytes": size})
                break
    return matches


def compare_string_pointer_table(build_arm9, target_arm9, start, other_start, size):
    """Compare every C string referenced by a table of 32-bit pointers."""
    (base, image), (other_base, other_image) = build_arm9, target_arm9
    a, b = start - base, other_start - other_base
    if (size <= 0 or size % 4 or a < 0 or b < 0 or a + size > len(image)
            or b + size > len(other_image)):
        return None
    string_bytes = 0
    for offset in range(0, size, 4):
        p = struct.unpack_from("<I", image, a + offset)[0] - base
        q = struct.unpack_from("<I", other_image, b + offset)[0] - other_base
        if not (0 <= p < len(image) and 0 <= q < len(other_image)):
            return None
        end, other_end = image.find(b"\0", p), other_image.find(b"\0", q)
        if end < 0 or other_end < 0 or image[p:end + 1] != other_image[q:other_end + 1]:
            return None
        string_bytes += end + 1 - p
    return {"entries": size // 4, "string_bytes_including_terminators": string_bytes}


def compare_division_library(build_arm9, target_arm9, elf, external):
    """Verify the contiguous signed/unsigned division library block and its entry points."""
    symbols = elf_section_symbols(elf, "main")
    addresses = {}
    for name in ("_s32_div_f", "_u32_div_f", "_drdiv"):
        values = {a for a, _, n, _ in symbols if n == name}
        if len(values) != 1:
            raise ValueError(f"Missing or ambiguous division symbol {name}")
        addresses[name] = values.pop()
    start, unsigned, end = (addresses[n] for n in ("_s32_div_f", "_u32_div_f", "_drdiv"))
    if not start < unsigned < end or any(a not in external for a in (start, unsigned)):
        raise ValueError("Missing division entry point")
    first, second = (next(iter(external[a])) for a in (start, unsigned))
    if second - first != unsigned - start:
        raise ValueError("Division entry point spacing differs")
    (base, image), (other_base, other_image) = build_arm9, target_arm9
    a, b, size = start - base, first - other_base, end - start
    if (a < 0 or b < 0 or a + size > len(image) or b + size > len(other_image)
            or image[a:a + size] != other_image[b:b + size]):
        raise ValueError("Division library block differs")
    return [(start, unsigned - start, "_s32_div_f"), (unsigned, end - unsigned, "_u32_div_f")], {
        "bytes": size, "build_start": hex(start), "target_start": hex(first),
        "entry_points": ["_s32_div_f", "_u32_div_f"]}


def compare_data_literals(x, y, address, destination, build_arm9, target_arm9, data_symbols, mappings,
                          code_symbols=None, pointer_path=frozenset(), state_anchors=None):
    """Resolve differing data pointers only when the entire referenced object matches."""
    (base, image), (other_base, other_image) = build_arm9, target_arm9
    left, right = bytearray(x), bytearray(y)
    references = []
    for offset in range((-address) % 4, len(x) - 3, 4):
        if left[offset:offset + 4] == right[offset:offset + 4]:
            continue
        if ((destination + offset) % 4 or not is_data_range(mappings, address + offset, 4)):
            continue
        pointer = struct.unpack_from("<I", left, offset)[0]
        other = struct.unpack_from("<I", right, offset)[0]
        if state_anchors and pointer in state_anchors and state_anchors[pointer][0] == other:
            references.append({"symbol": state_anchors[pointer][1], "kind": "state_anchor"})
            left[offset:offset + 4] = right[offset:offset + 4] = bytes(4)
            continue
        for start, size, name in data_symbols:
            if not start <= pointer < start + size:
                continue
            other_start = other - (pointer - start)
            a, b = start - base, other_start - other_base
            if (0 <= a <= len(image) - size and 0 <= b <= len(other_image) - size
                    and image[a:a + size] == other_image[b:b + size]):
                references.append({"symbol": name, "bytes": size, "offset": pointer - start})
                left[offset:offset + 4] = right[offset:offset + 4] = bytes(4)
                break
            if name == "sNarcPaths" and pointer == start:
                paths = compare_string_pointer_table(build_arm9, target_arm9, start, other_start, size)
                if paths:
                    references.append({"symbol": name, "kind": "structured_data", **paths})
                    left[offset:offset + 4] = right[offset:offset + 4] = bytes(4)
                    break
        else:
            if not code_symbols or (pointer & 1) != (other & 1):
                continue
            start, other_start = pointer & ~1, other & ~1
            mode = mapping_mode(mappings, start)
            if (mode == "t" and not pointer & 1) or (mode == "a" and pointer & 1) or mode not in ("a", "t"):
                continue
            for size, name in code_symbols.get(start, ()):
                pair = (start, other_start)
                if pair in pointer_path:
                    continue
                a, b = start - base, other_start - other_base
                if not (size > 0 and 0 <= a <= len(image) - size and 0 <= b <= len(other_image) - size):
                    continue
                code_a, calls_a = normalize_mapped_calls(image[a:a + size], start, start, mappings)
                code_b, calls_b = normalize_mapped_calls(other_image[b:b + size], other_start, start, mappings)
                equal, nested_refs = compare_data_literals(
                    code_a, code_b, start, other_start, build_arm9, target_arm9, data_symbols,
                    mappings, code_symbols, pointer_path | {pair}, state_anchors)
                if equal and [p for p, _ in calls_a] == [p for p, _ in calls_b]:
                    references.append({"symbol": name, "bytes": size, "kind": "code",
                                       "build": hex(start), "target": hex(other_start)})
                    references.extend(nested_refs)
                    left[offset:offset + 4] = right[offset:offset + 4] = bytes(4)
                    break
    return (left == right, references)


def compare_mapped_external_arm9(build_arm9, target_arm9, symbols, external, mappings, data_symbols=(),
                                 state_anchors=None):
    """Compare bodies using ELF code/data boundaries and collect nested call pairs."""
    (base, image), (other_base, other_image) = build_arm9, target_arm9
    by_address = defaultdict(list)
    for address, size, name in symbols:
        by_address[address].append((size, name))
    matches = []
    pairs = defaultdict(set)
    unmatched = []
    for address, destinations in sorted(external.items()):
        destination = next(iter(destinations))
        found = False
        for size, name in by_address[address]:
            a, b = address - base, destination - other_base
            if not (size > 0 and 0 <= a <= len(image) - size
                    and 0 <= b <= len(other_image) - size):
                continue
            x, left_calls = normalize_mapped_calls(image[a:a + size], address, address, mappings)
            y, right_calls = normalize_mapped_calls(other_image[b:b + size], destination, address, mappings)
            references = []
            if x != y and data_symbols:
                equal, references = compare_data_literals(
                    x, y, address, destination, build_arm9, target_arm9, data_symbols, mappings, by_address,
                    state_anchors=state_anchors)
                if not equal:
                    continue
            elif x != y:
                continue
            if [p for p, _ in left_calls] != [p for p, _ in right_calls]:
                continue
            matches.append({"symbol": name, "bytes": size, "call_sites": len(left_calls),
                            "data_relocations": references})
            found = True
            for (_, left), (_, right) in zip(left_calls, right_calls):
                pairs[left].add(right)
            for reference in references:
                if reference.get("kind") == "code":
                    pairs[int(reference["build"], 16)].add(int(reference["target"], 16))
            break
        if not found:
            unmatched.append({"build": hex(address), "target": hex(destination),
                              "symbols": [name for _, name in by_address[address]]})
    conflicts = [{"build": hex(a), "targets": [hex(x) for x in sorted(values)]}
                 for a, values in sorted(pairs.items())
                 if len(values | external.get(a, set())) > 1]
    report = {"matched_bodies": matches, "nested_call_sites": sum(m["call_sites"] for m in matches),
              "distinct_nested_targets": len(pairs), "target_mapping_conflicts": conflicts,
              "unmatched_targets": unmatched}
    return report, pairs


def compare_transitive_arm9(build_arm9, target_arm9, symbols, roots, mappings, data_symbols, state_anchors=None):
    """Follow matched ARM9 bodies until no new unambiguous call pairs remain."""
    known = {address: next(iter(targets)) for address, targets in roots.items()}
    frontier = {address: {target} for address, target in known.items()}
    visited = set()
    layers, conflicts = [], []
    while frontier:
        visited.update(frontier)
        report, calls = compare_mapped_external_arm9(
            build_arm9, target_arm9, symbols, frontier, mappings, data_symbols, state_anchors)
        layers.append({"targets": len(frontier), **report})
        following = {}
        for address, destinations in sorted(calls.items()):
            combined = destinations | ({known[address]} if address in known else set())
            if len(combined) != 1:
                conflicts.append({"build": hex(address), "targets": [hex(x) for x in sorted(combined)]})
                continue
            destination = next(iter(combined))
            known[address] = destination
            if address not in visited:
                following[address] = {destination}
        frontier = following
    return {"visited_targets": len(visited), "layers": layers, "mapping_conflicts": conflicts,
            "scope": "Only matched ARM9 bodies contribute further calls. Unmatched and conflicting "
                     "targets are not followed. Call-target consistency does not prove runtime behavior."}


def summarize_transitive_scope(graph, overlay6_report):
    """Exclude Overlay 6 callees that the separate overlay verifier matched."""
    unmatched = {
        int(item["build"], 16)
        for layer in graph["layers"]
        for item in layer["unmatched_targets"]
    }
    overlay6_matched = {
        int(item["build"], 16)
        for item in overlay6_report["matched_bodies"]
    }
    resolved_in_overlay6 = unmatched & overlay6_matched
    unresolved_arm9 = unmatched - resolved_in_overlay6
    arm9_target_count = graph["visited_targets"] - len(resolved_in_overlay6)
    arm9_matched = sum(len(layer["matched_bodies"]) for layer in graph["layers"])
    conflicts = len(graph["mapping_conflicts"])
    complete_partition = arm9_matched + len(unresolved_arm9) == arm9_target_count
    percent = (round(100 * arm9_matched / arm9_target_count, 2)
               if arm9_target_count and not conflicts and complete_partition else None)
    return {
        "transitive_targets_before_overlay_classification": graph["visited_targets"],
        "overlay6_targets_verified_separately": len(resolved_in_overlay6),
        "arm9_targets": arm9_target_count,
        "matched_arm9_targets": arm9_matched,
        "unmatched_arm9_targets": len(unresolved_arm9),
        "mapping_conflicts": conflicts,
        "arm9_match_percent": percent,
        "scope": "Overlay 6 targets matched by compare_overlay6 are counted separately from ARM9. "
                 "This call-graph coverage does not establish runtime equivalence."
    }


def verify(build_path, target_path, elf, obj, nm, transitive=False):
    build = read_overlays(build_path)[6]
    target = read_overlays(target_path)[6]
    object_symbols = {name: size for _, size, name in text_symbols(nm, obj)}
    functions = {}
    for address, size, name in text_symbols(nm, elf):
        if (object_symbols.get(name) == size and size > 0
                and build[0] <= address < address + size <= build[0] + len(build[3])):
            if address in functions:
                raise ValueError(f"Ambiguous function address {address:#x}")
            functions[address] = (name, size)
    by_name = {name: address for address, (name, _) in functions.items()}
    if not ROOTS.keys() <= by_name.keys():
        raise ValueError("Missing encounter entry point")
    tables = [(a, s) for a, s, n in text_symbols(nm, elf)
              if n == "WildEncounters_UnownTables" and build[0] <= a < build[0] + len(build[3])]
    if len(tables) != 1 or tables[0][1] != 64:
        raise ValueError("Missing or ambiguous Unown table")
    table_offset = tables[0][0] - build[0]
    table_report = compare_unown_tables(build, target, table_offset)
    pending = [(by_name[name], target[0] + offset) for name, offset in ROOTS.items()]
    seen = {}
    external = defaultdict(set)
    internal_calls = external_calls = relocated_literals = 0
    while pending:
        address, reference = pending.pop()
        if address in seen:
            if seen[address] != reference:
                raise ValueError("Conflicting encounter function mapping")
            continue
        seen[address] = reference
        name, size = functions[address]
        a, b = address - build[0], reference - target[0]
        if b < 0 or b + size > len(target[3]):
            raise ValueError(f"Reference function outside overlay: {name}")
        left, right = build[3][a:a + size], target[3][b:b + size]
        x, y = bytearray(normalize_thumb_calls(left)), bytearray(normalize_thumb_calls(right))
        if name == "AddWildMonToParty":
            # These literals point to the Unown table and its first pointer.
            for offset, delta in ((0xb8, 0), (0xbc, 4)):
                p = struct.unpack_from("<I", x, offset)[0]
                q = struct.unpack_from("<I", y, offset)[0]
                if (p != build[0] + table_offset + delta
                        or q != target[0] + table_offset + delta):
                    raise ValueError("Unexpected Unown table literal")
                x[offset:offset + 4] = y[offset:offset + 4] = bytes(4)
                relocated_literals += 1
        if x != y:
            raise ValueError(f"Encounter instructions differ: {name}")
        calls = dict(thumb_call_targets(left, address))
        reference_calls = dict(thumb_call_targets(right, reference))
        if calls.keys() != reference_calls.keys():
            raise ValueError(f"Call positions differ: {name}")
        for offset, destination in calls.items():
            other = reference_calls[offset]
            if destination in functions:
                if not target[0] <= other < target[0] + len(target[3]):
                    raise ValueError(f"Internal call leaves overlay: {name}")
                pending.append((destination, other))
                internal_calls += 1
            else:
                external[destination].add(other)
                external_calls += 1
    if any(len(values) != 1 for values in external.values()):
        raise ValueError("Inconsistent external call mapping")
    symbols = text_symbols(nm, elf)
    rng_symbols = [(a, s) for a, s, n in symbols if n == "LCRNG_Next"]
    if len(rng_symbols) != 1 or rng_symbols[0][1] != 36 or rng_symbols[0][0] not in external:
        raise ValueError("Missing or ambiguous LCRNG_Next call target")
    rng_address = rng_symbols[0][0]
    build_arm9, target_arm9 = arm9_image(build_path), arm9_image(target_path)
    other_rng_address = next(iter(external[rng_address]))
    compare_rng_routine(build_arm9, target_arm9, rng_address, other_rng_address)
    division_symbols, division_evidence = compare_division_library(build_arm9, target_arm9, elf, external)
    symbols.extend(division_symbols)
    exact_external = compare_external_arm9(build_arm9, target_arm9, symbols, external)
    mappings = main_mapping_symbols(elf)
    state_anchors, state_evidence = verified_state_anchors(
        build_arm9, target_arm9, symbols, rng_address, other_rng_address, mappings)
    level_anchors, level_evidence = verify_level_scratch_table(build_arm9, target_arm9, symbols)
    if state_anchors.keys() & level_anchors.keys():
        raise ValueError("Conflicting experience buffer anchors")
    state_anchors.update(level_anchors)
    state_evidence["experience_buffer"] = level_evidence
    mt_anchors, mt_evidence = verify_mt_state(build_arm9, target_arm9, symbols, mappings)
    for address, value in mt_anchors.items():
        if address in state_anchors and state_anchors[address][0] != value[0]:
            raise ValueError("Conflicting Mersenne Twister state anchors")
        state_anchors[address] = value
    state_evidence["mersenne_twister"] = mt_evidence
    data_symbols = [(a, s, n) for a, s, n in text_symbols(nm, elf, clear_thumb=False)
                    if (s >= 4 or (s == 1 and n in ("gGameLanguage", "gGameVersion")))
                    and is_data_range(mappings, a, s)]
    mapped_external, nested = compare_mapped_external_arm9(
        build_arm9, target_arm9, symbols, external, mappings, data_symbols, state_anchors)
    if mapped_external["target_mapping_conflicts"]:
        raise ValueError("Conflicting nested ARM9 call targets")
    new_targets = {a: destinations for a, destinations in nested.items() if a not in external}
    if any(len(destinations) != 1 for destinations in new_targets.values()):
        raise ValueError("Ambiguous nested ARM9 call target")
    second_layer, deeper = compare_mapped_external_arm9(
        build_arm9, target_arm9, symbols, new_targets, mappings, data_symbols, state_anchors)
    if second_layer["target_mapping_conflicts"]:
        raise ValueError("Conflicting second-layer ARM9 call targets")
    for address, destinations in deeper.items():
        if len(destinations | nested.get(address, set()) | external.get(address, set())) > 1:
            raise ValueError(f"Conflicting cross-layer target at {address:#x}")
    result = {"root_functions": len(ROOTS), "matched_functions": len(seen),
            "internal_call_sites": internal_calls, "external_call_sites": external_calls,
            "distinct_external_targets": len(external), "relocated_literals": relocated_literals,
            "unown_table": table_report, "rng_routine_bytes": 36,
            "state_initializer_anchors": state_evidence,
            "division_library_block": division_evidence,
            "byte_identical_external_arm9_functions": len(exact_external),
            "byte_identical_external_arm9_bodies": exact_external,
            "mapped_external_arm9": mapped_external,
            "second_layer_arm9": {"distinct_new_targets": len(new_targets), **second_layer},
            "scope": "Internal callees are compared within wild_encounters.c. LCRNG_Next is "
                     "compared with its verified seed relocation. ARM9 comparisons use ELF "
                     "ARM/Thumb/data boundaries, mask decoded call displacements and verify "
                     "relocated data references against complete referenced objects. "
                     "Full runtime behavior remains unverified."}
    if transitive:
        graph = compare_transitive_arm9(
            build_arm9, target_arm9, symbols, external, mappings, data_symbols, state_anchors)
        result["transitive_arm9"] = graph
        candidates = {}
        for layer in graph["layers"]:
            for item in layer["unmatched_targets"]:
                address, destination = int(item["build"], 16), int(item["target"], 16)
                if build[0] <= address < build[0] + len(build[3]):
                    candidates[address] = destination
        system_size = next(size for _, size, name in symbols if name == "gSystem")
        overlay_report = compare_overlay6(
            elf, build, target, candidates, state_anchors, system_size)
        result["overlay6_callees"] = overlay_report
        result["transitive_scope_breakdown"] = summarize_transitive_scope(graph, overlay_report)
        if overlay_report["mapping_conflicts"] or overlay_report["external_mapping_conflicts"]:
            raise ValueError("Conflicting encounter overlay call targets")
        overlay_external = {int(item["build"], 16): {int(v, 16) for v in item["targets"]}
                            for item in overlay_report["external_targets"]}
        overlay_arm9, _ = compare_mapped_external_arm9(
            build_arm9, target_arm9, symbols, overlay_external, mappings, data_symbols, state_anchors)
        result["overlay6_external_arm9"] = overlay_arm9
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("built", "target", "elf", "object"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--nm", default="arm-none-eabi-nm")
    parser.add_argument("--transitive", action="store_true", help="follow all matched ARM9 callees")
    args = parser.parse_args()
    print(json.dumps(verify(args.built, args.target, args.elf, args.object, args.nm, args.transitive), indent=2))


if __name__ == "__main__":
    main()
