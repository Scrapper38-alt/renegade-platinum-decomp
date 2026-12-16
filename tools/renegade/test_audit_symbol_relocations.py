import struct
import unittest

from audit_symbol_relocations import (
    bss_reference_match, other_overlay_candidates, relocated_sdk_symbol,
)


class BssReferenceTests(unittest.TestCase):
    def test_requires_bracketing_anchors_and_matching_delta(self):
        symbols = [(0x2000, 0x100, ".bss", "buffer", "object")]
        matches = bss_reference_match([(0x2010, 0x2110), (0x2090, 0x2190)], symbols)
        self.assertTrue(matches(0x2010, 0x2110))
        self.assertTrue(matches(0x2050, 0x2150))
        self.assertFalse(matches(0x2050, 0x2154))
        self.assertFalse(matches(0x2000, 0x2100))
        self.assertFalse(matches(0x3000, 0x3100))

    def test_rejects_different_deltas_and_large_gaps(self):
        symbols = [(0x2000, 0x10000, ".bss", "buffer", "object")]
        different = bss_reference_match([(0x2010, 0x2110), (0x2090, 0x2290)], symbols)
        distant = bss_reference_match([(0x2010, 0x2110), (0xa020, 0xa120)], symbols)
        self.assertFalse(different(0x2050, 0x2150))
        self.assertFalse(distant(0x2050, 0x2150))

    def test_conflicting_anchors_do_not_support_interpolation(self):
        symbols = [(0x2000, 0x100, ".bss", "buffer", "object")]
        matches = bss_reference_match(
            [(0x2010, 0x2110), (0x2050, 0x2150), (0x2050, 0x2250), (0x2090, 0x2190)],
            symbols)
        self.assertFalse(matches(0x2050, 0x2150))
        self.assertFalse(matches(0x2060, 0x2160))

    def test_sdk_literal_requires_bss_evidence(self):
        root = (0x1000, 8, ".text", "routine", "libos.a object")
        source = struct.pack("<II", 0xe12fff1e, 0x2000)
        target = struct.pack("<II", 0xe12fff1e, 0x2100)
        args = (root, 0x1000, [root], 0x1000, source, 0x1000, target,
                lambda address: "a" if address == 0x1000 else "d")
        self.assertFalse(relocated_sdk_symbol(*args))
        self.assertTrue(relocated_sdk_symbol(*args, lambda x, y: (x, y) == (0x2000, 0x2100)))

    def test_cross_overlay_candidates_require_full_symbol_match(self):
        symbol = (0x1000, 8, ".text", "routine", "object")
        names, groups = ["current", "other"], {"other": [symbol]}
        build = {1: (0x1000, 8, 0, b"abcdefgh")}
        target = {1: (0x1100, 8, 0, b"abcdefgh")}
        row = {"overlay": 0, "source": "0x1003", "target": "0x1103"}
        self.assertEqual(other_overlay_candidates(row, names, groups, build, target),
                         [{"overlay": 1, "symbol": "routine"}])
        target[1] = (0x1100, 8, 0, b"abcdefgX")
        self.assertEqual(other_overlay_candidates(row, names, groups, build, target), [])

    def test_small_pointer_table_follows_complete_target_symbol(self):
        table = (0x1000, 4, ".data", "callback", "libos.a object")
        code = (0x1004, 8, ".text", "routine", "libos.a object")
        source = struct.pack("<I", 0x1004) + b"abcdefgh"
        target = struct.pack("<I", 0x1104) + b"abcdefgh"
        args = (table, 0x1100, [table, code], 0x1000, source, 0x1100)
        self.assertTrue(relocated_sdk_symbol(*args, target, lambda address: "a"))
        self.assertFalse(relocated_sdk_symbol(
            *args, target[:-1] + b"X", lambda address: "a"))


if __name__ == "__main__":
    unittest.main()
