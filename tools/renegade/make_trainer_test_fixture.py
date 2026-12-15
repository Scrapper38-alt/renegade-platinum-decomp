#!/usr/bin/env python3
"""Create a diagnostic Route 202 trainer battle save and input sequence."""

import argparse
import binascii
import json
from pathlib import Path
import struct

from compare_save_contents import (
    BLOCK_POSITIONS, FIELD_OFFSET, FLAGS_OFFSET, PARTY_OFFSET, VARIABLE_COUNT,
    active_block_info, crypt_words, decode_party_mon,
)

# The save-loading path checks this flag before creating fresh map objects
# at the special location. It clears the flag during the transition.
COMMUNICATION_CLUB_ACCESSIBLE = 2406
ROUTE_202 = 343


def traded_party_mon_for_test(mon):
    """Change only the original trainer ID of an encrypted party Pokémon."""
    info = decode_party_mon(mon)
    result = bytearray(mon)
    personality, _, checksum = struct.unpack_from("<IHH", result)
    plain = bytearray(crypt_words(result[8:0x88], checksum))
    position = BLOCK_POSITIONS[((personality >> 13) & 31) % 24][0] * 32
    struct.pack_into("<I", plain, position + 4, info["ot_id"] ^ 0x12345678)
    checksum = sum(word for (word,) in struct.iter_unpack("<H", plain)) & 0xffff
    struct.pack_into("<H", result, 6, checksum)
    result[8:0x88] = crypt_words(plain, checksum)
    return bytes(result)


