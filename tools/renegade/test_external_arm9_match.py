import unittest
import struct

from audit_named_overlay_functions import external_arm9_match


class ExternalArm9MatchTests(unittest.TestCase):
    def test_relocated_thumb_calls_require_matching_callee(self):
        def call(pc, dest):
            delta = dest - (pc + 4)
            return struct.pack("<HH", 0xf000 | ((delta >> 12) & 0x7ff),
                               0xf800 | ((delta >> 1) & 0x7ff))

        source = call(0x1000, 0x1010) + b"\x70\x47" + bytes(10) + b"\x70\x47\x00\xbf"
        target = call(0x2000, 0x2020) + b"\x70\x47" + bytes(26) + b"\x70\x47\x00\xbf"
        symbols = [(0x1000, 6, ".text", "caller", "file"),
                   (0x1010, 4, ".text", "callee", "file")]
        match, _ = external_arm9_match((0x1000, source), (0x2000, target), symbols, lambda _: "t")
        self.assertTrue(match(0x1000, 0x2000))
        damaged, _ = external_arm9_match(
            (0x1000, source), (0x2000, target[:-1] + b"X"), symbols, lambda _: "t")
        self.assertFalse(damaged(0x1000, 0x2000))

    def test_requires_complete_named_callee(self):
        match, evidence = external_arm9_match(
            (0x1000, b"abcdEFGH"), (0x2000, b"xxabcdEFGX"),
            [(0x1000, 4, ".text", "first", "file"),
             (0x1004, 4, ".text", "second", "file")])
        self.assertTrue(match(0x1000, 0x2002))
        self.assertFalse(match(0x1004, 0x2006))
        self.assertFalse(match(0x1000, 0x2008))
        self.assertFalse(match(0x1001, 0x2003))
        self.assertEqual(len(evidence), 1)

    def test_rejects_ambiguous_symbols(self):
        match, _ = external_arm9_match(
            (0x1000, b"abcd"), (0x2000, b"abcd"),
            [(0x1000, 4, ".text", "first", "file"),
             (0x1000, 4, ".text", "alias", "file")])
        self.assertFalse(match(0x1000, 0x2000))


if __name__ == "__main__":
    unittest.main()
