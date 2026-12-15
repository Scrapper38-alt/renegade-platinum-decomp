#!/usr/bin/env python3
"""Compare the first post-starter save in the player's Twinleaf house."""

import argparse
import hashlib
import json
from pathlib import Path
import struct

from compare_new_game_saves import DAILY_RANDOM_LEVEL, LOTTERY_TRAINER_ID_LOW, TRAINER_ID_OFFSET
from compare_save_contents import (
    BLOCK_POSITIONS, PARTY_OFFSET, VARIABLE_COUNT, active_block, crypt_words, inspect_contents,
)


def box_hash_without_owner(data):
    """Hash all decrypted box bytes after clearing only the original trainer ID."""
    personality, flags, checksum = struct.unpack_from("<IHH", data)
    if flags & 3 or len(data) != 0x88:
        raise ValueError("Invalid encrypted box")
    blocks = bytearray(crypt_words(data[8:], checksum))
    if sum(word for (word,) in struct.iter_unpack("<H", blocks)) & 0xffff != checksum:
        raise ValueError("Pokémon checksum mismatch")
    position = BLOCK_POSITIONS[((personality >> 13) & 31) % 24][0] * 32
    blocks[position + 4:position + 8] = bytes(4)
    return hashlib.sha256(blocks).hexdigest()


def normalize_save(data):
    contents = inspect_contents(data)
    if (contents["location"][0] != 414 or len(contents["party"]) != 1
            or contents["party"][0]["species"] not in (387, 390, 393)
            or len(contents["variables"]) != VARIABLE_COUNT):
        raise ValueError("Expected the first starter save in the Twinleaf player house")
    level = contents["variables"][DAILY_RANDOM_LEVEL - 0x4000]
    if not 2 <= level <= 99:
        raise ValueError("Daily random level outside the native range")
    player = bytearray.fromhex(contents["player"])
    owner = int.from_bytes(player[TRAINER_ID_OFFSET:TRAINER_ID_OFFSET + 4], "little")
    mon = contents["party"][0]
    if mon["ot_id"] != owner:
        raise ValueError("Starter does not belong to the saved player")
    block = active_block(data, 0)
    start = PARTY_OFFSET + 8
    mon["decrypted_box_sha256"] = box_hash_without_owner(block[start:start + 0x88])
    mon["ot_id"] = 0
    player[TRAINER_ID_OFFSET:TRAINER_ID_OFFSET + 4] = bytes(4)
    contents["player"] = player.hex()
    for variable in (LOTTERY_TRAINER_ID_LOW, DAILY_RANDOM_LEVEL):
        contents["variables"][variable - 0x4000] = 0
    return contents


def compare(first, second):
    raw_a, raw_b = inspect_contents(first), inspect_contents(second)
    a, b = normalize_save(first), normalize_save(second)
    return {"strict_matching_categories": sum(raw_a[key] == raw_b[key] for key in raw_a),
            "matching_categories": sum(a[key] == b[key] for key in a),
            "total_categories": len(a),
            "normalization": ["trainer_id", "starter_original_trainer_id",
                              "lottery_variable_0x403c", "daily_variable_0x4041"],
            "unexpected_categories": [key for key in a if a[key] != b[key]],
            "starter_species": [a["party"][0]["species"], b["party"][0]["species"]]}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("first", type=Path)
    parser.add_argument("second", type=Path)
    args = parser.parse_args()
    result = compare(args.first.read_bytes(), args.second.read_bytes())
    print(json.dumps(result, indent=2))
    if result["unexpected_categories"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
