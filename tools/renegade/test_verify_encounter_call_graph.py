import struct
import unittest
from unittest.mock import patch

from verify_encounter_call_graph import (
    compare_data_literals, compare_external_arm9, compare_rng_routine, compare_unown_tables,
)


class EncounterCallGraphTest(unittest.TestCase):
    def test_data_literal_requires_matching_referenced_object(self):
        a = bytearray(32)
        b = bytearray(32)
        a[16:20] = b[20:24] = b"abcd"
        x, y = struct.pack("<I", 0x1011), struct.pack("<I", 0x2015)
        args = (0x1000, 0x2000, (0x1000, a), (0x2000, b),
                [(0x1010, 4, "table")])
        self.assertEqual(compare_data_literals(x, y, *args, [(0x1000, "d")]),
                         (True, [{"symbol": "table", "bytes": 4, "offset": 1}]))
        b[20] = 0
        self.assertFalse(compare_data_literals(x, y, *args, [(0x1000, "d")])[0])
        b[20] = ord("a")
        self.assertFalse(compare_data_literals(x, y, *args, [(0x1000, "t")])[0])

    def test_external_bodies_require_complete_byte_equality(self):
        left = (0x1000, b"abcdEFGH")
        right = (0x2000, b"abcdEFGx")
        symbols = [(0x1000, 4, "first"), (0x1004, 4, "second"), (0x1008, 4, "outside")]
        calls = {0x1000: {0x2000}, 0x1004: {0x2004}, 0x1008: {0x2008}}
        self.assertEqual(compare_external_arm9(left, right, symbols, calls),
                         [{"symbol": "first", "bytes": 4}])

    def test_unown_table_checks_relocated_pointers_and_form_bytes(self):
        bases = (0x02001000, 0x02002000)
        images = []
        for base in bases:
            data = bytearray(128)
            for i, count in enumerate((20, 1, 1, 1, 1, 1, 1, 2)):
                offset = 64 + i * 4
                struct.pack_into("<II", data, i * 8, count, base + offset)
            images.append((base, None, None, data))
        self.assertEqual(compare_unown_tables(*images, 0), {"groups": 8, "form_entries": 28})
        images[1][3][65] = 1
        with self.assertRaises(ValueError):
            compare_unown_tables(*images, 0)
        images[1][3][65] = 0
        struct.pack_into("<I", images[1][3], 4, bases[1] + 68)
        with self.assertRaises(ValueError):
            compare_unown_tables(*images, 0)

    def test_rng_routine_checks_seed_pointer_and_instructions(self):
        images = []
        for base in (0x02001000, 0x02002000):
            data = bytearray(36)
            data[4:6] = bytes.fromhex("4a68")
            struct.pack_into("<I", data, 24, base + 0x100)
            images.append((base, data))
        with patch("verify_encounter_call_graph.rng_addresses",
                   side_effect=lambda image, base: {"rng": base + 0x104}):
            compare_rng_routine(*images, images[0][0], images[1][0])
            images[1][1][0] = 1
            with self.assertRaises(ValueError):
                compare_rng_routine(*images, images[0][0], images[1][0])
            images[1][1][0] = 0
            struct.pack_into("<I", images[1][1], 24, 0)
            with self.assertRaises(ValueError):
                compare_rng_routine(*images, images[0][0], images[1][0])


if __name__ == "__main__":
    unittest.main()
