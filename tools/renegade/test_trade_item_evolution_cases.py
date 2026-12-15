import json
from pathlib import Path
import unittest

from make_trade_item_evolution_fixture import CASES

ROOT = Path(__file__).resolve().parents[2]


class TradeItemEvolutionCasesTest(unittest.TestCase):
    def test_all_native_trade_item_alternatives_are_covered(self):
        species = (ROOT / "generated/species.txt").read_text().splitlines()
        items = (ROOT / "generated/items.txt").read_text().splitlines()
        abilities = (ROOT / "generated/abilities.txt").read_text().splitlines()
        expected = set()
        for path in (ROOT / "res/pokemon").glob("*/data.json"):
            evolutions = json.loads(path.read_text()).get("evolutions", [])
            for entry in evolutions:
                if entry[0] == "EVO_TRADE_WITH_HELD_ITEM" and ["EVO_USE_ITEM", *entry[1:]] in evolutions:
                    expected.add((species.index("SPECIES_" + path.parent.name.upper()),
                                  items.index(entry[1]), species.index(entry[2])))
        actual = {(s, item, target) for s, _, item, target, _ in CASES.values()}
        self.assertEqual(expected, actual)
        self.assertEqual(len(actual), len(CASES))
        for name, (s, ability, _, target, growth) in CASES.items():
            parent = ROOT / "res/pokemon" / species[s].removeprefix("SPECIES_").lower() / "data.json"
            child = ROOT / "res/pokemon" / species[target].removeprefix("SPECIES_").lower() / "data.json"
            parent_data = json.loads(parent.read_text())
            self.assertEqual(abilities[ability], parent_data["abilities"][0], name)
            self.assertEqual("EXP_RATE_" + growth.upper(), parent_data["exp_rate"], name)
            self.assertFalse(any(level == 18 for level, _ in json.loads(child.read_text())["learnset"]["by_level"]), name)


if __name__ == "__main__":
    unittest.main()
