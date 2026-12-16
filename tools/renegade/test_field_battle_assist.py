import unittest
from unittest.mock import patch

from field_battle_assist import FieldBattleAssist


class FieldBattleAssistTests(unittest.TestCase):
    def test_child_process_pauses_field_until_it_finishes(self):
        assist = FieldBattleAssist()
        self.assertIsNone(assist.update_child(False))
        self.assertIsNotNone(assist.update_child(True))
        self.assertTrue(assist.active)
        self.assertIsNone(assist.update_child(False))
        self.assertEqual(assist.frames, 0)
        self.assertFalse(assist.active)

    def test_stalled_child_fails(self):
        assist = FieldBattleAssist()
        assist.frames = 30000
        with self.assertRaises(RuntimeError):
            assist.update_child(True)

    @patch("field_battle_assist.screen_color")
    def test_pauses_until_field_returns(self, color):
        assist = FieldBattleAssist()
        color.return_value = (178, 162, 105)
        self.assertIsNone(assist.update(None))
        color.return_value = (130, 219, 130)
        self.assertIsNotNone(assist.update(None))
        color.return_value = None
        self.assertIsNotNone(assist.update(None))
        color.return_value = (178, 162, 105)
        for _ in range(29):
            self.assertIsNotNone(assist.update(None))
        self.assertIsNone(assist.update(None))
        self.assertFalse(assist.active)

    @patch("field_battle_assist.screen_color")
    def test_poketch_field_returns(self, color):
        assist = FieldBattleAssist()
        color.return_value = (130, 219, 130)
        assist.update(None)
        color.return_value = (73, 138, 186)
        for _ in range(29):
            self.assertIsNotNone(assist.update(None))
        self.assertIsNone(assist.update(None))

    @patch("field_battle_assist.screen_color", return_value=(81, 81, 121))
    def test_wild_battle_detected(self, _color):
        assist = FieldBattleAssist()
        self.assertIsNotNone(assist.update(None))
        self.assertTrue(assist.active)

    @patch("field_battle_assist.screen_color", return_value=(195, 195, 195))
    def test_gym_battle_detected(self, _color):
        assist = FieldBattleAssist()
        self.assertIsNotNone(assist.update(None))
        self.assertTrue(assist.active)

    @patch("field_battle_assist.screen_color", return_value=(130, 219, 130))
    def test_stalled_battle_fails(self, _color):
        assist = FieldBattleAssist()
        assist.active = True
        assist.frames = 30000
        with self.assertRaises(RuntimeError):
            assist.update(None)


if __name__ == "__main__":
    unittest.main()
