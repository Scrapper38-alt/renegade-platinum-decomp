import unittest

from nitrofs_fingerprints import differences, fingerprints


class FingerprintTests(unittest.TestCase):
    def test_excludes_only_overlay_files(self):
        inventory = {
            "overlays": {"arm9": [{"file_id": 1}], "arm7": []},
            "files": [
                {"id": 0, "path": "a", "size": 1, "sha256": "aa"},
                {"id": 1, "path": "overlay", "size": 1, "sha256": "bb"},
            ],
        }
        result = fingerprints(inventory)
        self.assertEqual(result["overlay_file_ids"], [1])
        self.assertEqual([row["id"] for row in result["files"]], [0])

    def test_reports_changed_missing_and_extra(self):
        actual = {"files": [{"id": 0, "sha256": "new"}, {"id": 2, "sha256": "c"}]}
        expected = {"files": [{"id": 0, "sha256": "old"}, {"id": 1, "sha256": "b"}]}
        self.assertEqual(differences(actual, expected), [0, 1, 2])


if __name__ == "__main__":
    unittest.main()
