import unittest

from make_eterna_clock_fixture import eterna_clock_inputs, eterna_entrance_inputs, eterna_route_inputs


class EternaClockFixtureTests(unittest.TestCase):
    def test_inputs_do_not_overlap(self):
        events = eterna_clock_inputs()
        self.assertTrue(all(event["start"] < event["end"] for event in events))
        self.assertTrue(all(a["end"] <= b["start"] for a, b in zip(events, events[1:])))

    def test_entrance_route_has_no_overlapping_inputs(self):
        events = eterna_entrance_inputs()
        self.assertTrue(all(a["end"] <= b["start"] for a, b in zip(events, events[1:])))
        self.assertEqual([e["buttons"][0] for e in events if 6500 <= e["start"] < 7000],
                         ["RIGHT", "LEFT", "UP", "RIGHT"])

    def test_linked_routes_have_no_overlapping_inputs(self):
        for state in (1, 2, 3):
            events = eterna_route_inputs(state)
            self.assertTrue(all(a["end"] <= b["start"] for a, b in zip(events, events[1:])))
            save_frame = 36100 if state == 3 else 32000
            self.assertEqual(next(e for e in events if e["start"] == save_frame)["buttons"], ["X"])

    def test_save_sequence_contains_menu_and_confirmation(self):
        events = eterna_clock_inputs()
        menu = next(i for i, event in enumerate(events) if event["buttons"] == ["X"])
        self.assertEqual([event["buttons"] for event in events[menu + 1:menu + 5]],
                         [["DOWN"]] * 4)
        self.assertEqual(events[menu + 5]["buttons"], ["A"])


if __name__ == "__main__":
    unittest.main()
