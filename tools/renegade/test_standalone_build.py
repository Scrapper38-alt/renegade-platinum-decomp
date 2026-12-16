import unittest
from pathlib import Path
from tempfile import TemporaryDirectory

from check_standalone_build import (
    DS_LOGO_PREFIX, check_options, forbidden_input, graph_inputs, rejected_input,
)


class StandaloneBuildTests(unittest.TestCase):
    def test_renegade_options(self):
        options = [{"name": "revision", "value": "0"},
                   {"name": "renegade_header", "value": True},
                   {"name": "renegade_archive_headers", "value": True}]
        self.assertEqual(check_options(options), [])
        self.assertEqual(len(check_options(options[:1])), 2)
        options[0]["value"] = "1"
        self.assertEqual(len(check_options(options)), 1)

    def test_reference_inputs(self):
        for path in ("../base.NDS", "patch.bps", "baserom.bin",
                     "/tmp/reference-material/header.bin"):
            self.assertTrue(forbidden_input(path))
        for path in ("../src/pokemon.c", "platinum.us/header.sbin", "assets/data.narc"):
            self.assertFalse(forbidden_input(path))

    def test_ninja_paths(self):
        self.assertEqual(graph_inputs("'/tmp/with space.c'\n../src/a.c\n"),
                         ["/tmp/with space.c", "../src/a.c"])
        with self.assertRaises(ValueError):
            graph_inputs("")
        with self.assertRaises(ValueError):
            graph_inputs("unquoted path.c")

    def test_renamed_reference_and_symlink(self):
        with TemporaryDirectory() as directory:
            root = Path(directory)
            rom = root / "data.bin"
            rom.write_bytes(bytes(0x2c) + b"\x01" + bytes(0xc0 - 0x2d)
                            + DS_LOGO_PREFIX + bytes(0x4000))
            link = root / "alias.c"
            link.symlink_to(rom)
            patch = root / "data.dat"
            patch.write_bytes(b"BPS1" + bytes(20))
            header = root / "header.sbin"
            header.write_bytes(bytes(0xc0) + DS_LOGO_PREFIX + bytes(0x130))
            self.assertTrue(rejected_input(rom.name, root))
            self.assertTrue(rejected_input(link.name, root))
            self.assertTrue(rejected_input(patch.name, root))
            self.assertFalse(rejected_input(header.name, root))


if __name__ == "__main__":
    unittest.main()
