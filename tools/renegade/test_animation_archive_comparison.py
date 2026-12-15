import struct
import unittest

from verify_battle_species_data import compare_animation_archives


def archive(payload, declared_size=None, end=None):
    fat = struct.pack("<4sIHHII", b"BTAF", 20, 1, 0, 0,
                      len(payload) if end is None else end)
    names = struct.pack("<4sIHH", b"BTNF", 12, 4, 0)
    image = struct.pack("<4sI", b"GMIF", 8 + (len(payload) if declared_size is None else declared_size))
    size = 16 + len(fat) + len(names) + len(image) + len(payload)
    return struct.pack("<4sHHIHH", b"NARC", 0xfffe, 0x100, size, 16, 3) + fat + names + image + payload


class AnimationArchiveTests(unittest.TestCase):
    def test_short_declared_image_keeps_fat_addressed_payload(self):
        result = compare_animation_archives(archive(b"abcdef", 3), archive(b"abcdef"))
        self.assertTrue(result["exact"])
        self.assertFalse(result["container_equal"])

    def test_changed_payload_is_reported(self):
        result = compare_animation_archives(archive(b"abcdef", 3), archive(b"abcxef"))
        self.assertFalse(result["exact"])
        self.assertEqual(result["different_indices"], [0])

    def test_out_of_file_range_is_not_a_match(self):
        bad = archive(b"abcdef", end=20)
        self.assertFalse(compare_animation_archives(bad, bad)["exact"])


if __name__ == "__main__":
    unittest.main()
