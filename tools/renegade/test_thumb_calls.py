import unittest

from verify_engine_reconstruction import thumb_call_targets


class ThumbCallTests(unittest.TestCase):
    def test_forward_and_backward_calls(self):
        code = bytes.fromhex("00f000f8 fff7feff")
        self.assertEqual(list(thumb_call_targets(code, 0x02000000)),
                         [(0, 0x02000004), (4, 0x02000004)])

    def test_blx_aligns_destination(self):
        self.assertEqual(list(thumb_call_targets(bytes.fromhex("00f000e8"), 0x02000002)),
                         [(0, 0x02000004)])


if __name__ == "__main__":
    unittest.main()
