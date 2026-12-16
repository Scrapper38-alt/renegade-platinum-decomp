import binascii
import struct
import unittest

from compare_save_contents import (
    BLOCK_POSITIONS, PLAYER_OFFSET, POKEDEX_OFFSET, crypt_words, decode_box_mon, decode_options, decode_party_mon,
    inspect_contents, newer_counter,
)
from check_save_blocks import SIGNATURE
from make_box_save_fixture import make_fixture
from make_box_stress_fixture import make_fixture as make_stress_fixture
from make_canalave_gate_fixture import make_fixture as make_gate_fixture, GATE_VAR, TICKET
from make_trainer_test_fixture import (
    evolution_save_inputs, level_turtwig_for_test, near_evolution_turtwig, save_inputs,
    traded_party_mon_for_test,
)
from make_roark_test_fixture import OREBURGH_CITY_GYM, roark_fixture, roark_inputs
from compare_save_contents import FIELD_OFFSET, PARTY_OFFSET, active_block


def make_box(personality):
    blocks = [bytearray(32) for _ in range(4)]
    struct.pack_into("<HHII", blocks[0], 0, 387, 17, 123, 456)
    blocks[0][12] = 81
    blocks[0][13] = 65
    struct.pack_into("<4H", blocks[1], 0, 33, 110, 71, 0)
    blocks[1][8:12] = bytes([35, 40, 25, 0])
    physical = [None] * 4
    for block, position in zip(blocks, BLOCK_POSITIONS[((personality >> 13) & 31) % 24]):
        physical[position] = block
    plain = b"".join(physical)
    checksum = sum(word for (word,) in struct.iter_unpack("<H", plain)) & 0xffff
    return struct.pack("<IHH", personality, 0, checksum) + crypt_words(plain, checksum)


def make_block(body, block_id, counter):
    footer = bytearray(20)
    struct.pack_into("<III", footer, 0, counter, counter, len(body) + 20)
    footer[12:16] = SIGNATURE
    footer[16] = block_id
    struct.pack_into("<H", footer, 18, binascii.crc_hqx(body, 0xffff))
    return body + footer


