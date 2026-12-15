import struct
import unittest
from unittest.mock import patch

from compare_startup_rng import compare, compare_draws, draw_progress, rng_addresses, seed_event, transitions


class StartupRngTest(unittest.TestCase):
    def test_seed_store_includes_word_offset(self):
        image = bytearray(512)
        base = 0x02000000
        struct.pack_into("<I", image, 0x40 + 64, 0x02100000)
        struct.pack_into("<HHH", image, 0x100, 0x4901, 0x6048, 0x4770)
        struct.pack_into("<I", image, 0x108, 0x02110000)
        calls = [(0, base + 0x90), (4, base + 0x94), (8, base + 0x100)]
        with patch("compare_startup_rng.thumb_call_targets", return_value=calls):
            self.assertEqual(rng_addresses(image, base, 0x40),
                             {"rng": 0x02110004, "vblank": 0x0210002c})
            struct.pack_into("<H", image, 0x102, 0x6049)
            with self.assertRaises(ValueError):
                rng_addresses(image, base, 0x40)

    def test_compare_aligns_vblank_not_host_frame(self):
        a = {"memory_observations": {
            "1": {"rng": 5, "vblank": 10}, "2": {"rng": 8, "vblank": 11},
            "3": {"rng": 8, "vblank": 12}}}
        b = {"memory_observations": {
            "2": {"rng": 5, "vblank": 10}, "3": {"rng": 8, "vblank": 11},
            "4": {"rng": 8, "vblank": 12}}}
        self.assertTrue(compare(a, b, 10, 12)["matching"])
        b["memory_observations"]["3"]["rng"] = 9
        self.assertFalse(compare(a, b, 10, 12)["matching"])

    def test_incomplete_trace_rejected(self):
        with self.assertRaises(ValueError):
            transitions({"1": {"rng": 5, "vblank": 10}}, 10, 11)

    def test_seed_event_subtracts_sampled_counter(self):
        trace = {"memory_observations": {"5": {"rng": 104, "vblank": 100}}}
        self.assertEqual(seed_event(trace, 104, 90, 110)["seed_minus_vblank"], 4)
        with self.assertRaises(ValueError):
            seed_event(trace, 104, 101, 110)

    def test_draws_count_multiple_steps_between_samples(self):
        first = 123
        second = (first * 1103515245 + 24691) & 0xffffffff
        third = (second * 1103515245 + 24691) & 0xffffffff
        a = {"memory_observations": {"1": {"rng": first, "vblank": 10},
                                     "2": {"rng": second, "vblank": 11},
                                     "3": {"rng": third, "vblank": 12}}}
        b = {"memory_observations": {"1": {"rng": first, "vblank": 10},
                                     "2": {"rng": third, "vblank": 11},
                                     "3": {"rng": third, "vblank": 12}}}
        result = compare_draws(a, b, 10, 12)
        self.assertEqual((result["built_draws"], result["reference_draws"]), (2, 2))
        self.assertEqual(result["first_difference"], {"vblank": 11, "built": 1, "reference": 2})
        with self.assertRaises(ValueError):
            draw_progress(b, 10, 12, max_steps=1)


if __name__ == "__main__":
    unittest.main()
