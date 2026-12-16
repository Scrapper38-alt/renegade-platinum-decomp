import struct
import unittest

from audit_named_overlay_functions import (
    arm_branch, bounded_bss_objects, compare_function, literal_relocations, named_functions,
)


class NamedOverlayTests(unittest.TestCase):
    def test_arm_branch_and_literal(self):
        source = struct.pack("<III", 0xeb000002, 0xe51f0004, 0x1100)
        target = struct.pack("<III", 0xeb000006, 0xe51f0004, 0x2100)
        modes = ([0x1000, 0x1008], {0x1000: "a", 0x1008: "d"})
        self.assertEqual(arm_branch(0xeb000002, 0x1000), 0x1010)
        words = literal_relocations(0x1000, 0x2000, source, target, 0x1000, source,
                                    0x2000, target, [(0x1100, 0x2100, 4)], modes)
        self.assertEqual(words, {8: (0x1100, 0x2100)})
        self.assertEqual(compare_function(source, target, 0x1000, 0x2000,
                                          {0x1010: 0x2020}, words, modes), (True, 1))
        self.assertFalse(compare_function(source, target, 0x1000, 0x2000, {}, words, modes)[0])

    def test_literal_requires_mapped_object_and_data_marker(self):
        source = struct.pack("<HHI", 0x4800, 0x46c0, 0x1100)
        target = struct.pack("<HHI", 0x4800, 0x46c0, 0x2100)
        modes = ([0x1000, 0x1004], {0x1000: "t", 0x1004: "d"})
        args = (0x1000, 0x2000, source, target, 0x1000, source, 0x2000, target)
        words = literal_relocations(*args, [(0x1100, 0x2100, 4)], modes)
        self.assertEqual(words, {4: (0x1100, 0x2100)})
        self.assertTrue(compare_function(source, target, 0x1000, 0x2000, {}, words)[0])
        self.assertEqual(literal_relocations(*args, [], modes), {})
        self.assertFalse(compare_function(source, target, 0x1000, 0x2000, {})[0])

    def test_relocated_call_requires_mapped_destination(self):
        source = struct.pack("<HH", 0xf000, 0xf806)
        target = struct.pack("<HH", 0xf000, 0xf80e)
        self.assertEqual(compare_function(source, target, 0x1000, 0x2000, {}), (False, 0))
        self.assertEqual(compare_function(source, target, 0x1000, 0x2000,
                                          {0x1010: 0x2020}), (True, 1))

    def test_external_literal_requires_matching_instruction_set(self):
        source = struct.pack("<HHI", 0x4800, 0x46c0, 0x1101)
        target = struct.pack("<HHI", 0x4800, 0x46c0, 0x2101)
        modes = ([0x1000, 0x1004], {0x1000: "t", 0x1004: "d"})
        def matches(a, b):
            return (a, b) == (0x1100, 0x2100)
        args = (0x1000, 0x2000, source, target, 0x1000, source, 0x2000, target, [], modes)
        self.assertEqual(literal_relocations(*args, matches), {4: (0x1101, 0x2101)})
        wrong_mode = struct.pack("<HHI", 0x4800, 0x46c0, 0x2100)
        self.assertEqual(literal_relocations(0x1000, 0x2000, source, wrong_mode,
                         0x1000, source, 0x2000, wrong_mode, [], modes, matches), {})
        self.assertEqual(literal_relocations(*args, lambda a, b: False), {})

    def test_equal_call_encoding_does_not_prove_same_destination(self):
        call = struct.pack("<HH", 0xf000, 0xf806)
        self.assertEqual(compare_function(call, call, 0x1000, 0x2000, {}), (False, 0))

    def test_original_address_must_be_inside_overlay(self):
        entries = [(0x1000, 4, ".text", "ov61_00002000", "object"),
                   (0x1004, 4, ".text", "ov61_00003000", "object")]
        self.assertEqual(len(named_functions(entries, 61, 0x2000, 8)), 1)

    def test_bss_inference_requires_contiguous_equal_shift_anchors(self):
        entries = [(0x1000, 4, ".bss", "Unk_ov61_00002000", "object"),
                   (0x1004, 4, ".bss", "state", "object"),
                   (0x1008, 4, ".bss", "Unk_ov61_00002008", "object")]
        self.assertEqual(bounded_bss_objects(entries, 61), [(0x1004, 0x2004, 4)])
        self.assertEqual(bounded_bss_objects(entries[:2], 61), [])
        self.assertEqual(bounded_bss_objects(entries, 66), [])
        shifted = entries[:2] + [(0x1008, 4, ".bss", "Unk_ov61_0000200C", "object")]
        self.assertEqual(bounded_bss_objects(shifted, 61), [])
        gap = entries[:2] + [(0x100c, 4, ".bss", "Unk_ov61_0000200C", "object")]
        self.assertEqual(bounded_bss_objects(gap, 61), [])


if __name__ == "__main__":
    unittest.main()
