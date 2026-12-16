import unittest

from audit_land_encounter_slots import LAND_WEIGHTS, land_profile


class LandEncounterSlotsTest(unittest.TestCase):
    def setUp(self):
        self.data = {"land_rate": 10, "land_encounters": [{"species": "A"}] * 12,
                     "day": ["B", "C"], "night": ["C", "B"],
                     "radar": ["B", "C", "B", "C"]}

    def test_normal_and_timed_slots(self):
        self.assertEqual(sum(LAND_WEIGHTS), 100)
        self.assertEqual(land_profile(self.data, "A", "land_encounters"), 100)
        self.assertEqual(land_profile(self.data, "A", "day"), 80)
        self.assertEqual(land_profile(self.data, "B", "night"), 10)

    def test_radar_replacements(self):
        self.assertEqual(land_profile(self.data, "B", "radar"), 11)
        self.assertEqual(land_profile(self.data, "A", "radar"), 0)

    def test_disabled_and_invalid_tables(self):
        self.data["land_rate"] = 0
        with self.assertRaises(ValueError):
            land_profile(self.data, "A", "land_encounters")
        self.data["land_rate"] = 10
        self.data["radar"] = []
        with self.assertRaises(ValueError):
            land_profile(self.data, "A", "radar")


if __name__ == "__main__":
    unittest.main()
