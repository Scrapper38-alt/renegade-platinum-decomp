import copy
import unittest

from compare_new_game_saves import (
    DAILY_RANDOM_LEVEL, LOTTERY_TRAINER_ID_LOW, TWINLEAF_PLAYER_HOUSE_2F, compare_new_game_contents,
)
from compare_save_contents import VARIABLE_COUNT


def fresh_contents():
    variables = [0] * VARIABLE_COUNT
    variables[DAILY_RANDOM_LEVEL - 0x4000] = 2
    return {"party": [], "variables": variables, "player": bytes(38).hex(),
            "location": [TWINLEAF_PLAYER_HOUSE_2F, -1, 4, 6, 0], "flags": "00"}


class NewGameSaveTest(unittest.TestCase):
    def test_only_named_random_fields_are_accepted(self):
        a = fresh_contents()
        b = copy.deepcopy(a)
        b["variables"][LOTTERY_TRAINER_ID_LOW - 0x4000] = 123
        b["variables"][DAILY_RANDOM_LEVEL - 0x4000] = 99
        player = bytearray.fromhex(b["player"])
        player[0x14] = 42
        b["player"] = player.hex()
        report = compare_new_game_contents(a, b)
        self.assertEqual(report["matching_after_random_fields"], 5)
        self.assertEqual(len(report["expected_random_differences"]), 3)
        b["variables"][3] = 1
        player[0] = 1
        b["player"] = player.hex()
        report = compare_new_game_contents(a, b)
        self.assertEqual(len(report["unexpected_differences"]), 2)

    def test_wrong_checkpoint_and_invalid_daily_level_are_rejected(self):
        a = fresh_contents()
        b = copy.deepcopy(a)
        b["location"][0] += 1
        with self.assertRaises(ValueError):
            compare_new_game_contents(a, b)
        b = copy.deepcopy(a)
        b["variables"][DAILY_RANDOM_LEVEL - 0x4000] = 100
        with self.assertRaises(ValueError):
            compare_new_game_contents(a, b)


if __name__ == "__main__":
    unittest.main()
