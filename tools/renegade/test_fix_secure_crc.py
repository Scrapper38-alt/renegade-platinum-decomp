import hashlib
import struct
import unittest
from unittest.mock import patch

import fix_secure_crc as secure


class SecureCrcTests(unittest.TestCase):
    def setUp(self):
        self.rom = bytearray(0x8000)
        self.rom[0x0c:0x10] = b"CPUE"
        struct.pack_into("<I", self.rom, 0x20, 0x4000)
        self.prefix = hashlib.sha256(self.rom[0x4000:0x4800]).hexdigest()

    def test_updates_crc_after_secure_area_change(self):
        baseline = secure.crc16(self.rom[0x4000:0x8000])
        with patch.object(secure, "PREFIX_SHA256", self.prefix), \
             patch.object(secure, "STOCK_DECRYPTED_CRC", baseline):
            self.assertEqual(secure.expected_secure_crc(self.rom), secure.STOCK_ENCRYPTED_CRC)
            self.rom[0x5000] = 1
            result = secure.fix(self.rom)
            self.assertNotEqual(struct.unpack_from("<H", result, 0x6c)[0], secure.STOCK_ENCRYPTED_CRC)
            self.assertEqual(struct.unpack_from("<H", result, 0x6c)[0], secure.expected_secure_crc(result))
            self.assertEqual(struct.unpack_from("<H", result, 0x15e)[0], secure.crc16(result[:0x15e]))

    def test_rejects_changed_encryption_prefix(self):
        self.rom[0x4000] = 1
        with patch.object(secure, "PREFIX_SHA256", self.prefix):
            with self.assertRaisesRegex(ValueError, "prefix changed"):
                secure.expected_secure_crc(self.rom)

    def test_rejects_wrong_game_or_offset(self):
        self.rom[0x0c] = 0
        with self.assertRaises(ValueError):
            secure.expected_secure_crc(self.rom)
        self.rom[0x0c:0x10] = b"CPUE"
        struct.pack_into("<I", self.rom, 0x20, 0x4200)
        with self.assertRaises(ValueError):
            secure.expected_secure_crc(self.rom)


if __name__ == "__main__":
    unittest.main()
