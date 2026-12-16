import struct
import unittest

from verify_friendship_code import compare_code


class FriendshipCodeTests(unittest.TestCase):
    def test_relocated_call_and_literal(self):
        call = bytes.fromhex("00f000f8")
        left = call + struct.pack("<I", 0x02001000)
        right = call + struct.pack("<I", 0x02002000)
        compare_code(left, right, 0x02000000, 0x02000100,
                     {0: (0x02000004, 0x02000104)},
                     [(4, 0x02001000, 0x02002000)])

    def test_rejects_wrong_call_and_changed_instruction(self):
        call = bytes.fromhex("00f000f8")
        with self.assertRaises(ValueError):
            compare_code(call, call, 0x02000000, 0x02000100,
                         {0: (0x02000004, 0x02000108)})
        with self.assertRaises(ValueError):
            compare_code(bytes.fromhex("0020"), bytes.fromhex("0120"),
                         0x02000000, 0x02000100, {})


if __name__ == "__main__":
    unittest.main()
