import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

PACKER = Path(__file__).resolve().parents[1] / "scripts/make_pl_pokegra.py"


class PokegraPackerTests(unittest.TestCase):
    def run_packer(self, root, compiler):
        return subprocess.run(
            [sys.executable, PACKER, "--nitrogfx", compiler, "--narc", "/bin/true",
             "--source-dir", root / "source", "--private-dir", root / "private",
             "--output-dir", root],
            env={**os.environ, "SPECIES": "none"}, capture_output=True,
        )

    def test_missing_sprite_clears_previous_output(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "source/none").mkdir(parents=True)
            (root / "private").mkdir()
            for name in ("normal_pal.NCLR", "shiny_pal.NCLR"):
                (root / "source/none" / name).write_bytes(b"palette")
            for slot in range(4):
                (root / f"private/0000-{slot:02}.NCGR").write_bytes(b"stale")
            self.assertEqual(self.run_packer(root, "/bin/true").returncode, 0)
            for slot in range(4):
                self.assertEqual((root / f"private/0000-{slot:02}.NCGR").read_bytes(), b"")

    def test_compiler_failure_stops_packing(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "source/none").mkdir(parents=True)
            (root / "source/none/female_back.png").write_bytes(b"invalid")
            self.assertNotEqual(self.run_packer(root, "/bin/false").returncode, 0)


if __name__ == "__main__":
    unittest.main()
