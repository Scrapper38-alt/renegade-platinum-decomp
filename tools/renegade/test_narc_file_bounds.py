import struct
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from audit_all_narcs import inspect_archive
from audit_narc_packing import compare, layout
from narc_diff import parse_narc


def archive(payload=b"abcd", member_end=4):
    fat = struct.pack("<4sIHHII", b"BTAF", 20, 1, 0, 0, member_end)
    names = struct.pack("<4sIII", b"BTNF", 16, 0, 0)
    image = struct.pack("<4sI", b"GMIF", 10) + payload
    size = 16 + len(fat) + len(names) + len(image)
    header = struct.pack("<4sHHIHH", b"NARC", 0xfffe, 0x100, size, 16, 3)
    return header + fat + names + image


class NarcFileBoundsTest(unittest.TestCase):
    def test_game_reads_member_past_declared_image_size(self):
        blob = archive()
        self.assertEqual(len(parse_narc(blob)[1]), 1)
        members, invalid, issues = parse_narc(blob, use_file_bounds=True)
        self.assertEqual(members[0]["size"], 4)
        self.assertEqual(invalid, [])
        self.assertEqual(issues[0]["section"], "GMIF")
        self.assertIsNotNone(layout(blob, use_file_bounds=True)[1][0])

    def test_member_past_physical_file_remains_invalid(self):
        self.assertEqual(len(parse_narc(archive(member_end=5), use_file_bounds=True)[1]), 1)

    def test_inventory_reports_recovered_member(self):
        with TemporaryDirectory() as directory:
            path = Path(directory) / "sample.narc"
            path.write_bytes(archive())
            hashes, invalid, issues, beyond = inspect_archive(path)
        self.assertEqual(list(hashes), [0])
        self.assertEqual(invalid, [])
        self.assertEqual(issues[0]["section"], "GMIF")
        self.assertEqual(beyond, [0])

    def test_comparison_includes_trailing_member_bytes(self):
        result = compare(archive(), archive(b"abcX"))
        self.assertEqual(result["different_valid_members"], [0])


if __name__ == "__main__":
    unittest.main()
