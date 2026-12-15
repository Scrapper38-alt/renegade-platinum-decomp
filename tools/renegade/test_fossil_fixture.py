import re
import unittest
from pathlib import Path

from make_fossil_test_fixture import EXPLORER_KIT, FOSSILS, MINING_MUSEUM, fossil_inputs


ROOT = Path(__file__).resolve().parents[2]


class FossilFixtureTests(unittest.TestCase):
    def test_native_ids_and_revival_mapping(self):
        items = (ROOT / "generated/items.txt").read_text().splitlines()
        species = (ROOT / "generated/species.txt").read_text().splitlines()
        maps = (ROOT / "generated/map_headers.txt").read_text().splitlines()
        source = (ROOT / "src/scrcmd_fossil.c").read_text()
        mapping = dict(re.findall(r"\.item = (ITEM_\w+), \.species = (SPECIES_\w+)", source))
        self.assertEqual(items[EXPLORER_KIT], "ITEM_EXPLORER_KIT")
        self.assertEqual(maps[MINING_MUSEUM], "MAP_HEADER_MINING_MUSEUM")
        for item, mon in FOSSILS.values():
            self.assertEqual(mapping[items[item]], species[mon])

    def test_input_order(self):
        events = fossil_inputs()
        self.assertTrue(all(a["end"] <= b["start"] for a, b in zip(events, events[1:])))
        self.assertEqual(events[-1]["buttons"], ["A"])


if __name__ == "__main__":
    unittest.main()
