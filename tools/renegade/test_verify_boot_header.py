import struct
import unittest
from unittest.mock import patch

from verify_boot_header import compare, crc16, inspect


def sample_header():
    data = bytearray(0x1000)
    struct.pack_into("<4I", data, 0x20, 0x200, 0x2000000, 0x2000000, 0x40)
    struct.pack_into("<4I", data, 0x30, 0x240, 0x2380000, 0x2380000, 0x40)
    struct.pack_into("<I", data, 0x68, 0x300)
    struct.pack_into("<H", data, 0x15c, crc16(data[0xc0:0x15c]))
    struct.pack_into("<H", data, 0x15e, crc16(data[:0x15e]))
    return data


class BootHeaderTests(unittest.TestCase):
    def test_crc_and_matching_header(self):
        self.assertEqual(crc16(b"123456789"), 0x4b37)
        data = sample_header()
        with patch("fix_secure_crc.expected_secure_crc", return_value=0):
            self.assertTrue(all(compare(data, data).values()))

    def test_invalid_crc_and_entry(self):
        data = sample_header()
        data[0x24] ^= 0x80
        checks = inspect(data)
        self.assertFalse(checks["header_crc"])
        self.assertFalse(checks["arm9_entry_in_image"])

    def test_relocated_files_are_allowed(self):
        reference = sample_header()
        build = bytearray(reference)
        struct.pack_into("<I", build, 0x20, 0x280)
        struct.pack_into("<H", build, 0x15e, crc16(build[:0x15e]))
        with patch("fix_secure_crc.expected_secure_crc", return_value=0):
            self.assertTrue(all(compare(build, reference).values()))

    def test_unknown_secure_prefix_is_not_validated(self):
        data = sample_header()
        self.assertFalse(compare(data, data)["secure_crc_valid"])


if __name__ == "__main__":
    unittest.main()
