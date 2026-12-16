import struct
import json
import unittest
from pathlib import Path

from audit_map_connectivity import matrix_neighbors, reachable_paths, script_destination
from audit_species_map_connectivity import classify, fossil_gift_sources, fossil_sources, route_to


ROOT = Path(__file__).resolve().parents[2]


class MapConnectivityTests(unittest.TestCase):
    def test_matrix_neighbors_ignore_diagonals(self):
        data = bytes([2, 2, 1, 0, 0]) + struct.pack("<4H", 0, 1, 2, 3)
        self.assertEqual(matrix_neighbors(data, ["a", "b", "c", "d"]),
                         [("a", "b"), ("a", "c"), ("b", "d"), ("c", "d")])
        with self.assertRaises(ValueError):
            matrix_neighbors(data[:-1], ["a", "b", "c", "d"])

    def test_transport_destinations(self):
        names = ["MAP_HEADER_A", "MAP_HEADER_B"]
        self.assertEqual(script_destination("Warp 0x1, 2, 3, 0", names), names[1])
        self.assertEqual(script_destination("PlayBoatCutscene 3, 2, MAP_HEADER_A, 4, 5", names), names[0])
        self.assertEqual(script_destination("TakeShipFromSnowpoint DIR_EAST, MAP_HEADER_B, 1, 2", names), names[1])
        self.assertIsNone(script_destination("Warp 0x8004, 2, 3, 0", names))

    def test_directed_paths(self):
        paths = reachable_paths({"a": {"b": "warp"}, "b": {"c": "warp"}, "c": {}}, "a")
        self.assertEqual(route_to(paths, "c"), ["a", "b", "c"])
        self.assertNotIn("a", reachable_paths({"c": {}}, "c"))

    def test_fossil_weights_and_dex_gate(self):
        fossils = fossil_sources(ROOT)
        self.assertEqual(len(fossils), 7)
        self.assertEqual(fossils["SPECIES_AERODACTYL"]["weights"][:2], [0, 0])
        self.assertTrue(all(fossils["SPECIES_AERODACTYL"]["weights"][2:]))
        self.assertEqual(fossils["SPECIES_CRANIDOS"]["weights"][0], 25)
        self.assertEqual(fossils["SPECIES_SHIELDON"]["weights"][1], 25)

    def test_eterna_fossil_gifts(self):
        gifts = fossil_gift_sources(ROOT)
        self.assertEqual(set(gifts), set(fossil_sources(ROOT)))
        self.assertEqual(gifts["SPECIES_AERODACTYL"]["item"], "ITEM_OLD_AMBER")
        self.assertEqual(gifts["SPECIES_AERODACTYL"]["quantity"], 1)
        self.assertTrue(all(gift["quantity"] == 3 for species, gift in gifts.items()
                            if species != "SPECIES_AERODACTYL"))

    def test_committed_species_report(self):
        report = json.loads((ROOT / "tools/renegade/species_map_connectivity.json").read_text())
        self.assertEqual(report["species_count"], 493)
        self.assertEqual(report["rooted_candidate_chains"], 493)
        self.assertEqual(sum(report["status_counts"].values()), 493)
        self.assertEqual(report["species"]["SPECIES_GIRATINA"]["method"], "StartGiratinaOriginBattle")
        for result in report["species"].values():
            self.assertTrue((ROOT / result["source"]).is_file())
            if result["status"] == "conditional dependency":
                self.assertEqual(result["dependency_chain"][-2], result["requires"])

    @unittest.skipUnless((ROOT / "build-verify-final/res/field/maps/map_matrix.narc").exists(),
                         "requires generated map build")
    def test_generated_report_matches_build(self):
        actual = classify(ROOT, ROOT / "build-verify-final")
        expected = json.loads((ROOT / "tools/renegade/species_map_connectivity.json").read_text())
        self.assertEqual(actual, expected)


if __name__ == "__main__":
    unittest.main()
