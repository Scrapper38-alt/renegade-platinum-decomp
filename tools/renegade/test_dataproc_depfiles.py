from pathlib import Path
import os
import shlex
import shutil
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[2]
BUILD = ROOT / "build-verify-final"
PROCESSOR = BUILD / "tools/dataproc/npctradeproc"


def ninja_path(path):
    return str(path).replace("$", "$$").replace(" ", "$ ").replace(":", "$:")


@unittest.skipUnless(PROCESSOR.exists() and shutil.which("ninja"), "requires built data processor and Ninja")
class DepfileTests(unittest.TestCase):
    def test_paths_with_spaces_are_incremental(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            out = root / "output with spaces #$"
            out.mkdir()
            dep = root / "trade.d"
            inputs = root / "inputs with spaces"
            shutil.copytree(ROOT / "res/npc_trades", inputs)
            header = root / "npc_trades.h"
            shutil.copy2(ROOT / "include/constants/npc_trades.h", header)
            target = out / "npc_trades.narc"
            names = out / "npc_trade_names.json"
            command = shlex.join([str(PROCESSOR), "-M", str(dep), "-o", str(out),
                                  str(header), str(inputs)])
            manifest = root / "build.ninja"
            manifest.write_text(
                f"builddir = {ninja_path(root / 'state')}\n"
                f"rule trade\n  command = {command.replace('$', '$$')}\n  depfile = {ninja_path(dep)}\n"
                f"build {ninja_path(target)} {ninja_path(names)}: trade\n")
            args = ["ninja", "-f", str(manifest), str(target)]
            subprocess.run(args, cwd=BUILD, check=True, capture_output=True, text=True)
            second = subprocess.run(args, cwd=BUILD, check=True, capture_output=True, text=True)
            self.assertIn("no work to do", second.stdout)
            # Ensure that escaped input paths remain tracked after the initial build.
            os.utime(target, (1, 1))
            os.utime(names, (1, 1))
            changed = subprocess.run(args, cwd=BUILD, check=True, capture_output=True, text=True)
            self.assertNotIn("no work to do", changed.stdout)
            (inputs / "kazza_abra.json").touch()
            changed = subprocess.run(args, cwd=BUILD, check=True, capture_output=True, text=True)
            self.assertNotIn("no work to do", changed.stdout)


if __name__ == "__main__":
    unittest.main()
