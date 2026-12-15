import binascii
import struct
import unittest

from check_save_blocks import SIGNATURE, inspect_blocks


class SaveBlockTests(unittest.TestCase):
    def test_valid_and_corrupted_block(self):
        body = b"example save body"
        footer = bytearray(20)
        struct.pack_into("<III", footer, 0, 2, 1, len(body) + len(footer))
        footer[12:16] = SIGNATURE
        footer[16] = 1
        struct.pack_into("<H", footer, 18, binascii.crc_hqx(body, 0xffff))
        data = body + footer
        blocks = inspect_blocks(data)
        self.assertEqual(len(blocks), 1)
        self.assertTrue(blocks[0]["crc_valid"])
        self.assertEqual(blocks[0]["start"], 0)
        corrupted = bytes([data[0] ^ 1]) + data[1:]
        self.assertFalse(inspect_blocks(corrupted)[0]["crc_valid"])

    def test_incomplete_signature_is_ignored(self):
        self.assertEqual(inspect_blocks(SIGNATURE), [])


if __name__ == "__main__":
    unittest.main()
