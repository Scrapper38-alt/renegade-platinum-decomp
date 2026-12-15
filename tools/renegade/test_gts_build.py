import struct
import unittest

from audit_gts_build import (arm_call_targets, arm_entries, bss_relocation_candidates, collect_arm9_edges,
                             compare_external_arm9, data_relocation_candidates, fp_sections, normalize_function)


class GtsBuildTest(unittest.TestCase):
    def test_overlay_and_bss_relocations(self):
        first = struct.pack("<3I", 0x2230010, 0x2230104, 0x12345678)
        second = struct.pack("<3I", 0x2240010, 0x2240104, 0x12345678)
        self.assertEqual(normalize_function(first, 0, 12, 0x2230000, 0x120, {}),
                         normalize_function(second, 0, 12, 0x2240000, 0x120, {}))

    def test_external_relocations_are_explicit(self):
        first = struct.pack("<I", 0x21bf35c)
        second = struct.pack("<I", 0x21bf67c)
        self.assertNotEqual(normalize_function(first, 0, 4, 0, 0, {}),
                            normalize_function(second, 0, 4, 0, 0, {}))
        self.assertEqual(normalize_function(first, 0, 4, 0, 0, {0x21bf35c: 7}),
                         normalize_function(second, 0, 4, 0, 0, {0x21bf67c: 7}))

    def test_external_symbol_reference_requires_matching_body(self):
        base = 0x2000000
        build, target = bytearray(64), bytearray(64)
        struct.pack_into("<I", build, 16, base + 33)
        struct.pack_into("<I", target, 16, base + 37)
        build[32:36] = target[36:40] = bytes.fromhex("01207047")
        symbols = "02000010 00000004 T Root\n02000020 00000004 T Child"
        result = compare_external_arm9({(base + 16, base + 16)}, symbols, base, build, base, target)
        self.assertEqual(result["referenced_symbol_matches"], 1)
        target[36] ^= 1
        result = compare_external_arm9({(base + 16, base + 16)}, symbols, base, build, base, target)
        self.assertEqual(len(result["unresolved"]), 1)

    def test_arm_library_section(self):
        map_text = "  02000010 00000008 .text   .text (FP_fastI_v5t_LE.a _f_add.o)"
        sections = fp_sections(map_text)
        self.assertEqual(sections, [(0x2000010, 0x2000018)])
        build, target = bytearray(32), bytearray(32)
        struct.pack_into("<II", build, 16, 0xeb000001, 0xe12fff1e)
        struct.pack_into("<II", target, 16, 0xeb000002, 0xe12fff1e)
        result = compare_external_arm9({(0x2000010, 0x2000010)}, "", 0x2000000,
                                       build, 0x2000000, target, sections)
        self.assertEqual(result["arm_library_matches"], 1)

    def test_inferred_layout_is_limited_to_mapped_symbols(self):
        map_text = "  02000010 00000008 .bss State (state.o)\n  02000020 00000008 .data Table (table.o)"
        candidates = bss_relocation_candidates(map_text, 0x2000000, 0x2000020, 0x320)
        self.assertEqual(candidates[0x2000014], 0x2000334)
        self.assertNotIn(0x2000020, candidates)
        build, target = bytearray(64), bytearray(64)
        build[32:40] = target[40:48] = bytes(range(8))
        data_map = "  02000020 00000008 .data Table (table.o)"
        self.assertEqual(data_relocation_candidates(data_map, 0x2000000, build, 0x2000000,
                                                    target, 8)[0x2000024], 0x200002c)
        self.assertEqual(arm_entries("  02000010 00000000 .text $a (a.o)"), {0x2000010})

    def test_arm_and_thumb_call_targets(self):
        self.assertEqual(list(arm_call_targets(bytes.fromhex("010000eb"), 0x2000000)),
                         [(0, 0x200000c)])
        code = bytes.fromhex("00f000f8")
        symbols = "02000000 00000004 T Root"
        checked, count, edges, skipped = collect_arm9_edges(
            {(0x2000000, 0x2000100)}, symbols, 0x2000000, code, 0x2000100, code, (), ())
        self.assertEqual((checked, count, edges, skipped),
                         (1, 1, {(0x2000004, 0x2000104)}, []))


if __name__ == "__main__":
    unittest.main()
