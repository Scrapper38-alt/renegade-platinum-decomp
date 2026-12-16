"""Folgt einem Feldpfad anhand der Spielerkoordinaten für lokale Emulator-Tests."""
import ctypes
import struct


class FieldPathControl:
    def __init__(self, path, ram, ram_size, field_pointer, start_frame):
        if len(path) < 2:
            raise ValueError("Der Feldpfad braucht mindestens zwei Positionen")
        self.path = [tuple(pos) for pos in path]
        if any(abs(a[0] - b[0]) + abs(a[1] - b[1]) != 1
               for a, b in zip(self.path, self.path[1:])):
            raise ValueError("Pfadpositionen müssen benachbart sein")
        self.ram, self.ram_size = ram, ram_size
        self.field_pointer, self.start_frame = field_pointer, start_frame
        self.index = self.stalled = self.settling = 0
        self.previous = None
        self.done = False

    def word(self, address):
        offset = address - 0x02000000
        if not self.ram or not 0 <= offset <= self.ram_size - 4:
            return None
        return struct.unpack("<I", ctypes.string_at(self.ram + offset, 4))[0]

    def position(self):
        pointer = self.word(self.field_pointer)
        avatar = self.word(pointer + 0x3c) if pointer else None
        obj = self.word(avatar + 0x30) if avatar else None
        if not obj:
            return None
        x, z = self.word(obj + 0x64), self.word(obj + 0x6c)
        return (x, z) if x is not None and z is not None else None

    def update(self, frame):
        if frame < self.start_frame:
            return None
        if self.done:
            return []
        if self.index == len(self.path) - 1:
            self.settling += 1
            if self.settling >= 120:
                self.done = True
            return []
        pos = self.position()
        if pos is None:
            return []
        if pos != self.previous:
            self.previous, self.stalled = pos, 0
        else:
            self.stalled += 1
        # Positionen können während einer Bewegung bereits auf dem Zielfeld liegen.
        if pos != self.path[self.index]:
            for i in range(self.index + 1, min(self.index + 5, len(self.path))):
                if pos == self.path[i]:
                    self.index = i
                    break
        if pos != self.path[self.index]:
            raise ValueError(f"Spieler außerhalb des Pfads bei {pos}, Schritt {self.index}, Frame {frame}")
        if self.index == len(self.path) - 1:
            return []
        if self.stalled > 5000:
            raise ValueError(f"Spieler bleibt bei {pos} stehen")
        dx, dz = (self.path[self.index + 1][j] - pos[j] for j in (0, 1))
        direction = {(1, 0): "RIGHT", (-1, 0): "LEFT", (0, 1): "DOWN", (0, -1): "UP"}
        if self.stalled > 45 and self.stalled % 60 < 6:
            return ["A"]
        return [direction[dx, dz], "B"]
