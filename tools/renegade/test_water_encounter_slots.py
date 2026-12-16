import unittest

from audit_water_encounter_slots import WEIGHTS, water_profile


class WaterEncounterSlotsTest(unittest.TestCase):
    def test_weights_and_repeated_species(self):
        for condition, weights in WEIGHTS.items():
            with self.subTest(condition=condition):
                self.assertEqual(sum(weights), 100)
                data = {condition.removesuffix("_encounters") + "_rate": 10,
                        condition: [{"species": s} for s in ("A", "B", "A", "C", "D")]}
                self.assertEqual(water_profile(data, "A", condition), weights[0] + weights[2])

    def test_disabled_and_invalid_tables(self):
        with self.assertRaises(ValueError):
            water_profile({"surf_rate": 0}, "A", "surf_encounters")
        with self.assertRaises(ValueError):
            water_profile({"surf_rate": 10, "surf_encounters": []}, "A", "surf_encounters")


if __name__ == "__main__":
    unittest.main()
