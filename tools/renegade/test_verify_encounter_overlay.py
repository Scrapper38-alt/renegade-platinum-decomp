import struct
import unittest

from verify_encounter_overlay import compare_special_dates


class EncounterOverlayTest(unittest.TestCase):
    def test_special_dates_checks_every_month_and_day(self):
        base, other_base = 0x02200000, 0x02201000
        a, b = bytearray(112), bytearray(112)
        for month in range(12):
            struct.pack_into("<II", a, month * 8, 2, base + 96)
            struct.pack_into("<II", b, month * 8, 2, other_base + 100)
        a[96:100] = b[100:104] = b"abcd"
        objects = [(base + 96, 4, "days")]
        self.assertEqual(compare_special_dates(a, b, 0, 0, objects, base, other_base),
                         {"months": 12, "day_entries": 24})
        b[103] = 0
        self.assertIsNone(compare_special_dates(a, b, 0, 0, objects, base, other_base))
        b[103] = ord("d")
        struct.pack_into("<I", b, 11 * 8, 3)
        self.assertIsNone(compare_special_dates(a, b, 0, 0, objects, base, other_base))


if __name__ == "__main__":
    unittest.main()
