import json
from pathlib import Path
import unittest

from make_hooh_test_fixture import hooh_capture_inputs, LOST_TOWER_5F


class HoohFixtureTests(unittest.TestCase):
    def test_map_header(self):
        root = Path(__file__).resolve().parents[2]
        headers = (root / "generated/map_headers.txt").read_text().splitlines()
        self.assertEqual(headers[LOST_TOWER_5F], "MAP_HEADER_ROUTE_209_LOST_TOWER_5F")

    def test_capture_inputs(self):
        events = hooh_capture_inputs()
        self.assertTrue(all(a["end"] <= b["start"] for a, b in zip(events, events[1:])))
        self.assertEqual(sum("touch" in event for event in events), 4)
        self.assertIn({"start": 15500, "end": 15506, "buttons": ["DOWN"]}, events)


if __name__ == "__main__":
    unittest.main()
