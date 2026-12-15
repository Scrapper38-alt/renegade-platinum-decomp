import struct
import unittest

from compare_save_contents import (
    BAG_OFFSET, PARTY_OFFSET, active_block, crypt_words, decode_party_mon,
)
from make_stone_evolution_fixture import STONE_EVOLUTIONS, stone_fixture, stone_inputs
from test_compare_save_contents import make_block, make_box


class StoneEvolutionTests(unittest.TestCase):
    def test_fixture_in_all_block_orders(self):
        for order in range(32):
            personality = order << 13
            body = bytearray(0x2000)
            struct.pack_into("<ii", body, PARTY_OFFSET, 6, 1)
            mon = make_box(personality) + crypt_words(bytes(0x64), personality)
            body[PARTY_OFFSET + 8:PARTY_OFFSET + 8 + len(mon)] = mon
            source = make_block(body, 0, 1)
            result = active_block(stone_fixture(source), 0)
            evolved = decode_party_mon(result[PARTY_OFFSET + 8:PARTY_OFFSET + 8 + 0xec])
            self.assertEqual(evolved["species"], 133)
            self.assertEqual(evolved["ability"], 50)
            self.assertEqual(evolved["moves"], [33, 110, 71, 0])
            self.assertEqual(struct.unpack_from("<HH", result, BAG_OFFSET), (82, 1))
            self.assertEqual(decode_party_mon(mon)["species"], 387)

    def test_inputs_do_not_overlap(self):
        events = stone_inputs()
        self.assertTrue(all(a["end"] < b["start"] for a, b in zip(events, events[1:])))
        self.assertEqual(events[-1]["start"], 19000)

    def test_selected_stone_is_added(self):
        body = bytearray(0x2000)
        struct.pack_into("<ii", body, PARTY_OFFSET, 6, 1)
        mon = make_box(0) + crypt_words(bytes(0x64), 0)
        body[PARTY_OFFSET + 8:PARTY_OFFSET + 8 + len(mon)] = mon
        source = make_block(body, 0, 1)
        for stone, (item, _) in STONE_EVOLUTIONS.items():
            result = active_block(stone_fixture(source, stone), 0)
            self.assertEqual(struct.unpack_from("<HH", result, BAG_OFFSET), (item, 1))


if __name__ == "__main__":
    unittest.main()
