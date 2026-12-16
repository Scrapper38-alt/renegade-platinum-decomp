import struct
import unittest
from unittest.mock import patch

from verify_encounter_call_graph import (
    compare_data_literals, compare_division_library, compare_external_arm9, compare_rng_routine,
    compare_string_pointer_table, compare_transitive_arm9, compare_unown_tables, find_state_initializer,
    summarize_transitive_scope, verify_level_scratch_table, verify_literal_state,
)


class EncounterCallGraphTest(unittest.TestCase):
    def test_transitive_scope_excludes_overlay6_targets_verified_separately(self):
        graph = {
            "visited_targets": 5,
            "layers": [
                {
                    "matched_bodies": [{"symbol": "arm_fn_1"}, {"symbol": "arm_fn_2"}],
                    "unmatched_targets": [
                        {"build": "0x100", "target": "0x200", "symbols": ["overlay_fn_1"]},
                        {"build": "0x104", "target": "0x204", "symbols": ["overlay_fn_2"]},
                        {"build": "0x108", "target": "0x208", "symbols": ["arm_fn_3"]},
                    ],
                }
            ],
            "mapping_conflicts": [],
        }
        overlay6 = {"matched_bodies": [{"build": "0x100"}, {"build": "0x104"}]}
        result = summarize_transitive_scope(graph, overlay6)
        self.assertEqual(result["transitive_targets_before_overlay_classification"], 5)
        self.assertEqual(result["overlay6_targets_verified_separately"], 2)
        self.assertEqual(result["arm9_targets"], 3)
        self.assertEqual(result["matched_arm9_targets"], 2)
        self.assertEqual(result["unmatched_arm9_targets"], 1)
        self.assertEqual(result["arm9_match_percent"], 66.67)

    def test_level_buffer_requires_matching_loads_and_adjacent_pointers(self):
        images = []
        for pointer in (0x02101000, 0x02102000):
            code = bytearray(0x30)
            struct.pack_into("<H", code, 0x0a, 0x4907)
            struct.pack_into("<H", code, 0x10, 0x4a06)
            struct.pack_into("<II", code, 0x28, pointer, pointer + 4)
            images.append(code)
        symbols = [(0x02000000, 0x30, "SpeciesData_GetLevelAt"),
                   (0x02101000, 404, "monExpTable$123")]
        def verify():
            return verify_level_scratch_table((0x02000000, images[0]), (0x02075b9c, images[1]), symbols)
        anchors, evidence = verify()
        self.assertEqual(anchors[0x02101004][0], 0x02102004)
        self.assertEqual(evidence["bytes"], 404)
        struct.pack_into("<I", images[1], 0x2c, 0x02102008)
        with self.assertRaises(ValueError):
            verify()

    def test_arm_state_accessors_require_real_loads_and_shared_state(self):
        left, right = bytearray(32), bytearray(32)
        for offset in (0, 16):
            struct.pack_into("<III", left, offset, 0xe59f0000, 0xe12fff1e, 0x02001000)
            struct.pack_into("<III", right, offset, 0xe59f0000, 0xe12fff1e, 0x02002000)
        symbols = [(0x1000, 12, "get"), (0x1010, 12, "set"), (0x02001000, 4, "state")]
        mappings = [(0x1000, "a"), (0x1008, "d"), (0x1010, "a"), (0x1018, "d")]
        accessors = (("get", 0x2000, 8), ("set", 0x2010, 8))
        def verify():
            return verify_literal_state((0x1000, left), (0x2000, right), symbols,
                                            mappings, "state", 4, accessors)
        self.assertEqual(verify()[0], (0x02001000, 0x02002000))
        struct.pack_into("<I", right, 24, 0x02002004)
        with self.assertRaises(ValueError):
            verify()
        struct.pack_into("<I", right, 24, 0x02002000)
        struct.pack_into("<I", left, 16, 0xe1a00000)
        with self.assertRaises(ValueError):
            verify()

    def test_thumb_state_accessors_load_the_literal(self):
        left, right = bytearray(16), bytearray(16)
        for offset in (0, 8):
            struct.pack_into("<HHI", left, offset, 0x4800, 0x4770, 0x02001000)
            struct.pack_into("<HHI", right, offset, 0x4800, 0x4770, 0x02002000)
        symbols = [(0x1000, 8, "get"), (0x1008, 8, "set"), (0x02001000, 4, "state")]
        mappings = [(0x1000, "t"), (0x1004, "d"), (0x1008, "t"), (0x100c, "d")]
        result, _ = verify_literal_state((0x1000, left), (0x2000, right), symbols,
                                         mappings, "state", 4, (("get", 0x2000, 4), ("set", 0x2008, 4)))
        self.assertEqual(result, (0x02001000, 0x02002000))

    def test_pooled_state_requires_the_field_load(self):
        left, right = bytearray(16), bytearray(16)
        for offset in (0, 8):
            struct.pack_into("<HHI", left, offset, 0x4800, 0x6880, 0x02001000)
            struct.pack_into("<HHI", right, offset, 0x4800, 0x6880, 0x02002000)
        symbols = [(0x1000, 8, "get"), (0x1008, 8, "set"), (0x02001008, 4, "state")]
        mappings = [(0x1000, "t"), (0x1004, "d"), (0x1008, "t"), (0x100c, "d")]
        def verify():
            return verify_literal_state((0x1000, left), (0x2000, right), symbols, mappings,
                                        "state", 4, (("get", 0x2000, 4), ("set", 0x2008, 4)),
                                        state_offset=8)
        self.assertEqual(verify()[0], (0x02001008, 0x02002008))
        struct.pack_into("<H", left, 2, 0x6800)
        with self.assertRaises(ValueError):
            verify()

    def test_string_table_compares_all_terminated_strings(self):
        a, b = bytearray(32), bytearray(32)
        struct.pack_into("<II", a, 0, 0x100c, 0x1014)
        struct.pack_into("<II", b, 0, 0x200c, 0x2018)
        a[12:16] = b[12:16] = b"abc\0"
        a[20:24] = b[24:28] = b"def\0"
        self.assertEqual(compare_string_pointer_table((0x1000, a), (0x2000, b),
                                                      0x1000, 0x2000, 8),
                         {"entries": 2, "string_bytes_including_terminators": 8})
        b[25] = 0
        self.assertIsNone(compare_string_pointer_table((0x1000, a), (0x2000, b), 0x1000, 0x2000, 8))

    def test_initializer_requires_unique_body_and_consistent_state_references(self):
        base = 0x02000000
        a = b"abcdefghijkl" + struct.pack("<I", 0x02001000)
        b = b"abcdefghijkl" + struct.pack("<I", 0x02002000)
        symbols = [(base, 16, "Init"), (0x02001000, 4, "state")]
        result, evidence = find_state_initializer(
            (base, a), (base, b), symbols, [(base, "d")], "Init", "state", 4)
        self.assertEqual(result, (0x02001000, 0x02002000))
        self.assertEqual(evidence["state_references"], 1)
        with self.assertRaises(ValueError):
            find_state_initializer((base, a), (base, b + b), symbols, [(base, "d")],
                                   "Init", "state", 4)

    def test_division_library_checks_complete_block(self):
        symbols = [(0x1000, 0, "_s32_div_f", 0), (0x1004, 0, "_u32_div_f", 0),
                   (0x1008, 0, "_drdiv", 0)]
        roots = {0x1000: {0x2000}, 0x1004: {0x2004}}
        with patch("verify_encounter_call_graph.elf_section_symbols", return_value=symbols):
            _, report = compare_division_library((0x1000, b"abcdefgh"), (0x2000, b"abcdefgh"), None, roots)
            self.assertEqual(report["bytes"], 8)
            with self.assertRaises(ValueError):
                compare_division_library((0x1000, b"abcdefgh"), (0x2000, b"abcdefgX"), None, roots)

    def test_code_pointer_checks_state_and_referenced_instructions(self):
        a, b = bytearray(32), bytearray(32)
        a[16:18] = b[20:22] = bytes.fromhex("7047")
        x, y = struct.pack("<I", 0x1011), struct.pack("<I", 0x2015)
        args = (0x1000, 0x2000, (0x1000, a), (0x2000, b), [], [(0x1000, "d"), (0x1010, "t")])
        symbols = {0x1010: [(2, "callback")]}
        equal, refs = compare_data_literals(x, y, *args, symbols)
        self.assertTrue(equal)
        self.assertEqual(refs[0]["kind"], "code")
        self.assertFalse(compare_data_literals(x, struct.pack("<I", 0x2014), *args, symbols)[0])
        b[20] = 0
        self.assertFalse(compare_data_literals(x, y, *args, symbols)[0])

    def test_transitive_walk_handles_cycles_and_conflicts(self):
        def compare(_a, _b, _symbols, roots, _mappings, _data, _anchors):
            address = next(iter(roots))
            edges = {1: {2: {20}}, 2: {3: {30}}, 3: {1: {10}}}
            return {"matched_bodies": [], "target_mapping_conflicts": []}, edges[address]

        with patch("verify_encounter_call_graph.compare_mapped_external_arm9", side_effect=compare):
            report = compare_transitive_arm9(None, None, [], {1: {10}}, [], [])
        self.assertEqual(report["visited_targets"], 3)
        self.assertEqual(report["mapping_conflicts"], [])

        def conflict(a, b, symbols, roots, mappings, data, anchors):
            report, edges = compare(a, b, symbols, roots, mappings, data, anchors)
            if 1 in edges:
                edges[1] = {11}
            return report, edges

        with patch("verify_encounter_call_graph.compare_mapped_external_arm9", side_effect=conflict):
            report = compare_transitive_arm9(None, None, [], {1: {10}}, [], [])
        self.assertEqual(report["mapping_conflicts"], [{"build": "0x1", "targets": ["0xa", "0xb"]}])

    def test_state_anchor_requires_both_addresses(self):
        x, y = struct.pack("<I", 0x1234), struct.pack("<I", 0x5678)
        args = (0x1000, 0x2000, (0, b""), (0, b""), [], [(0x1000, "d")])
        equal, refs = compare_data_literals(x, y, *args, state_anchors={0x1234: (0x5678, "state")})
        self.assertTrue(equal)
        self.assertEqual(refs, [{"symbol": "state", "kind": "state_anchor"}])
        self.assertFalse(compare_data_literals(
            x, y, *args, state_anchors={0x1234: (0x5679, "state")})[0])

    def test_data_literal_requires_matching_referenced_object(self):
        a = bytearray(32)
        b = bytearray(32)
        a[16:20] = b[20:24] = b"abcd"
        x, y = struct.pack("<I", 0x1011), struct.pack("<I", 0x2015)
        args = (0x1000, 0x2000, (0x1000, a), (0x2000, b),
                [(0x1010, 4, "table")])
        self.assertEqual(compare_data_literals(x, y, *args, [(0x1000, "d")]),
                         (True, [{"symbol": "table", "bytes": 4, "offset": 1}]))
        b[20] = 0
        self.assertFalse(compare_data_literals(x, y, *args, [(0x1000, "d")])[0])
        b[20] = ord("a")
        self.assertFalse(compare_data_literals(x, y, *args, [(0x1000, "t")])[0])

    def test_single_byte_constant_requires_matching_value(self):
        left, right = bytearray(32), bytearray(32)
        left[16], right[20] = 2, 2
        left[17], right[21] = 1, 9
        args = (0x1000, 0x2000, (0x1000, left), (0x2000, right), [(0x1010, 1, "language")])
        x, y = struct.pack("<I", 0x1010), struct.pack("<I", 0x2014)
        self.assertTrue(compare_data_literals(x, y, *args, [(0x1000, "d")])[0])
        right[20] = 3
        self.assertFalse(compare_data_literals(x, y, *args, [(0x1000, "d")])[0])

    def test_external_bodies_require_complete_byte_equality(self):
        left = (0x1000, b"abcdEFGH")
        right = (0x2000, b"abcdEFGx")
        symbols = [(0x1000, 4, "first"), (0x1004, 4, "second"), (0x1008, 4, "outside")]
        calls = {0x1000: {0x2000}, 0x1004: {0x2004}, 0x1008: {0x2008}}
        self.assertEqual(compare_external_arm9(left, right, symbols, calls),
                         [{"symbol": "first", "bytes": 4}])

    def test_unown_table_checks_relocated_pointers_and_form_bytes(self):
        bases = (0x02001000, 0x02002000)
        images = []
        for base in bases:
            data = bytearray(128)
            for i, count in enumerate((20, 1, 1, 1, 1, 1, 1, 2)):
                offset = 64 + i * 4
                struct.pack_into("<II", data, i * 8, count, base + offset)
            images.append((base, None, None, data))
        self.assertEqual(compare_unown_tables(*images, 0), {"groups": 8, "form_entries": 28})
        images[1][3][65] = 1
        with self.assertRaises(ValueError):
            compare_unown_tables(*images, 0)
        images[1][3][65] = 0
        struct.pack_into("<I", images[1][3], 4, bases[1] + 68)
        with self.assertRaises(ValueError):
            compare_unown_tables(*images, 0)

    def test_rng_routine_checks_seed_pointer_and_instructions(self):
        images = []
        for base in (0x02001000, 0x02002000):
            data = bytearray(36)
            data[4:6] = bytes.fromhex("4a68")
            struct.pack_into("<I", data, 24, base + 0x100)
            images.append((base, data))
        with patch("verify_encounter_call_graph.rng_addresses",
                   side_effect=lambda image, base: {"rng": base + 0x104}):
            compare_rng_routine(*images, images[0][0], images[1][0])
            images[1][1][0] = 1
            with self.assertRaises(ValueError):
                compare_rng_routine(*images, images[0][0], images[1][0])
            images[1][1][0] = 0
            struct.pack_into("<I", images[1][1], 24, 0)
            with self.assertRaises(ValueError):
                compare_rng_routine(*images, images[0][0], images[1][0])


if __name__ == "__main__":
    unittest.main()
