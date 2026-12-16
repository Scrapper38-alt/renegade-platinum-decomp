import json
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from audit_evolution_dependencies import hidden_item_entries, hidden_map_sources


class HiddenEvolutionSourceTests(unittest.TestCase):
    def test_flag_table_preserves_quantity_range_and_alias(self):
        text = """
        /* HIDDEN_ITEM_ENTRY(ITEM_UNUSED, 1, 0, FLAG_UNUSED) */
        HIDDEN_ITEM_ENTRY(ITEM_ICE_STONE, 2, 1, FLAG_TEST)
        """
        self.assertEqual(hidden_item_entries(text, {"ITEM_ICE_STONE": "ITEM_CONTEST_PASS"}),
                         {"FLAG_TEST": {"item": "ITEM_CONTEST_PASS", "quantity": 2, "range": 1}})

    def test_uses_event_archive_not_script_archive(self):
        with TemporaryDirectory() as directory:
            root = Path(directory)
            table = root / "include/data/field/hidden_items.h"
            table.parent.mkdir(parents=True)
            table.write_text("HIDDEN_ITEM_ENTRY(ITEM_SUN_STONE, 1, 2, FLAG_TEST)")
            events = root / "res/field/maps/shared/events.json"
            events.parent.mkdir(parents=True)
            events.write_text(json.dumps({"bg_events": [{"hidden_item": "FLAG_TEST", "x": 3, "z": 4}]}))
            headers = {"MAP_TEST": (0, ".eventsArchiveID = events_shared, .scriptsArchiveID = scripts_other")}
            result = hidden_map_sources(root, headers, {"MAP_TEST"}, {})
            self.assertEqual(result["ITEM_SUN_STONE"], [
                {"map": "MAP_TEST", "flag": "FLAG_TEST", "x": 3, "z": 4, "quantity": 1, "range": 2}])

    def test_duplicate_flags_are_rejected(self):
        with self.assertRaises(ValueError):
            hidden_item_entries("HIDDEN_ITEM_ENTRY(ITEM_A, 1, 2, FLAG_A)\n"
                                "HIDDEN_ITEM_ENTRY(ITEM_B, 1, 2, FLAG_A)")


if __name__ == "__main__":
    unittest.main()
