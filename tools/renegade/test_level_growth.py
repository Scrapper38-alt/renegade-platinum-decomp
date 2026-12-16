import struct
import unittest

from verify_level_growth import execute, growth_tables, locate


class LevelGrowthTests(unittest.TestCase):
    def test_thresholds_and_bss_bounds(self):
        code = bytearray.fromhex(
            "10b51521141cfff785fe0749fff79cff064a01211068a04203d8491c121d"
            "6529f8db481e10bdc0463c051c0240051c02")
        struct.pack_into("<II", code, 40, 0x3000, 0x3004)
        table = (0,) + tuple(i * 10 for i in range(100))
        for exp, expected in ((0, 1), (9, 1), (10, 2), (989, 99), (0xffffffff, 100)):
            with self.subTest(exp=exp):
                level, _ = execute(code, 0x1000, 0x3000, 0x4000, 0, exp, table)
                self.assertEqual(level, expected)
        with self.assertRaises(ValueError):
            execute(code, 0x1000, 0x4000, 0x5000, 0, 0, table)

    def test_invalid_archive_and_ambiguous_signature(self):
        with self.assertRaises(ValueError):
            growth_tables(b"bad")
        with self.assertRaises(ValueError):
            locate(0, b"aaaa", b"aa")


if __name__ == "__main__":
    unittest.main()
