import json
from pathlib import Path
import unittest

from make_league_test_fixture import LEAGUE_ROOMS, cynthia_fixed_clock_inputs, league_inputs
from verify_league_saves import DEFEAT_FLAGS


class LeagueFixtureTests(unittest.TestCase):
    def test_room_ids_and_positions(self):
        root = Path(__file__).resolve().parents[2]
        headers = (root / "generated/map_headers.txt").read_text().splitlines()
        for opponent, (map_id, x, z) in LEAGUE_ROOMS.items():
            with self.subTest(opponent=opponent):
                room = "champion" if opponent == "cynthia" else opponent
                name = f"pokemon_league_{room}_room"
                self.assertEqual(headers[map_id], "MAP_HEADER_" + name.upper())
                events = json.loads((root / "res/field/maps" / name / "events.json").read_text())
                leader = next(obj for obj in events["object_events"] if obj["id"] == "LOCALID_" + opponent.upper())
                self.assertEqual(x, leader["x"])
                self.assertEqual(z - leader["z"], 4 if opponent == "cynthia" else 1)

    def test_inputs_ordered(self):
        for opponent in LEAGUE_ROOMS:
            events = league_inputs(opponent)
            self.assertTrue(all(a["end"] <= b["start"] for a, b in zip(events, events[1:])))
        self.assertEqual(set(DEFEAT_FLAGS), set(LEAGUE_ROOMS))

    def test_fixed_clock_cynthia_inputs(self):
        events = cynthia_fixed_clock_inputs()
        self.assertTrue(all(a["end"] <= b["start"] for a, b in zip(events, events[1:])))
        self.assertEqual(events[-1], {"start": 65500, "end": 65506, "buttons": ["A"]})
        self.assertIn({"start": 64100, "end": 64106, "buttons": ["X"]}, events)


if __name__ == "__main__":
    unittest.main()
