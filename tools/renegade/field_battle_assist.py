"""Advance battle text while a field path is paused for a trainer battle."""

from wild_battle_control import screen_color


class FieldBattleAssist:
    def __init__(self):
        self.active = False
        self.frames = 0
        self.field_frames = 0

    def update_child(self, child_active):
        """Pause field input while the field process owns a child application."""
        if not child_active:
            self.active = False
            self.frames = self.field_frames = 0
            return None
        self.active = True
        self.frames += 1
        if self.frames > 30000:
            raise RuntimeError("Field child application did not finish")
        return ["A"] if self.frames % 20 < 5 else []

    def update(self, video):
        """Return button overrides during battle, or None for field control."""
        color = screen_color(video, 0, 192)
        if not self.active:
            if color not in ((130, 219, 130), (81, 81, 121), (195, 195, 195)):
                return None
            self.active = True
            self.frames = self.field_frames = 0
        if color in ((178, 162, 105), (73, 138, 186)):
            self.field_frames += 1
            if self.field_frames >= 30:
                self.active = False
                return None
        else:
            self.field_frames = 0
        self.frames += 1
        if self.frames > 30000:
            raise RuntimeError("Trainer battle did not return to the field")
        return ["A"] if self.frames % 20 < 5 else []
