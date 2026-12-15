import unittest

from make_eterna_cut_fixture import cut_inputs


class EternaCutInputTests(unittest.TestCase):
    def test_inputs_do_not_overlap(self):
        events = cut_inputs()
        self.assertTrue(all(e["start"] < e["end"] for e in events))
        self.assertTrue(all(a["end"] <= b["start"] for a, b in zip(events, events[1:])))

    def test_save_after_scene(self):
        events = cut_inputs()
        self.assertEqual(next(e["start"] for e in events if e["buttons"] == ["X"]), 22000)
        self.assertIn({"start": 9350, "end": 9414, "buttons": ["RIGHT"]}, events)


if __name__ == "__main__":
    unittest.main()
