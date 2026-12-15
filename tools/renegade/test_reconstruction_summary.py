import json
from pathlib import Path
import tempfile
import unittest

from summarize_reconstruction import summarize


class ReconstructionSummaryTests(unittest.TestCase):
    def test_scoped_counts_and_invalid_coverage(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            rom = root / "rom"
            rom.write_bytes(b"test")
            paths = [root / str(i) for i in range(5)]
            reports = [
                {"summary": {"matched_members": 10, "target_valid_members_in_common_archives": 10,
                             "invalid_target_entries_in_common_archives": 2, "missing_archives": []}},
                {"summary": {"matched_members": 3, "comparable_members": 4}},
                {"summary": {"matched_members": 2, "comparable_members": 2}},
                {"passed": 1, "total": 2},
                {"summary": {"changed_named_paths": 1, "changed_fat_entries": 2,
                             "arm9_equal": False, "arm7_equal": True, "overlays_equal": False}},
            ]
            for path, report in zip(paths, reports):
                path.write_text(json.dumps(report))
            result = summarize(rom, *paths)
            self.assertEqual(result["coverage"]["changed_narc_members"]["percent"], 75)
            self.assertIsNone(result["overall_implementation_percent"])
            reports[3]["passed"] = 3
            paths[3].write_text(json.dumps(reports[3]))
            with self.assertRaises(ValueError):
                summarize(rom, *paths)


if __name__ == "__main__":
    unittest.main()
