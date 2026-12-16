import unittest
from unittest.mock import patch

from compare_save_bytes import FIELD_OBJECTS_OFFSET, MAP_OBJECT_SIZE, describe


class RawSaveDifferenceTests(unittest.TestCase):
    @patch("compare_save_bytes.active_block_info", return_value={"start": 0, "footer": 0x2f00})
    def test_map_object_work_and_checksum_are_reported(self, _block):
        build, target = bytearray(0x3000), bytearray(0x3000)
        obj = FIELD_OBJECTS_OFFSET + 12 * MAP_OBJECT_SIZE
        for data in (build, target):
            data[obj + 8], data[obj + 9] = 12, 3
        build[obj + 0x32] = 13
        target[obj + 0x32] = 12
        build[0x2f12] = 1
        report = describe(build, target)
        self.assertEqual(report["different_bytes"], 2)
        self.assertEqual(report["differences"][0]["region"], "map_object_work_30")
        self.assertEqual(report["differences"][0]["local_id"], [12, 12])
        self.assertEqual(report["differences"][1]["region"], "active_normal_block_checksum")
        self.assertTrue(describe(build, target, limit=1)["truncated"])

    def test_rejects_different_sizes(self):
        with self.assertRaises(ValueError):
            describe(b"a", b"ab")


if __name__ == "__main__":
    unittest.main()
