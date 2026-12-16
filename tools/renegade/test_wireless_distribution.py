import struct
import unittest

from verify_wireless_distribution import execute


class WirelessDistributionTests(unittest.TestCase):
    def test_literal_and_state_store(self):
        code = struct.pack("<4HI", 0x4901, 0x2028, 0x6008, 0x4770, 0x3000)
        self.assertEqual(execute(code, 0x1000, 0x3000, 0, 99), 40)
        with self.assertRaises(ValueError):
            execute(code, 0x1000, 0x3004, 0, 99)

    def test_reject_unknown_instruction(self):
        with self.assertRaises(ValueError):
            execute(struct.pack("<H", 0xffff), 0x1000, 0x3000, 0, 0)


if __name__ == "__main__":
    unittest.main()