def level_turtwig_for_test(mon, level=30, absorb_first=False, first_move=None, ability=None):
    """Set a Turtwig's test level and optionally put Absorb first."""
    if not 1 <= level <= 100:
        raise ValueError("Level must be between 1 and 100")
    info = decode_party_mon(mon)
    if info["species"] != 387 or 71 not in info["moves"]:
        raise ValueError("The first party Pokémon must be Turtwig with Absorb")
    result = bytearray(mon)
    personality, _, checksum = struct.unpack_from("<IHH", result)
    plain = bytearray(crypt_words(result[8:0x88], checksum))
    order = BLOCK_POSITIONS[((personality >> 13) & 31) % 24]
    a, b = order[0] * 32, order[1] * 32
    if absorb_first:
        moves = list(struct.unpack_from("<4H", plain, b))
        index = moves.index(71)
        moves[0], moves[index] = moves[index], moves[0]
        struct.pack_into("<4H", plain, b, *moves)
        for offset in (8, 12):
            plain[b + offset], plain[b + offset + index] = plain[b + offset + index], plain[b + offset]
    if first_move is not None:
        move, pp = first_move
        struct.pack_into("<H", plain, b, move)
        plain[b + 8] = pp
        plain[b + 12] = 0
    if ability is not None:
        plain[a + 13] = ability
    experience = (6 * level ** 3) // 5 - 15 * level ** 2 + 100 * level - 140
    struct.pack_into("<I", plain, a + 8, experience)
    iv_bits = struct.unpack_from("<I", plain, b + 16)[0]
    ivs = [(iv_bits >> (5 * i)) & 31 for i in range(6)]
    evs = plain[a + 16:a + 22]
    # Turtwig base stats in res/pokemon/turtwig/data.json.
    base = (55, 68, 64, 31, 45, 55)
    hp = (2 * base[0] + ivs[0] + evs[0] // 4) * level // 100 + level + 10
    up, down = divmod(personality % 25, 5)
    stats = []
    for i in range(1, 6):
        stat = (2 * base[i] + ivs[i] + evs[i] // 4) * level // 100 + 5
        if up != down:
            if i - 1 == up:
                stat = stat * 110 // 100
            elif i - 1 == down:
                stat = stat * 90 // 100
        stats.append(stat)
    checksum = sum(word for (word,) in struct.iter_unpack("<H", plain)) & 0xffff
    struct.pack_into("<H", result, 6, checksum)
    result[8:0x88] = crypt_words(plain, checksum)
    party = bytearray(crypt_words(result[0x88:], personality))
    party[4] = level
    struct.pack_into("<7H", party, 6, hp, hp, *stats)
    result[0x88:] = crypt_words(party, personality)
    return bytes(result)


def near_evolution_turtwig(mon):
    """Place Turtwig one experience point below level 18 for a battle test."""
    result = bytearray(level_turtwig_for_test(mon, 17, True, (57, 99)))
    personality, _, checksum = struct.unpack_from("<IHH", result)
    plain = bytearray(crypt_words(result[8:0x88], checksum))
    order = BLOCK_POSITIONS[((personality >> 13) & 31) % 24]
    struct.pack_into("<I", plain, order[0] * 32 + 8,
                     (6 * 18 ** 3) // 5 - 15 * 18 ** 2 + 100 * 18 - 140 - 1)
    checksum = sum(word for (word,) in struct.iter_unpack("<H", plain)) & 0xffff
    struct.pack_into("<H", result, 6, checksum)
    result[8:0x88] = crypt_words(plain, checksum)
    return bytes(result)


def make_fixture(data, evolve=False):
    data = bytearray(data)
    block = active_block_info(data, 0)
    start = block["start"]
    # Set the special return location to the path south of Youngster Logan.
    struct.pack_into("<5i", data, start + FIELD_OFFSET + 0x3c, ROUTE_202, -1, 185, 810, 0)
    flag = COMMUNICATION_CLUB_ACCESSIBLE
    data[start + FLAGS_OFFSET + VARIABLE_COUNT * 2 + flag // 8] |= 1 << (flag % 8)
    capacity, count = struct.unpack_from("<ii", data, start + PARTY_OFFSET)
    if not 1 <= count <= capacity <= 6:
        raise ValueError("Expected a nonempty party")
    mon = start + PARTY_OFFSET + 8
    data[mon:mon + 0xec] = (near_evolution_turtwig(data[mon:mon + 0xec]) if evolve
                             else level_turtwig_for_test(data[mon:mon + 0xec]))
    checksum = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, checksum)
    return bytes(data)


def battle_inputs():
    events = [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(4800, 6600, 120)]
    events += [{"start": 7000, "end": 7050, "buttons": ["UP"]},
               {"start": 7300, "end": 7500, "buttons": ["DOWN"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(7800, 9400, 100)]
    events += [{"start": 9400, "end": 9406, "buttons": ["DOWN"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(9500, 17000, 160)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(17060, 30000, 160)]
    return events


def save_inputs():
    events = battle_inputs()
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(30060, 33000, 160)]
    events += [{"start": 33000, "end": 33006, "buttons": ["X"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["DOWN"]}
               for f in (33100, 33200, 33300, 33400)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in (33500, 33700, 33900, 34100, 34300, 34500, 34700)]
    return events


def evolution_save_inputs(cancel=False):
    """Finish Logan's battle and evolution, then save without reinteracting."""
    # Surf is in the first slot in the evolution fixture.
    events = [event for event in battle_inputs() if event["start"] < 18000
              and event["start"] != 9400]
    events += [{"start": f, "end": f + 6, "buttons": ["B"]}
               for f in range(18000, 21000, 100)]
    events.append({"start": 21100, "end": 21106, "buttons": ["X"]})
    events += [{"start": f, "end": f + 6, "buttons": ["DOWN"]}
               for f in (21200, 21300, 21400, 21500)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in (21700, 21900, 22100, 22300, 22500)]
    if cancel:
        events = [event for event in events if not 15700 <= event["start"] < 17500]
        events += [{"start": f, "end": f + 4, "buttons": ["B"]}
                   for f in range(15700, 17500, 20)]
        events.sort(key=lambda event: event["start"])
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path, help="Local save with Turtwig and Absorb")
    parser.add_argument("output", type=Path, help="New diagnostic save")
    parser.add_argument("inputs", type=Path, help="New input JSON file")
    parser.add_argument("--save-inputs", action="store_true", help="Include the post-battle save sequence")
    parser.add_argument("--evolve", action="store_true", help="Prepare Turtwig for a level evolution")
    parser.add_argument("--cancel-evolution", action="store_true", help="Prepare and cancel the level evolution")
    args = parser.parse_args()
    fixture = make_fixture(args.source.read_bytes(), args.evolve or args.cancel_evolution)
    # Exclusive creation protects existing saves and input files.
    with args.output.open("xb") as f:
        f.write(fixture)
    with args.inputs.open("x") as f:
        inputs = evolution_save_inputs(args.cancel_evolution) if args.evolve or args.cancel_evolution else (
            save_inputs() if args.save_inputs else battle_inputs())
        json.dump(inputs, f)
        f.write("\n")


if __name__ == "__main__":
    main()