class SaveContentsTests(unittest.TestCase):
    def test_pc_storage_settings_are_compared(self):
        normal = bytearray(0x2000)
        struct.pack_into("<ii", normal, PARTY_OFFSET, 6, 0)
        struct.pack_into("<I", normal, POKEDEX_OFFSET, 0xbeefcafe)
        empty_box = bytes(8) + crypt_words(bytes(128), 0)
        boxes = bytearray(bytes(4) + empty_box * 540 + bytes(739))
        names = 4 + 540 * 0x88
        struct.pack_into("<I", boxes, 0, 17)
        struct.pack_into("<3H", boxes, names, 0x12, 0x13, 0xffff)
        boxes[names + 720] = 7
        boxes[names + 738] = 3
        data = make_block(normal, 0, 1) + make_block(boxes, 1, 1)
        settings = inspect_contents(data)["settings"]["pc_storage"]
        self.assertEqual(settings["current_box"], 17)
        self.assertEqual(settings["names"][0], [0x12, 0x13])
        self.assertEqual(settings["wallpapers"][0], 7)
        self.assertEqual(settings["unlocked_wallpapers"], 3)
        boxes[names + 720] = 8
        changed = make_block(normal, 0, 1) + make_block(boxes, 1, 1)
        self.assertNotEqual(settings, inspect_contents(changed)["settings"]["pc_storage"])

    def test_options_bitfields(self):
        block = bytearray(PLAYER_OFFSET + 2)
        struct.pack_into("<H", block, PLAYER_OFFSET, 2 | (1 << 4) | (1 << 6)
                         | (1 << 7) | (2 << 8) | (19 << 10) | (1 << 15))
        self.assertEqual(decode_options(block), {
            "text_speed": 2, "sound_mode": 1, "battle_style": 1,
            "battle_scene": 1, "button_mode": 2, "frame": 19, "reserved": 1,
        })

    def test_traded_fixture_changes_only_original_trainer_id(self):
        mon = make_box(7 << 13) + crypt_words(bytes(0x64), 7 << 13)
        original = decode_party_mon(mon)
        traded = decode_party_mon(traded_party_mon_for_test(mon))
        self.assertEqual(traded["ot_id"], original["ot_id"] ^ 0x12345678)
        for key in original.keys() - {"ot_id", "decrypted_box_sha256"}:
            self.assertEqual(traded[key], original[key])

    def test_all_block_orders_and_party_decryption(self):
        for order in range(32):
            personality = order << 13
            box = make_box(personality)
            party = bytearray(0x64)
            party[4] = 7
            struct.pack_into("<HH", party, 6, 25, 30)
            mon = decode_party_mon(box + crypt_words(party, personality))
            self.assertEqual((mon["species"], mon["held_item"], mon["moves"]),
                             (387, 17, [33, 110, 71, 0]))
            self.assertEqual((mon["level"], mon["hp"], mon["max_hp"]), (7, 25, 30))
            self.assertEqual(mon["friendship"], 81)

    def test_bad_checksum_and_decrypted_flag_rejected(self):
        box = bytearray(make_box(0))
        box[8] ^= 1
        with self.assertRaises(ValueError):
            decode_box_mon(box)
        box = bytearray(make_box(0))
        box[4] = 2
        with self.assertRaises(ValueError):
            decode_box_mon(box)

    def test_counter_wrap(self):
        self.assertTrue(newer_counter(0, 0xffffffff))
        self.assertFalse(newer_counter(0xffffffff, 0))
        self.assertTrue(newer_counter(8, 7))

    def test_box_slots_are_checked(self):
        normal = bytearray(0x2000)
        struct.pack_into("<ii", normal, 0x98, 6, 0)
        struct.pack_into("<I", normal, POKEDEX_OFFSET, 0xbeefcafe)
        empty_box = bytes(8) + crypt_words(bytes(128), 0)
        boxes = bytearray(bytes(4) + empty_box * 540 + bytes(739))
        boxes[4 + 31 * 0x88:4 + 32 * 0x88] = make_box(0)
        data = make_block(normal, 0, 1) + make_block(boxes, 1, 1)
        contents = inspect_contents(data)
        self.assertEqual(contents["pc_boxes"]["2:2"]["species"], 387)
        self.assertEqual(len(contents["pc_boxes"]), 1)

    def test_fixture_copies_party_without_changing_source(self):
        normal = bytearray(0x2000)
        struct.pack_into("<ii", normal, 0x98, 6, 1)
        struct.pack_into("<I", normal, POKEDEX_OFFSET, 0xbeefcafe)
        normal[0xa0:0xa0 + 0xec] = make_box(0) + crypt_words(bytes(0x64), 0)
        empty_box = bytes(8) + crypt_words(bytes(128), 0)
        data = make_block(normal, 0, 1) + make_block(bytes(4) + empty_box * 540 + bytes(739), 1, 1)
        fixture = make_fixture(data, box=2, slot=2)
        self.assertEqual(inspect_contents(data)["pc_boxes"], {})
        self.assertEqual(inspect_contents(fixture)["pc_boxes"]["2:2"]["species"], 387)
        with self.assertRaises(ValueError):
            make_fixture(fixture, box=2, slot=2)

    def test_full_pc_fixture_preserves_distinct_donor_records(self):
        normal = bytearray(0x2000)
        struct.pack_into("<ii", normal, PARTY_OFFSET, 6, 2)
        struct.pack_into("<I", normal, POKEDEX_OFFSET, 0xbeefcafe)
        for i, personality in enumerate((0, 1 << 13)):
            start = PARTY_OFFSET + 8 + i * 0xec
            normal[start:start + 0xec] = make_box(personality) + crypt_words(bytes(0x64), personality)
        empty_box = bytes(8) + crypt_words(bytes(128), 0)
        data = make_block(normal, 0, 1) + make_block(bytes(4) + empty_box * 540 + bytes(739), 1, 1)
        result, count = make_stress_fixture(data, [data])
        self.assertEqual(count, 2)
        self.assertEqual(inspect_contents(data)["pc_boxes"], {})
        boxes = inspect_contents(result)["pc_boxes"]
        self.assertEqual(len(boxes), 540)
        self.assertEqual(boxes["18:30"]["personality"], 1 << 13)
        self.assertEqual(boxes["1:1"]["personality"], 0)

    def test_canalave_gate_fixture_sets_ticket_and_resets_gate(self):
        normal = bytearray(0x2000)
        struct.pack_into("<ii", normal, PARTY_OFFSET, 6, 0)
        struct.pack_into("<I", normal, POKEDEX_OFFSET, 0xbeefcafe)
        empty_box = bytes(8) + crypt_words(bytes(128), 0)
        data = make_block(normal, 0, 1) + make_block(bytes(4) + empty_box * 540 + bytes(739), 1, 1)
        with_ticket = inspect_contents(make_gate_fixture(data, True))
        without_ticket = inspect_contents(make_gate_fixture(data, False))
        self.assertEqual(with_ticket["variables"][GATE_VAR - 0x4000], 0)
        self.assertEqual(sum(q for p in with_ticket["bag"] for i, q in p if i == TICKET), 1)
        self.assertEqual(sum(q for p in without_ticket["bag"] for i, q in p if i == TICKET), 0)

    def test_trainer_fixture_levels_turtwig_and_preserves_moves(self):
        mon = make_box(14 << 13) + crypt_words(bytes(0x64), 14 << 13)
        raised = decode_party_mon(level_turtwig_for_test(mon))
        self.assertEqual((raised["species"], raised["level"], raised["experience"]),
                         (387, 30, 21760))
        self.assertEqual(raised["moves"], [33, 110, 71, 0])
        self.assertEqual(raised["hp"], raised["max_hp"])
        self.assertEqual(save_inputs()[-1]["start"], 34700)

    def test_evolution_fixture_in_all_block_orders(self):
        for order in range(32):
            personality = order << 13
            mon = make_box(personality) + crypt_words(bytes(0x64), personality)
            info = decode_party_mon(near_evolution_turtwig(mon))
            self.assertEqual((info["species"], info["level"], info["experience"]), (387, 17, 3797))
            self.assertEqual((info["moves"][0], info["pp"][0]), (57, 99))
        events = evolution_save_inputs()
        self.assertTrue(all(a["end"] <= b["start"] for a, b in zip(events, events[1:])))
        cancelled = evolution_save_inputs(cancel=True)
        self.assertIn({"start": 15700, "end": 15704, "buttons": ["B"]}, cancelled)
        self.assertTrue(all(a["end"] <= b["start"] for a, b in zip(cancelled, cancelled[1:])))

    def test_roark_fixture_places_player_and_prioritizes_absorb(self):
        normal = bytearray(0x2000)
        struct.pack_into("<ii", normal, PARTY_OFFSET, 6, 1)
        mon = make_box(0) + crypt_words(bytes(0x64), 0)
        normal[PARTY_OFFSET + 8:PARTY_OFFSET + 8 + len(mon)] = mon
        struct.pack_into("<I", normal, POKEDEX_OFFSET, 0xbeefcafe)
        source = make_block(normal, 0, 1)
        result = active_block(roark_fixture(source), 0)
        self.assertEqual(struct.unpack_from("<5i", result, FIELD_OFFSET + 0x3c),
                         (OREBURGH_CITY_GYM, -1, 5, 4, 0))
        raised = decode_party_mon(result[PARTY_OFFSET + 8:PARTY_OFFSET + 8 + 0xec])
        self.assertEqual((raised["level"], raised["moves"][0]), (60, 71))
        self.assertEqual(decode_party_mon(mon)["moves"][0], 33)
        self.assertEqual(roark_inputs()[-1]["buttons"], ["A"])
        with self.assertRaises(ValueError):
            level_turtwig_for_test(mon, 101)


if __name__ == "__main__":
    unittest.main()
