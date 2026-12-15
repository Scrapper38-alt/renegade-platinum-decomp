import unittest

from verify_shiny_thumb import run_predicate


class ShinyThumbTest(unittest.TestCase):
    def test_compare_and_branch_boundary(self):
        predicate = bytes.fromhex("8028 01d2 0120 00e0 0020 7047")
        for value, expected in ((0, 1), (127, 1), (128, 0), (65535, 0)):
            self.assertEqual(run_predicate(predicate, 0, value, 0), expected)

    def test_literal_and_xor(self):
        predicate = bytes.fromhex("034a 5040 8028 01d2 0120 00e0 0020 7047 01000000")
        self.assertEqual(run_predicate(predicate, 0, 127, 0), 1)
        self.assertEqual(run_predicate(predicate, 0, 128, 0), 0)

    def test_unknown_instruction_rejected(self):
        with self.assertRaises(ValueError):
            run_predicate(bytes.fromhex("ffff"), 0, 0, 0)


if __name__ == "__main__":
    unittest.main()
