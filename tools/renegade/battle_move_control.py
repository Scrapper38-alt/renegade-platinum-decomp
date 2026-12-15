"""Select a move on the DS touch screen when the battle move panel is visible."""

from wild_battle_control import screen_color


def move_panel_visible(video):
    # The blue Cancel bar and the upper move panel distinguish this screen
    # from the battle command panel. Coordinates refer to stacked DS screens.
    return (screen_color(video, 32, 292) == (227, 211, 105)
            and screen_color(video, 32, 362) == (40, 146, 203)
            and screen_color(video, 128, 372) == (16, 32, 89))


def move_touch(slot):
    if slot not in range(4):
        raise ValueError("Move slot must be between 0 and 3")
    x, y = ((64, 40), (192, 40), (64, 120), (192, 120))[slot]
    return (int(-32767 + 65534 * x / 256),
            int(-32767 + 65534 * (192 + y) / 384))


class BattleMoveControl:
    def __init__(self, slot):
        self.touch = move_touch(slot)
        self.frames = 0

    def update(self, video):
        """Return (suppress buttons, touch) while the panel is visible."""
        if not move_panel_visible(video):
            self.frames = 0
            return False, None
        self.frames += 1
        return True, self.touch if self.frames % 20 < 8 else None
