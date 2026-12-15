import struct
import unittest

from elf_code_compare import normalize_mapped_calls


class MappedCodeTest(unittest.TestCase):
    def test_only_calls_in_code_are_masked(self):
        layout = 0x1000
        mappings = [(layout, "t"), (layout + 4, "d"), (layout + 8, "a")]
        first = struct.pack("<HHHHI", 0xf000, 0xf800, 0xf000, 0xf800, 0xeb000001)
        second = struct.pack("<HHHHI", 0xf000, 0xf801, 0xf000, 0xf800, 0xeb000002)
        a, calls_a = normalize_mapped_calls(first, 0x1000, layout, mappings)
        b, calls_b = normalize_mapped_calls(second, 0x2000, layout, mappings)
        self.assertEqual(a, b)
        self.assertEqual(a[4:8], first[4:8])
        self.assertEqual(calls_a, [(0, 0x1004), (8, 0x1014)])
        self.assertEqual(calls_b, [(0, 0x2006), (8, 0x2018)])

    def test_data_and_condition_changes_are_not_masked(self):
        mappings = [(0x1000, "a"), (0x1004, "d")]
        a = struct.pack("<II", 0xeb000001, 0xeb000001)
        b = struct.pack("<II", 0x1b000002, 0xeb000002)
        x, _ = normalize_mapped_calls(a, 0x1000, 0x1000, mappings)
        y, _ = normalize_mapped_calls(b, 0x2000, 0x1000, mappings)
        self.assertNotEqual(x[:4], y[:4])
        self.assertNotEqual(x[4:], y[4:])


if __name__ == "__main__":
    unittest.main()
