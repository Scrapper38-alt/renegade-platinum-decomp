import unittest

from verify_hidden_power_field import execute, expected


class HiddenPowerFieldTest(unittest.TestCase):
    def test_extremes_and_optional_outputs(self):
        self.assertEqual(expected((0,) * 6, True, True), (30, 1))
        self.assertEqual(expected((3,) * 6, True, True), (70, 17))
        self.assertEqual(expected((3,) * 6, False, False), (None, None))
        self.assertEqual(expected((1, 0, 0, 0, 0, 0), False, True), (None, 1))

    def test_rejects_unknown_instructions(self):
        with self.assertRaisesRegex(ValueError, "Unexpected instruction"):
            execute(bytes.fromhex("ffff"), 0x02000000, 0, 0, (0,) * 6)


if __name__ == "__main__":
    unittest.main()
