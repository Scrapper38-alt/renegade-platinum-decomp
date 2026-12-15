import unittest

from audit_evolution_dependencies import scripted_item_candidates, visible_item_scripts


class EvolutionDependencyTests(unittest.TestCase):
    def test_visible_item_requires_grant_path(self):
        text = """
Visible:
    SetVar VAR_0x8008, ITEM_DUSK_STONE
    GoTo VisibleItems_TryGiveItem
Unused:
    SetVar VAR_0x8008, ITEM_DAWN_STONE
    End
"""
        self.assertEqual(visible_item_scripts(text), {"Visible": "ITEM_DUSK_STONE"})

    def test_scripted_grant_across_branches(self):
        text = """
    ScriptEntry Seller
    ScriptEntryEnd
Seller:
    SetVar VAR_0x8004, ITEM_ELECTIRIZER
    GoToIfEq VAR_RESULT, 0, Buy
    SetVar VAR_0x8004, ITEM_MAGMARIZER
    GoTo Buy
Buy:
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    End
Unused:
    SetVar VAR_0x8004, ITEM_DAWN_STONE
    CallCommonScript CommonScript_AddItemQuantity
    End
"""
        self.assertEqual(scripted_item_candidates(text), {"ITEM_ELECTIRIZER", "ITEM_MAGMARIZER"})

    def test_variable_overwrite_drops_known_item(self):
        text = """
    ScriptEntry Seller
Seller:
    SetVar VAR_0x8004, ITEM_DUSK_STONE
    SetVarFromVar VAR_0x8004, VAR_RESULT
    CallCommonScript CommonScript_AddItemQuantity
    End
"""
        self.assertEqual(scripted_item_candidates(text), set())


if __name__ == "__main__":
    unittest.main()
