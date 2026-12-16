import unittest
from pathlib import Path

from audit_species_availability import acquisition_paths, script_acquisitions


ROOT = Path(__file__).resolve().parents[2]


class SpeciesAvailabilityTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.species, cls.paths = acquisition_paths(ROOT)

    def test_candidate_coverage(self):
        self.assertEqual(len(self.species), 493)
        self.assertEqual(set(self.paths), self.species)

    def test_provenance_and_dependencies(self):
        for name, path in self.paths.items():
            with self.subTest(species=name):
                self.assertTrue((ROOT / path["source"]).is_file())
                seen = {name}
                while "requires" in path:
                    parent = path["requires"]
                    self.assertNotIn(parent, seen)
                    seen.add(parent)
                    path = self.paths[parent]

    def test_special_methods(self):
        self.assertEqual(self.paths["SPECIES_PHIONE"]["requires"], "SPECIES_MANAPHY")
        self.assertEqual(self.paths["SPECIES_AERODACTYL"]["method"], "fossil revival")
        self.assertEqual(self.paths["SPECIES_SHAYMIN"]["method"], "StartFatefulEncounter")

    def test_script_entries_and_branches(self):
        script = """
    ScriptEntry Entry
    ScriptEntryEnd
Entry:
    GoToIfSet 1, Gift
    Call Sub
    GoTo Finish
Unused:
    GiveEgg SPECIES_MEW
    End
Gift:
    GivePokemon SPECIES_PIKACHU, 5
    End
Sub:
    GiveEgg SPECIES_TOGEPI
    Return
Finish:
    GoTo Finish
"""
        self.assertEqual(set(script_acquisitions(script)),
                         {("GivePokemon", "SPECIES_PIKACHU"), ("GiveEgg", "SPECIES_TOGEPI")})


if __name__ == "__main__":
    unittest.main()
