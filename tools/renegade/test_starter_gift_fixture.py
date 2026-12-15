import binascii
import struct
import unittest
from unittest.mock import patch

from compare_save_contents import FIELD_OFFSET, FLAGS_OFFSET, PARTY_OFFSET, VARIABLE_COUNT
from make_starter_gift_fixture import (
    FIRST_GIFT_FLAG, GIFT_FINISHED_FLAG, GIFT_INTRO_FLAG, LAB, LAB_STATE_VAR,
    PLAYER_STARTER_VAR, STARTERS, starter_gift_fixture, starter_gift_inputs,
)


class StarterGiftFixtureTest(unittest.TestCase):
    def setUp(self):
        self.source = bytearray(16384)
        struct.pack_into("<ii", self.source, PARTY_OFFSET, 6, 1)
        self.source[PARTY_OFFSET + 8:PARTY_OFFSET + 8 + 0xec] = bytes(range(236))
        self.block = {"start": 0, "footer": 16000}

    @patch("make_starter_gift_fixture.active_block_info")
    def test_fixture_sets_variables_flags_and_party(self, active):
        active.return_value = self.block
        original = bytes(self.source)
        for starter, species in STARTERS.items():
            data = starter_gift_fixture(self.source, starter, 6)
            self.assertEqual(struct.unpack_from("<ii", data, PARTY_OFFSET), (6, 6))
            first = data[PARTY_OFFSET + 8:PARTY_OFFSET + 8 + 0xec]
            for slot in range(1, 6):
                offset = PARTY_OFFSET + 8 + slot * 0xec
                self.assertEqual(data[offset:offset + 0xec], first)
            for var, value in ((PLAYER_STARTER_VAR, species), (LAB_STATE_VAR, 1)):
                self.assertEqual(struct.unpack_from("<H", data, FLAGS_OFFSET + 2 * (var - 16384))[0], value)
            for offset in (0, 0x3c):
                self.assertEqual(struct.unpack_from("<5i", data, FIELD_OFFSET + offset), (LAB, -1, 18, 5, 0))
            flags = FLAGS_OFFSET + VARIABLE_COUNT * 2
            for flag, expected in ((GIFT_INTRO_FLAG, True), (GIFT_FINISHED_FLAG, False), (FIRST_GIFT_FLAG, False)):
                self.assertEqual(bool(data[flags + flag // 8] & (1 << (flag % 8))), expected)
            self.assertEqual(struct.unpack_from("<H", data, 16018)[0], binascii.crc_hqx(data[:16000], 0xffff))
        self.assertEqual(bytes(self.source), original)

    def test_invalid_party_count(self):
        for count in (0, 7):
            with self.assertRaises(ValueError):
                starter_gift_fixture(self.source, party_count=count)

    def test_inputs_open_save_menu_after_dialogue(self):
        events = starter_gift_inputs()
        self.assertEqual(sum(event["buttons"] == ["X"] for event in events), 1)
        self.assertTrue(all(event["end"] > event["start"] for event in events))


if __name__ == "__main__":
    unittest.main()
