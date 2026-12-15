#!/usr/bin/env python3
"""Prepare local diagnostic saves immediately before the other Gym Leaders."""

import argparse
import binascii
import json
from pathlib import Path
import struct

from make_trainer_test_fixture import (
    FIELD_OFFSET, PARTY_OFFSET, active_block_info, level_turtwig_for_test, make_fixture,
)
from compare_save_contents import FLAGS_OFFSET, VARIABLE_COUNT, crypt_words

# Map IDs and leader positions are from the native map headers and events.
GYMS = {
    "gardenia": (67, 11, 3),
    "fantina": (91, 4, 10),
    "maylene": (133, 12, 4),
    "wake": (122, 13, 4),
    "byron": (35, 16, 3),
    "candice": (167, 11, 3),
    "volkner": (156, 11, 3),
}

# These leaders are hidden until their story scenes clear the flags.
LEADER_HIDE_FLAGS = {"maylene": 664, "wake": 527}
# Normal save block offset of MiscSaveBlock.persistedMapFeatures in US Platinum.
PERSISTED_MAP_FEATURES_OFFSET = 0x27c4
CANALAVE_FEATURE_ID = 3
CANALAVE_INITIAL_PLATFORM_B = (6, 7, 8, 10, 11, 16, 18, 19, 21, 23)


def boost_diagnostic_stats(mon):
    """Use high stored party stats so battle outcomes do not depend on AI rolls."""
    data = bytearray(mon)
    personality = struct.unpack_from("<I", data)[0]
    party = bytearray(crypt_words(data[0x88:], personality))
    struct.pack_into("<7H", party, 6, *([999] * 7))
    data[0x88:] = crypt_words(party, personality)
    return bytes(data)


def gym_fixture(source, leader, test_pp=15, test_move=242):
    map_id, x, z = GYMS[leader]
    data = bytearray(make_fixture(source))
    block = active_block_info(data, 0)
    start = block["start"]
    spawn_z = 10 if leader == "byron" else z + 1
    struct.pack_into("<5i", data, start + FIELD_OFFSET + 0x3c, map_id, -1, x, spawn_z, 0)
    if leader == "byron":
        # A normal entry runs CanalaveGym_Init. The special return path skips
        # it, so initialize the same persisted platform state in this fixture.
        pos = start + PERSISTED_MAP_FEATURES_OFFSET
        data[pos:pos + 36] = bytes(36)
        struct.pack_into("<II", data, pos, CANALAVE_FEATURE_ID,
                         sum(1 << i for i in CANALAVE_INITIAL_PLATFORM_B))
    if leader in LEADER_HIDE_FLAGS:
        flag = LEADER_HIDE_FLAGS[leader]
        data[start + FLAGS_OFFSET + VARIABLE_COUNT * 2 + flag // 8] &= ~(1 << (flag % 8))
    mon = start + PARTY_OFFSET + 8
    # Crunch is used for this diagnostic battle regardless of learnset.
    data[mon:mon + 0xec] = boost_diagnostic_stats(level_turtwig_for_test(
        data[mon:mon + 0xec], 100, True, (test_move, test_pp), 40))
    checksum = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, checksum)
    return bytes(data)


def gym_inputs(leader=None):
    events = [{"start": f, "end": f + 6, "buttons": ["A"]}
              for f in range(4800, 6600, 120)]
    events += [{"start": 7000, "end": 7030, "buttons": ["UP"]},
               {"start": 7100, "end": 7106, "buttons": ["A"]}]
    if leader == "byron":
        events = events[:-1]
        events += [{"start": 7600, "end": 8100, "buttons": ["UP"]},
                   {"start": 8200, "end": 8206, "buttons": ["A"]}]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in range(8400 if leader == "byron" else 7300, 25000, 100)]
    # B advances remaining dialogue without talking to the leader again.
    events += [{"start": f, "end": f + 6, "buttons": ["B"]}
               for f in range(25000, 36000, 100)]
    events.append({"start": 36100, "end": 36106, "buttons": ["X"]})
    events += [{"start": f, "end": f + 6, "buttons": ["DOWN"]}
               for f in (36200, 36300, 36400, 36500)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]}
               for f in (36700, 36900, 37100, 37300, 37500)]
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("leader", choices=GYMS)
    parser.add_argument("source", type=Path)
    parser.add_argument("save", type=Path)
    parser.add_argument("inputs", type=Path)
    args = parser.parse_args()
    fixture = gym_fixture(args.source.read_bytes(), args.leader)
    with args.save.open("xb") as output:
        output.write(fixture)
    with args.inputs.open("x") as output:
        json.dump(gym_inputs(args.leader), output)
        output.write("\n")


if __name__ == "__main__":
    main()
