import struct
import unittest

from verify_gts_level_lookup import execute


class GTSLevelLookupTests(unittest.TestCase):
    def test_return_and_stack(self):
        # Push r4, return the immediate in r0, restore r4, return.
        code = struct.pack("<4H", 0xb410, 0x202a, 0xbc10, 0x4770)
        self.assertEqual(execute(code, 0x1000, [], 0, 0, 0), 42)

    def test_signed_comparison(self):
        # Compare r0 to zero, branch if less, otherwise return zero.
        code = struct.pack("<5H", 0x2800, 0xdb01, 0x2000, 0x4770, 0x4770)
        self.assertEqual(execute(code, 0x1000, [], -1, 0, 0), 0xffffffff)
        self.assertEqual(execute(code, 0x1000, [], 1, 0, 0), 0)

    def test_unknown_instruction_and_unbalanced_stack(self):
        for code in (b"\xff\xff", struct.pack("<2H", 0xb410, 0x4770)):
            with self.assertRaises(ValueError):
                execute(code, 0x1000, [], 0, 0, 0)


if __name__ == "__main__":
    unittest.main()
