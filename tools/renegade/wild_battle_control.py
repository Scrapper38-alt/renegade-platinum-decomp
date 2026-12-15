"""Button assistance for wild encounters during a field-only emulator test."""


def screen_color(video, x, y):
    if video is None:
        return None
    raw, width, height, pitch, fmt = video
    if not (0 <= x < width and 0 <= y < height):
        return None
    size = 4 if fmt == 1 else 2
    pos = y * pitch + x * size
    value = int.from_bytes(raw[pos:pos + size], "little")
    if fmt == 1:
        return ((value >> 16) & 255, (value >> 8) & 255, value & 255)
    bits = 6 if fmt == 2 else 5
    return (((value >> (bits + 5)) & 31) * 255 // 31,
            ((value >> 5) & ((1 << bits) - 1)) * 255 // ((1 << bits) - 1),
            (value & 31) * 255 // 31)


def menu_selection(video):
    """Recognize the battle command panel and its red selection corners."""
    if screen_color(video, 128, 250) != (235, 56, 56):
        return None
    for name, x, y in (("BAG", 0, 336), ("RUN", 88, 344),
                       ("POKEMON", 175, 335)):
        if screen_color(video, x, y) == (251, 0, 0):
            return name
    return "FIGHT"


class WildBattleControl:
    """Pause field inputs while navigating the wild battle Run command."""

    def __init__(self):
        self.active_frames = 0
        self.field_frames = 0
        self.encounters = 0

    def update(self, video):
        color = screen_color(video, 0, 192)
        if not self.active_frames:
            if color != (130, 219, 130):
                return None
            self.encounters += 1
            self.active_frames = 1
            return []
        if color == (178, 162, 105):
            self.field_frames += 1
            if self.field_frames >= 30:
                self.active_frames = 0
                self.field_frames = 0
                return None
        else:
            self.field_frames = 0
        self.active_frames += 1
        if self.active_frames > 2400:
            raise RuntimeError("Wild battle did not end within 2400 frames")
        # Leave time for the command panel and key release to complete.
        phase = self.active_frames % 30
        if phase >= 5:
            return []
        selection = menu_selection(video)
        key = {"BAG": "RIGHT", "RUN": "A", "POKEMON": "LEFT",
               "FIGHT": "DOWN"}.get(selection, "B")
        return [key]
