import json
from pathlib import Path
import re
import unittest

from legacy_migration import CENTERS, fixture

ROOT = Path(__file__).resolve().parents[2]


class MigrationCentersTest(unittest.TestCase):
    def test_map_ids_and_entrances(self):
        headers = re.findall(r"\bMAP_HEADER_\w+", (ROOT / "include/constants/fieldmap.h").read_text())
        for city, (map_id, x, z) in CENTERS.items():
            name = city.upper() + "_CITY"
            self.assertEqual(headers[map_id], "MAP_HEADER_" + name)
            events = json.loads((ROOT / f"res/field/maps/{city}_city/events.json").read_text())
            entrances = [warp for warp in events["warp_events"]
                         if warp.get("dest_header_id") == "MAP_HEADER_" + name + "_POKECENTER_1F"]
            self.assertEqual(len(entrances), 1)
            self.assertEqual((x, z - 1), (entrances[0]["x"], entrances[0]["z"]))

    def test_unknown_center_rejected(self):
        with self.assertRaises(ValueError):
            fixture(b"", "unknown")


if __name__ == "__main__":
    unittest.main()
