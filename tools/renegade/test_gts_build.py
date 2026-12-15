import struct
import unittest

from audit_gts_build import normalize_function


class GtsBuildTest(unittest.TestCase):
    def test_overlay_and_bss_relocations(self):
        first = struct.pack("<3I", 0x2230010, 0x2230104, 0x12345678)
        second = struct.pack("<3I", 0x2240010, 0x2240104, 0x12345678)
        self.assertEqual(normalize_function(first, 0, 12, 0x2230000, 0x120, {}),
                         normalize_function(second, 0, 12, 0x2240000, 0x120, {}))

    def test_external_relocations_are_explicit(self):
        first = struct.pack("<I", 0x21bf35c)
        second = struct.pack("<I", 0x21bf67c)
        self.assertNotEqual(normalize_function(first, 0, 4, 0, 0, {}),
                            normalize_function(second, 0, 4, 0, 0, {}))
        self.assertEqual(normalize_function(first, 0, 4, 0, 0, {0x21bf35c: 7}),
                         normalize_function(second, 0, 4, 0, 0, {0x21bf67c: 7}))


if __name__ == "__main__":
    unittest.main()
