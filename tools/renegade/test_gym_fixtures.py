import json
from pathlib import Path
import unittest

from make_gym_test_fixture import GYMS, gym_inputs
from verify_gym_saves import REWARDS


class GymFixtureTests(unittest.TestCase):
    def test_leader_locations_match_native_events(self):
        root = Path(__file__).resolve().parents[2]
        headers = (root / "generated/map_headers.txt").read_text().splitlines()
        maps = {
            "gardenia": "eterna_city_gym",
            "fantina": "hearthome_city_gym_leader_room",
            "maylene": "veilstone_city_gym",
            "wake": "pastoria_city_gym",
            "byron": "canalave_city_gym",
            "candice": "snowpoint_city_gym",
            "volkner": "sunyshore_city_gym_room_3",
        }
        for leader, (map_id, x, z) in GYMS.items():
            with self.subTest(leader=leader):
                map_name = maps[leader]
                self.assertEqual(headers[map_id], "MAP_HEADER_" + map_name.upper())
                events = json.loads((root / "res/field/maps" / map_name / "events.json").read_text())
                self.assertTrue(any(leader.upper() in obj["id"] and (obj["x"], obj["z"]) == (x, z)
                                    for obj in events["object_events"]))

    def test_inputs_do_not_overlap(self):
        for leader in GYMS:
            events = gym_inputs(leader)
            self.assertTrue(all(a["end"] <= b["start"] for a, b in zip(events, events[1:])))
        self.assertIn({"start": 7600, "end": 8100, "buttons": ["UP"]}, gym_inputs("byron"))

    def test_badges_cover_all_eight_bits(self):
        self.assertEqual(set(REWARDS), set(GYMS) | {"roark"})
        self.assertEqual({reward[0] for reward in REWARDS.values()},
                         {1 << bit for bit in range(8)})


if __name__ == "__main__":
    unittest.main()
