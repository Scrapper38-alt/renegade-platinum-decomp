import hashlib
import json
from pathlib import Path
import tempfile
import unittest

from compare_frame_regions import snapshots


class SnapshotTests(unittest.TestCase):
    def test_recorded_run_ignores_stale_frames(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            frame = directory / "frame-000030.ppm"
            frame.write_bytes(b"recorded")
            (directory / "frame-000060.ppm").write_bytes(b"stale")
            (directory / "run.json").write_text(json.dumps({
                "video_sha256": {"30": hashlib.sha256(b"recorded").hexdigest(), "90": None}
            }))
            self.assertEqual(snapshots(directory), {frame.name: frame})

    def test_corrupted_snapshot_is_rejected(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            (directory / "frame-000030.ppm").write_bytes(b"changed")
            (directory / "run.json").write_text(json.dumps({"video_sha256": {"30": "invalid"}}))
            with self.assertRaises(ValueError):
                snapshots(directory)

    def test_legacy_directory_without_metadata(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            frame = directory / "frame-000030.ppm"
            frame.write_bytes(b"legacy")
            self.assertEqual(snapshots(directory), {frame.name: frame})


if __name__ == "__main__":
    unittest.main()
