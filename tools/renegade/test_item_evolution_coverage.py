import json
from pathlib import Path
import unittest

from make_direct_item_evolution_fixture import remaining_cases
from make_trade_item_evolution_fixture import CASES

ROOT = Path(__file__).resolve().parents[2]


class ItemEvolutionCoverageTest(unittest.TestCase):
    def test_partition_covers_native_item_methods(self):
        species = (ROOT / "generated/species.txt").read_text().splitlines()
        items = (ROOT / "generated/items.txt").read_text().splitlines()
        expected, separately_tested = set(), set()
        for path in (ROOT / "res/pokemon").glob("*/data.json"):
            parent = species.index("SPECIES_" + path.parent.name.upper())
            for entry in json.loads(path.read_text()).get("evolutions", []):
                if entry[0] not in ("EVO_USE_ITEM", "EVO_USE_ITEM_MALE", "EVO_USE_ITEM_FEMALE"):
                    continue
                edge = (parent, items.index(entry[1]), species.index(entry[2]))
                expected.add(edge)
                if path.parent.name in ("eevee", "feebas") or entry[0] != "EVO_USE_ITEM":
                    separately_tested.add(edge)
        trade = {(s, item, target) for s, _, item, target, _ in CASES.values()}
        direct = {(s, item, target) for (s, _, item, target, _), _ in remaining_cases().values()}
        self.assertFalse(trade & direct or trade & separately_tested or direct & separately_tested)
        self.assertEqual(expected, trade | direct | separately_tested)


if __name__ == "__main__":
    unittest.main()
