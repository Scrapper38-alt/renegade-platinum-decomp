from pathlib import Path
import shlex
import shutil
import subprocess
import sys
import tempfile
import unittest


SCRIPT = Path(__file__).resolve().parents[1] / "scripts" / "subninja.py"


@unittest.skipUnless(shutil.which("ninja"), "Ninja is required for the integration test")
class SubninjaTests(unittest.TestCase):
    def test_nested_build_uses_separate_state(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            child = root / "maps with spaces"
            child.mkdir()
            (child / "build.ninja").write_text(
                "rule touch\n  command = touch child-output\nbuild child-output: touch\n")
            command = shlex.join([sys.executable, str(SCRIPT), "--manifest",
                                  "maps with spaces/build.ninja", "--depfile", "maps.d",
                                  "--domain", "maps", "--stamp", "maps.stamp"])
            (root / "build.ninja").write_text(
                f"rule nested\n  command = {command}\nbuild maps.stamp: nested\n")
            subprocess.run(["ninja", "maps.stamp"], cwd=root, check=True,
                           stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=30)
            self.assertTrue((root / "child-output").exists())
            self.assertTrue((child / "build.ninja.state" / ".ninja_log").exists())
            self.assertTrue((root / ".ninja_log").exists())


if __name__ == "__main__":
    unittest.main()
