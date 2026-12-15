import ctypes as C
from pathlib import Path
import tempfile
import unittest

from run_libretro import restore_inputs


class FakeCore:
    def __init__(self):
        self.memory = C.create_string_buffer(4)

    def retro_unserialize(self, data, size):
        C.memmove(self.memory, b"STAT", 4)
        return C.string_at(data, size) == b"valid"

    def retro_get_memory_data(self, kind):
        return C.addressof(self.memory) if kind == 0 else None

    def retro_get_memory_size(self, kind):
        return 4 if kind == 0 else 0


class RestoreInputsTests(unittest.TestCase):
    def test_explicit_save_overrides_state_cartridge(self):
        with tempfile.TemporaryDirectory() as directory:
            state = Path(directory) / "state"
            save = Path(directory) / "save"
            state.write_bytes(b"valid")
            save.write_bytes(b"SAVE")
            core = FakeCore()
            restore_inputs(core, state, save)
            self.assertEqual(core.memory.raw, b"SAVE")

    def test_invalid_state_stops_before_save(self):
        with tempfile.TemporaryDirectory() as directory:
            state = Path(directory) / "state"
            state.write_bytes(b"invalid")
            with self.assertRaisesRegex(SystemExit, "could not load"):
                restore_inputs(FakeCore(), state, None)

    def test_wrong_save_size_is_rejected(self):
        with tempfile.TemporaryDirectory() as directory:
            save = Path(directory) / "save"
            save.write_bytes(b"short")
            with self.assertRaisesRegex(SystemExit, "does not match"):
                restore_inputs(FakeCore(), None, save)


if __name__ == "__main__":
    unittest.main()
