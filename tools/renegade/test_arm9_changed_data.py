import unittest

from verify_arm9_changed_data import covers, unique_offset


class Arm9ChangedDataTest(unittest.TestCase):
    def test_unique_payload(self):
        self.assertEqual(unique_offset(b"abcXYZdef", b"XYZ"), 3)
        for payload in (b"", b"missing", b"abc"):
            with self.assertRaises(ValueError):
                unique_offset(b"abcabc", payload)

    def test_group_must_fit_entire_symbol(self):
        self.assertTrue(covers([4, 6, 8], [(4, 9)]))
        self.assertFalse(covers([4, 8], [(4, 8), (8, 10)]))
        self.assertFalse(covers([3, 4], [(4, 9)]))


if __name__ == "__main__":
    unittest.main()
