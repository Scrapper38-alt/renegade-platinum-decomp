#!/usr/bin/env python3
"""Compare selected US Platinum save contents after a save round trip."""

import argparse
import hashlib
import json
from pathlib import Path
import struct

from check_save_blocks import inspect_blocks

# SaveTableEntry_BodySize adds 4-byte alignment (including a full word
# when already aligned) and a 4-byte checksum field. Sizes are from
# SystemData, PlayerSave, Party and Bag in the US Platinum build.
PARTY_OFFSET = (0x5c + 8) + (0x2c + 8)
PARTY_SIZE = 8 + 6 * 0xec
BAG_OFFSET = PARTY_OFFSET + PARTY_SIZE + 8
BAG_POCKETS = (165, 50, 100, 12, 40, 64, 15, 30)
BAG_SIZE = sum(BAG_POCKETS) * 4 + 4
FLAGS_OFFSET = BAG_OFFSET + BAG_SIZE + 8
VARIABLE_COUNT = 16672 - 16384
FLAG_COUNT = 2912
PLAYER_OFFSET = 0x64
# The next two save entries are Poketch and FieldOverworldState.
FIELD_OFFSET = FLAGS_OFFSET + (VARIABLE_COUNT * 2 + FLAG_COUNT // 8) + 8 + 0x120
POKEDEX_OFFSET = FIELD_OFFSET + 0xa8
POKEDEX_SIZE = 0x324

# Each tuple gives the physical positions of blocks A, B, C and D,
# as in BoxPokemon_GetDataBlock.
BLOCK_POSITIONS = (
    (0, 1, 2, 3), (0, 1, 3, 2), (0, 2, 1, 3), (0, 3, 1, 2),
    (0, 2, 3, 1), (0, 3, 2, 1), (1, 0, 2, 3), (1, 0, 3, 2),
    (2, 0, 1, 3), (3, 0, 1, 2), (2, 0, 3, 1), (3, 0, 2, 1),
    (1, 2, 0, 3), (1, 3, 0, 2), (2, 1, 0, 3), (3, 1, 0, 2),
    (2, 3, 0, 1), (3, 2, 0, 1), (1, 2, 3, 0), (1, 3, 2, 0),
    (2, 1, 3, 0), (3, 1, 2, 0), (2, 3, 1, 0), (3, 2, 1, 0),
)


def crypt_words(data, seed):
    if len(data) % 2:
        raise ValueError("Expected whole halfwords")
    result = bytearray()
    for (word,) in struct.iter_unpack("<H", data):
        seed = (seed * 1103515245 + 24691) & 0xffffffff
        result.extend(struct.pack("<H", word ^ (seed >> 16)))
    return bytes(result)


def decode_box_mon(data):
    if len(data) != 0x88:
        raise ValueError("Invalid boxed Pokémon size")
    personality, flags, checksum = struct.unpack_from("<IHH", data)
    if flags & 3:
        raise ValueError("Pokémon data is marked decrypted")
    blocks = crypt_words(data[8:0x88], checksum)
    if sum(word for (word,) in struct.iter_unpack("<H", blocks)) & 0xffff != checksum:
        raise ValueError("Pokémon checksum mismatch")
    positions = BLOCK_POSITIONS[((personality >> 13) & 31) % 24]
    a, b = (blocks[pos * 32:(pos + 1) * 32] for pos in positions[:2])
    return {
        "personality": personality,
        "species": struct.unpack_from("<H", a)[0],
        "held_item": struct.unpack_from("<H", a, 2)[0],
        "ot_id": struct.unpack_from("<I", a, 4)[0],
        "experience": struct.unpack_from("<I", a, 8)[0],
        "friendship": a[12],
        "ability": a[13],
        "moves": list(struct.unpack_from("<4H", b)),
        "pp": list(b[8:12]),
        "decrypted_box_sha256": hashlib.sha256(blocks).hexdigest(),
    }


def decode_party_mon(data):
    if len(data) != 0xec:
        raise ValueError("Invalid party Pokémon size")
    result = decode_box_mon(data[:0x88])
    party = crypt_words(data[0x88:], result["personality"])
    result.update(level=party[4], hp=struct.unpack_from("<H", party, 6)[0],
                  max_hp=struct.unpack_from("<H", party, 8)[0],
                  decrypted_party_sha256=hashlib.sha256(party).hexdigest())
    return result


def decode_options(block):
    """Decode the US Platinum Options bitfield from PlayerSave."""
    value = struct.unpack_from("<H", block, PLAYER_OFFSET)[0]
    return {
        "text_speed": value & 0xf,
        "sound_mode": (value >> 4) & 3,
        "battle_style": (value >> 6) & 1,
        "battle_scene": (value >> 7) & 1,
        "button_mode": (value >> 8) & 3,
        "frame": (value >> 10) & 31,
        "reserved": (value >> 15) & 1,
    }


def decode_pc_settings(boxes):
    """Read PC box names, wallpapers and the selected box from PCBoxes."""
    names_start = 4 + 540 * 0x88
    wallpapers_start = names_start + 18 * 20 * 2
    if len(boxes) < wallpapers_start + 19:
        raise ValueError("PC save block lacks box settings")
    current = struct.unpack_from("<I", boxes)[0]
    if current >= 18:
        raise ValueError("Invalid current PC box")
    names = []
    for i in range(18):
        chars = struct.unpack_from("<20H", boxes, names_start + i * 40)
        names.append(list(chars[:chars.index(0xffff)] if 0xffff in chars else chars))
    return {"current_box": current, "names": names,
            "wallpapers": list(boxes[wallpapers_start:wallpapers_start + 18]),
            "unlocked_wallpapers": boxes[wallpapers_start + 18]}


def newer_counter(a, b):
    # SaveCheckInfo_CompareCounters handles the immediate wrap explicitly.
    if a == 0xffffffff and b == 0:
        return False
    if a == 0 and b == 0xffffffff:
        return True
    return a > b


def active_block_info(data, block_id):
    candidates = [b for b in inspect_blocks(data) if b["block_id"] == block_id and b["crc_valid"]]
    if not candidates:
        raise ValueError(f"No valid save block {block_id}")
    best = candidates[0]
    for block in candidates[1:]:
        if (newer_counter(block["save_counter"], best["save_counter"])
            or (block["save_counter"] == best["save_counter"]
                and newer_counter(block["block_counter"], best["block_counter"]))):
            best = block
    return best


def active_block(data, block_id):
    best = active_block_info(data, block_id)
    return data[best["start"]:best["footer"]]


def inspect_contents(data):
    block = active_block(data, 0)
    if len(block) < FLAGS_OFFSET + VARIABLE_COUNT * 2 + FLAG_COUNT // 8:
        raise ValueError("Normal block too small for US Platinum layout")
    capacity, count = struct.unpack_from("<ii", block, PARTY_OFFSET)
    if not 0 <= count <= capacity <= 6:
        raise ValueError("Invalid party capacity or count")
    party = [
        decode_party_mon(block[PARTY_OFFSET + 8 + i * 0xec:PARTY_OFFSET + 8 + (i + 1) * 0xec])
        for i in range(count)
    ]
    pockets = []
    pos = BAG_OFFSET
    for size in BAG_POCKETS:
        entries = [list(struct.unpack_from("<HH", block, pos + i * 4)) for i in range(size)]
        pockets.append([entry for entry in entries if entry[0] or entry[1]])
        pos += size * 4
    registered = struct.unpack_from("<I", block, pos)[0]
    variables = list(struct.unpack_from(f"<{VARIABLE_COUNT}H", block, FLAGS_OFFSET))
    flags = block[FLAGS_OFFSET + VARIABLE_COUNT * 2:FLAGS_OFFSET + VARIABLE_COUNT * 2 + FLAG_COUNT // 8]
    if len(block) < POKEDEX_OFFSET + POKEDEX_SIZE:
        raise ValueError("Normal block too small for Pokédex")
    dex = block[POKEDEX_OFFSET:POKEDEX_OFFSET + POKEDEX_SIZE]
    if struct.unpack_from("<I", dex)[0] != 0xbeefcafe:
        raise ValueError("Invalid Pokédex signature")
    def dex_species(offset):
        return [species for species in range(1, 494)
                if dex[offset + (species - 1) // 8] & (1 << ((species - 1) % 8))]

    player = block[PLAYER_OFFSET:PLAYER_OFFSET + 0x26]
    location = list(struct.unpack_from("<5i", block, FIELD_OFFSET))
    boxes = active_block(data, 1)
    if len(boxes) < 4 + 540 * 0x88:
        raise ValueError("Box save block too small for US Platinum layout")
    boxed = {}
    for slot in range(540):
        start = 4 + slot * 0x88
        mon = decode_box_mon(boxes[start:start + 0x88])
        if mon["species"]:
            boxed[f"{slot // 30 + 1}:{slot % 30 + 1}"] = mon
    settings = decode_options(block)
    settings["pc_storage"] = decode_pc_settings(boxes)
    return {"party": party, "bag": pockets, "registered_item": registered,
            "variables": variables, "flags": flags.hex(), "pc_boxes": boxed,
            "player": player.hex(), "settings": settings, "location": location,
            "pokedex": {"caught": dex_species(4), "seen": dex_species(68),
                       "data_sha256": hashlib.sha256(dex).hexdigest()}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("first", type=Path)
    parser.add_argument("second", type=Path)
    args = parser.parse_args()
    first, second = (inspect_contents(path.read_bytes()) for path in (args.first, args.second))
    differences = {key: {"first": first[key], "second": second[key]}
                   for key in first if first[key] != second[key]}
    print(json.dumps({"matching_categories": len(first) - len(differences),
                      "total_categories": len(first), "party": first["party"],
                      "differences": differences}, indent=2))
    if differences:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
