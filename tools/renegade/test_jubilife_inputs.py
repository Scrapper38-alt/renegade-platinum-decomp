import unittest

from make_jubilife_inputs import jubilife_inputs, resave_inputs


class JubilifeInputsTests(unittest.TestCase):
    def test_events_are_ordered_and_nonoverlapping(self):
        events = jubilife_inputs()
        self.assertTrue(all(event["start"] < event["end"] for event in events))
        self.assertTrue(all(a["end"] <= b["start"] for a, b in zip(events, events[1:])))
        self.assertEqual(events[-1], {"start": 24600, "end": 24606, "buttons": ["A"]})

    def test_resave_selects_save_and_confirms(self):
        events = resave_inputs()
        self.assertEqual(sum(event["buttons"] == ["DOWN"] for event in events), 4)
        self.assertEqual(events[-1]["buttons"], ["A"])


if __name__ == "__main__":
    unittest.main()
