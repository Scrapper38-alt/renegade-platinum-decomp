import struct
import unittest

from audit_gts_build import compare_external_arm9, normalize_function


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

    def test_external_symbol_reference_requires_matching_body(self):
        base = 0x2000000
        build, target = bytearray(64), bytearray(64)
        struct.pack_into("<I", build, 16, base + 33)
        struct.pack_into("<I", target, 16, base + 37)
        build[32:36] = target[36:40] = bytes.fromhex("01207047")
        symbols = "02000010 00000004 T Root\n02000020 00000004 T Child"
        result = compare_external_arm9({(base + 16, base + 16)}, symbols, base, build, base, target)
        self.assertEqual(result["referenced_symbol_matches"], 1)
        target[36] ^= 1
        result = compare_external_arm9({(base + 16, base + 16)}, symbols, base, build, base, target)
        self.assertEqual(len(result["unresolved"]), 1)


if __name__ == "__main__":
    unittest.main()
