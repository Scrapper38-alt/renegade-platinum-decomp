import unittest

from audit_changed_overlays import audit, differences


class ChangedOverlayTests(unittest.TestCase):
    def test_difference_offsets(self):
        self.assertEqual(differences(b"abcd", b"aXcY"), [1, 3])

    def test_rejects_unexpected_overlay_changes(self):
        clean = {0: (0, 4, 0, b"abcd")}
        target = {0: (0, 4, 0, b"abcX")}
        with self.assertRaises(ValueError):
            audit(clean, target)
        with self.assertRaises(ValueError):
            audit(clean, {})


if __name__ == "__main__":
    unittest.main()
