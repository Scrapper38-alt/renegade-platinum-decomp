import unittest

from battle_move_control import BattleMoveControl, move_panel_visible, move_touch


def panel():
    width, height = 256, 384
    raw = bytearray(width * height * 4)
    for x, y, (r, g, b) in ((32, 292, (227, 211, 105)), (32, 362, (40, 146, 203)),
                            (128, 372, (16, 32, 89))):
        pos = (y * width + x) * 4
        raw[pos:pos + 4] = bytes((b, g, r, 0))
    return raw, width, height, width * 4, 1


class BattleMoveControlTests(unittest.TestCase):
    def test_only_move_panel_is_selected(self):
        self.assertFalse(move_panel_visible(None))
        self.assertTrue(move_panel_visible(panel()))
        video = panel()
        video[0][:] = bytes(len(video[0]))
        self.assertFalse(move_panel_visible(video))

    def test_touch_is_released_and_reset(self):
        control = BattleMoveControl(2)
        self.assertEqual(control.update(panel()), (True, move_touch(2)))
        for _ in range(10):
            active, touch = control.update(panel())
        self.assertTrue(active)
        self.assertIsNone(touch)
        self.assertEqual(control.update(None), (False, None))
        self.assertEqual(control.update(panel()), (True, move_touch(2)))

    def test_slots_are_distinct(self):
        self.assertEqual(len({move_touch(i) for i in range(4)}), 4)
        with self.assertRaises(ValueError):
            move_touch(4)

class FightCommandTests(unittest.TestCase):
    def test_optional_fight_touch(self):
        from unittest.mock import patch
        control = BattleMoveControl(2, select_fight=True)
        with patch("battle_move_control.menu_selection", return_value="BAG"):
            active, touch = control.update(None)
            self.assertTrue(active)
            self.assertEqual(touch, (int(-32767 + 65534 * 64 / 256),
                                     int(-32767 + 65534 * (192 + 60) / 384)))
        self.assertEqual(control.update(None), (False, None))
        self.assertEqual(control.update(panel()), (True, move_touch(2)))


if __name__ == "__main__":
    unittest.main()
