import struct
import tempfile
import unittest
from pathlib import Path

from pack_archive import shorten_image_size


class ArchiveHeaderTests(unittest.TestCase):
    def test_only_image_size_changes(self):
        data = bytearray(b"NARC" + bytes(8) + struct.pack("<HH", 16, 2))
        data += b"BTAF" + struct.pack("<I", 12) + bytes(4)
        data += b"GMIF" + struct.pack("<I", 16) + b"abcdefgh"
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "test.narc"
            path.write_bytes(data)
            shorten_image_size(path, 4)
            expected = data[:]
            struct.pack_into("<I", expected, 32, 12)
            self.assertEqual(path.read_bytes(), expected)

    def test_rejects_excessive_reduction(self):
        data = b"NARC" + bytes(8) + struct.pack("<HH", 16, 1)
        data += b"GMIF" + struct.pack("<I", 12) + bytes(4)
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "test.narc"
            path.write_bytes(data)
            with self.assertRaises(ValueError):
                shorten_image_size(path, 5)
            self.assertEqual(path.read_bytes(), data)


if __name__ == "__main__":
    unittest.main()
