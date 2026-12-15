import unittest

from make_eterna_clock_fixture import eterna_clock_inputs


class EternaClockFixtureTests(unittest.TestCase):
    def test_inputs_do_not_overlap(self):
        events = eterna_clock_inputs()
        self.assertTrue(all(event["start"] < event["end"] for event in events))
        self.assertTrue(all(a["end"] <= b["start"] for a, b in zip(events, events[1:])))

    def test_save_sequence_contains_menu_and_confirmation(self):
        events = eterna_clock_inputs()
        menu = next(i for i, event in enumerate(events) if event["buttons"] == ["X"])
        self.assertEqual([event["buttons"] for event in events[menu + 1:menu + 5]],
                         [["DOWN"]] * 4)
        self.assertEqual(events[menu + 5]["buttons"], ["A"])


if __name__ == "__main__":
    unittest.main()
