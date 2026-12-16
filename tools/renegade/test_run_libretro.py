import ctypes as C
import argparse
from pathlib import Path
import tempfile
import unittest

from run_libretro import (parse_memory_write, read_watches, restore_inputs,
                          set_initial_battle_seed, write_memory_word)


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


class DiagnosticMemoryTests(unittest.TestCase):
    def test_initial_battle_seed_only_changes_initialized_battle(self):
        class RamCore:
            memory = C.create_string_buffer(0x10000)

            def retro_get_memory_data(self, kind):
                return C.addressof(self.memory) if kind == 2 else None

            def retro_get_memory_size(self, kind):
                return len(self.memory) if kind == 2 else 0

        core = RamCore()
        base = 0x02000000
        words = {0: base + 0x100, 0x11c: base + 0x200, 0x200: base + 0x300,
                 0x304: base + 0x400, 0x40c: 16, 0x41c: base + 0x1000,
                 0x3448: 123, 0x344c: 456}
        for offset, value in words.items():
            write_memory_word(core, base + offset, value)
        result = set_initial_battle_seed(core, base, 789)
        self.assertEqual(result["previous_seed"], 456)
        self.assertEqual(read_watches(core, {"current": [base + 0x3448],
                                            "initial": [base + 0x344c]}),
                         {"current": 789, "initial": 789})
        write_memory_word(core, base + 0x40c, 0)
        self.assertIsNone(set_initial_battle_seed(core, base, 999))
        self.assertEqual(read_watches(core, {"initial": [base + 0x344c]})["initial"], 789)

    def test_read_watches_follows_pointers_and_rejects_invalid_addresses(self):
        class RamCore:
            memory = C.create_string_buffer(16)

            def retro_get_memory_data(self, kind):
                return C.addressof(self.memory) if kind == 2 else None

            def retro_get_memory_size(self, kind):
                return 16 if kind == 2 else 0

        core = RamCore()
        write_memory_word(core, 0x02000000, 0x02000008)
        write_memory_word(core, 0x0200000c, 123)
        self.assertEqual(read_watches(core, {
            "pointer": [0x02000000], "value": [0x02000000, 4],
            "invalid": [0x02000000, 8], "outside": [0x02000010],
        }), {"pointer": 0x02000008, "value": 123, "invalid": None, "outside": None})

    def test_parse_word(self):
        self.assertEqual(parse_memory_write("6500:0x021bf914:0x12345678"),
                         (6500, 0x021bf914, 0x12345678))

    def test_reject_invalid_specs(self):
        for spec in ("1:2", "-1:0x02000000:0", "1:0x02000001:0", "1:0x02000000:0x100000000"):
            with self.subTest(spec=spec), self.assertRaises(argparse.ArgumentTypeError):
                parse_memory_write(spec)

    def test_write_and_bounds(self):
        class RamCore(FakeCore):
            def retro_get_memory_data(self, kind):
                return C.addressof(self.memory) if kind == 2 else None

            def retro_get_memory_size(self, kind):
                return 4 if kind == 2 else 0

        core = RamCore()
        write_memory_word(core, 0x02000000, 0x12345678)
        self.assertEqual(core.memory.raw, bytes.fromhex("78563412"))
        with self.assertRaisesRegex(ValueError, "outside"):
            write_memory_word(core, 0x02000004, 0)


if __name__ == "__main__":
    unittest.main()
