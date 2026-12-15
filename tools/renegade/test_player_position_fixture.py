import binascii
import struct
import unittest
from unittest.mock import patch

from compare_save_contents import FIELD_OFFSET
from make_player_position_fixture import OBJECTS_OFFSET, position_fixture


class PlayerPositionFixtureTests(unittest.TestCase):
    def setUp(self):
        self.data = bytearray(0x5000)
        self.block = {"start": 0, "footer": 0x4fec}
        struct.pack_into("<5i", self.data, FIELD_OFFSET, 73, -1, 3, 3, 0)
        struct.pack_into("<I", self.data, OBJECTS_OFFSET, 1)
        self.data[OBJECTS_OFFSET + 8] = 255

    @patch("make_player_position_fixture.active_block_info")
    def test_moves_both_location_and_avatar(self, block_info):
        block_info.return_value = self.block
        result = position_fixture(self.data, 73, 4, 4, 1)
        self.assertEqual(struct.unpack_from("<5i", result, FIELD_OFFSET), (73, -1, 4, 4, 1))
        self.assertEqual(struct.unpack_from("<5i", result, FIELD_OFFSET + 0x3c), (73, -1, 4, 4, 1))
        self.assertEqual(struct.unpack_from("<6h", result, OBJECTS_OFFSET + 32), (4, 0, 4, 4, 0, 4))
        self.assertEqual(struct.unpack_from("<H", result, 0x4ffe)[0],
                         binascii.crc_hqx(result[:0x4fec], 0xffff))

    @patch("make_player_position_fixture.active_block_info")
    def test_rejects_wrong_map_and_missing_avatar(self, block_info):
        block_info.return_value = self.block
        with self.assertRaises(ValueError):
            position_fixture(self.data, 72, 4, 4, 1)
        self.data[OBJECTS_OFFSET + 8] = 0
        with self.assertRaises(ValueError):
            position_fixture(self.data, 73, 4, 4, 1)

    def test_rejects_invalid_coordinates(self):
        with self.assertRaises(ValueError):
            position_fixture(self.data, 73, 32768, 4, 1)


if __name__ == "__main__":
    unittest.main()
