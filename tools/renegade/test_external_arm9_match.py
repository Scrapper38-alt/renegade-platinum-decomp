import unittest

from audit_named_overlay_functions import external_arm9_match


class ExternalArm9MatchTests(unittest.TestCase):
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
