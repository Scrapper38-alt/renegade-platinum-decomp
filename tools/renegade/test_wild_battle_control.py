import unittest

from wild_battle_control import WildBattleControl, menu_selection, screen_color


def video_with_pixels(pixels):
    width, height = 256, 384
    raw = bytearray(width * height * 4)
    for (x, y), (r, g, b) in pixels.items():
        pos = (y * width + x) * 4
        raw[pos:pos + 4] = bytes((b, g, r, 0))
    return bytes(raw), width, height, width * 4, 1


def video_with_color(rgb):
    return video_with_pixels({(0, 192): rgb})


class WildBattleControlTests(unittest.TestCase):
    def test_only_battle_color_pauses_field_inputs(self):
        control = WildBattleControl()
        field = video_with_color((178, 162, 105))
        battle = video_with_color((130, 219, 130))
        self.assertIsNone(control.update(field))
        self.assertEqual(control.update(battle), [])
        self.assertEqual(control.encounters, 1)
        self.assertEqual(screen_color(battle, 0, 192), (130, 219, 130))
        self.assertIsNone(screen_color(None, 0, 192))

    def test_menu_selection_and_keys(self):
        for name, point, key in (("FIGHT", None, "DOWN"), ("BAG", (0, 336), "RIGHT"),
                                 ("RUN", (88, 344), "A"), ("POKEMON", (175, 335), "LEFT")):
            pixels = {(128, 250): (235, 56, 56), (0, 192): (130, 219, 130)}
            if point:
                pixels[point] = (251, 0, 0)
            video = video_with_pixels(pixels)
            self.assertEqual(menu_selection(video), name)
            control = WildBattleControl()
            control.update(video)
            for _ in range(29):
                result = control.update(video)
            self.assertEqual(result, [key])

    def test_field_resume_and_stall(self):
        control = WildBattleControl()
        battle = video_with_color((130, 219, 130))
        field = video_with_color((178, 162, 105))
        control.update(battle)
        for _ in range(29):
            self.assertIsNotNone(control.update(field))
        self.assertIsNone(control.update(field))
        self.assertEqual(control.update(battle), [])
        self.assertEqual(control.encounters, 2)
        with self.assertRaises(RuntimeError):
            for _ in range(2401):
                control.update(battle)


if __name__ == "__main__":
    unittest.main()
