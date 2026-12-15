import random
import unittest

from audit_arm9_patch_inventory import anchor_shift, inventory, patch_groups


class Arm9PatchInventoryTests(unittest.TestCase):
    def test_patch_group_boundaries(self):
        clean = bytes(32)
        target = bytearray(clean)
        for offset in (0, 8, 17, 18):
            target[offset] = 1
        self.assertEqual(patch_groups(clean, target), [[0, 8], [17, 18]])
        with self.assertRaises(ValueError):
            patch_groups(clean, target[:-1])

    def test_map_table_attribution(self):
        clean = bytearray(random.Random(1).randbytes(300))
        target = bytearray(clean)
        target[110] ^= 0xff
        rebuilt = bytes(30) + target[100:196] + bytes(20)
        base = 0x02000000
        report = inventory(clean, target, rebuilt, base,
                           [(base + 30, 96, "sMapHeaders")], base + 30, 4)
        self.assertEqual(report["unmapped_groups"], 0)
        self.assertEqual(report["patches"][0]["symbol"], "sMapHeaders")
        self.assertEqual(report["exact_data_symbols"], ["sMapHeaders"])

    def test_unique_anchor(self):
        clean = random.Random(2).randbytes(200)
        target = bytearray(clean)
        target[100] ^= 0xff
        rebuilt = bytes(12) + target
        shift, votes = anchor_shift(clean, target, rebuilt, 100)
        self.assertEqual(shift, 12)
        self.assertGreater(votes, 0)


if __name__ == "__main__":
    unittest.main()
