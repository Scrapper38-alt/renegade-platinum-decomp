import unittest

from make_first_starter_inputs import inputs, pulses


class FirstStarterInputsTests(unittest.TestCase):
    def test_events_are_ordered_and_nonoverlapping(self):
        events, milestones = inputs()
        self.assertEqual(milestones[-1][1], 70450)
        self.assertTrue(all(0 <= e["start"] < e["end"] <= 70450 for e in events))
        self.assertTrue(all(a["end"] <= b["start"] for a, b in zip(events, events[1:])))

    def test_only_ordinary_buttons_are_used(self):
        events, _ = inputs()
        self.assertTrue(all(len(e["buttons"]) == 1 for e in events))
        self.assertTrue(all(e["buttons"][0] in {"A", "B", "X", "UP", "DOWN", "LEFT", "RIGHT"}
                            for e in events))

    def test_starter_interaction_follows_approach(self):
        events, milestones = inputs()
        start = next(frame for name, frame in milestones if name == "Rivalenkampf und Rückweg") - 17000
        self.assertIn({"start": start + 20, "end": start + 36, "buttons": ["LEFT"]}, events)
        self.assertIn({"start": start + 65, "end": start + 73, "buttons": ["A"]}, events)
        self.assertEqual(pulses(10, 31, 10, 3)[-1],
                         {"start": 30, "end": 33, "buttons": ["A"]})


if __name__ == "__main__":
    unittest.main()
