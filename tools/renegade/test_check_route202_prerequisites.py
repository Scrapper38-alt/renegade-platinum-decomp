import struct
import unittest

from check_route202_prerequisites import check_block, FIELD_OFFSET, FLAGS_OFFSET, VARIABLE_COUNT


class Route202PrerequisitesTests(unittest.TestCase):
    def test_requires_parcel_even_after_pokedex(self):
        block = bytearray(FIELD_OFFSET + 20)
        struct.pack_into("<i", block, FIELD_OFFSET, 343)
        flags = FLAGS_OFFSET + VARIABLE_COUNT * 2
        block[flags + 144 // 8] |= 1 << (144 % 8)
        checks = check_block(block)
        self.assertTrue(checks["pokedex_received"])
        self.assertFalse(checks["parcel_received"])
        block[flags + 143 // 8] |= 1 << (143 % 8)
        self.assertTrue(all(check_block(block).values()))

    def test_rejects_already_completed_route(self):
        block = bytearray(FIELD_OFFSET + 20)
        struct.pack_into("<H", block, FLAGS_OFFSET + (16519 - 16384) * 2, 1)
        self.assertFalse(check_block(block)["route_state_zero"])
