from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from compare_runtime_frames import pixel_difference, read_ppm


class PixelDifferenceTests(unittest.TestCase):
    def test_bounds_and_channel_deltas(self):
        with TemporaryDirectory() as directory:
            first, second = (Path(directory) / n for n in ("a.ppm", "b.ppm"))
            header = b"P6\n2 2\n255\n"
            first.write_bytes(header + bytes(12))
            second.write_bytes(header + bytes([0, 0, 4, 0, 0, 0, 0, 0, 0, 7, 0, 0]))
            self.assertEqual(pixel_difference(first, second), {
                "different_pixels": 2, "total_pixels": 4,
                "pixels_with_channel_delta_over_4": 1, "maximum_channel_delta": 7,
                "bounds": [0, 0, 1, 1]})
            self.assertIsNone(pixel_difference(first, first)["bounds"])

    def test_truncated_frame_rejected(self):
        with TemporaryDirectory() as directory:
            path = Path(directory) / "bad.ppm"
            path.write_bytes(b"P6\n2 2\n255\n123")
            with self.assertRaises(ValueError):
                read_ppm(path)


if __name__ == "__main__":
    unittest.main()
