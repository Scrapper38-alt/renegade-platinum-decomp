import unittest

from verify_hidden_power_battle import execute


class HiddenPowerBattleTest(unittest.TestCase):
    def test_invalid_inputs(self):
        for ivs, attacker in (((0,) * 6, 4), ((0,) * 5, 0), ((32,) * 6, 0)):
            with self.assertRaisesRegex(ValueError, "Invalid battle inputs"):
                execute(b"", 0, 0, 0, ivs, attacker)

    def test_unknown_instruction(self):
        with self.assertRaisesRegex(ValueError, "Unexpected instruction"):
            execute(bytes.fromhex("ffff"), 0, 0, 0, (0,) * 6, 0)


if __name__ == "__main__":
    unittest.main()
