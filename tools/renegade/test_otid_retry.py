import struct
import unittest
from unittest.mock import patch

from verify_arm9_changed_data import verify_otid_loop


class OtIdRetryTest(unittest.TestCase):
    def test_retry_requires_original_threshold_and_rng_loop(self):
        code = bytearray(20)
        struct.pack_into("<HH", code, 12, 0x2808, 0xd3f7)
        with patch("verify_arm9_changed_data.thumb_call_targets", return_value=[(0, 0x100), (6, 0x100)]):
            self.assertEqual(verify_otid_loop(code, 0x200, 0x100), 12)
            struct.pack_into("<H", code, 12, 0x2880)
            with self.assertRaises(ValueError):
                verify_otid_loop(code, 0x200, 0x100)
        struct.pack_into("<H", code, 12, 0x2808)
        with patch("verify_arm9_changed_data.thumb_call_targets", return_value=[(0, 0x100)]):
            with self.assertRaises(ValueError):
                verify_otid_loop(code, 0x200, 0x100)
