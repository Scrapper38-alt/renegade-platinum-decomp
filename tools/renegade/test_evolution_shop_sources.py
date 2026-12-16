import unittest

from audit_evolution_dependencies import script_shop_ids, specialty_stocks


class EvolutionShopSourceTests(unittest.TestCase):
    def test_resolves_stock_and_ignores_comments(self):
        text = """
        const u16 StoneStock[] = { ITEM_FIRE_STONE, /* ITEM_UNUSED */ SHOP_ITEM_END };
        const u16 *PokeMartSpecialties[] = {
            [MART_SPECIALTIES_ID_TEST] = StoneStock,
        };
        """
        self.assertEqual(specialty_stocks(text), {"MART_SPECIALTIES_ID_TEST": ["ITEM_FIRE_STONE"]})

    def test_resolves_repurposed_item_id(self):
        text = """
        const u16 StoneStock[] = { ITEM_ICE_STONE, SHOP_ITEM_END };
        const u16 *PokeMartSpecialties[] = {
            [MART_SPECIALTIES_ID_TEST] = StoneStock,
        };
        """
        self.assertEqual(specialty_stocks(text, {"ITEM_ICE_STONE": "ITEM_CONTEST_PASS"}),
                         {"MART_SPECIALTIES_ID_TEST": ["ITEM_CONTEST_PASS"]})

    def test_only_follows_possible_entry_paths(self):
        text = """
    ScriptEntry Vendor
Vendor:
    GoTo Shop
Unused:
    PokeMartSpecialties MART_SPECIALTIES_ID_UNUSED
    End
Shop:
    PokeMartSpecialtiesWithGreeting MART_SPECIALTIES_ID_TEST
    End
"""
        self.assertEqual(script_shop_ids(text), {"MART_SPECIALTIES_ID_TEST"})


if __name__ == "__main__":
    unittest.main()
