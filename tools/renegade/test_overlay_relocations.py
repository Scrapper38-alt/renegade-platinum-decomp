import struct
import unittest

from audit_overlay_relocations import classify, thumb_call


class OverlayRelocationTests(unittest.TestCase):
    def test_internal_pointer_and_unexplained_bytes(self):
        a = struct.pack("<IHH", 0x02001005, 0x1234, 0x5678)
        b = struct.pack("<IHH", 0x02002005, 0x1234, 0x5679)
        result = classify(0x02001000, a, 0x02002000, b)
        self.assertEqual(result["counts"]["candidate_internal_pointer_bytes"], 4)
        self.assertEqual(result["counts"]["equal_bytes"], 2)
        self.assertEqual(result["counts"]["unexplained_bytes"], 2)

    def test_external_call_is_not_proven_relocation(self):
        a = bytes.fromhex("00f000f8")
        result = classify(0x02001000, a, 0x02002000, bytes.fromhex("01f000f8"))
        self.assertEqual(thumb_call(a, 0, 0x02001000), 0x02001004)
        self.assertEqual(result["counts"]["unresolved_call_bytes"], 4)

    def test_different_lengths_are_skipped(self):
        self.assertTrue(classify(0, b"ab", 0, b"abcd")["skipped"])


if __name__ == "__main__":
    unittest.main()
