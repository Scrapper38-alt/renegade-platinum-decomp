import unittest

from audit_gts_overlay_relocation import audit, map_offset


class GtsOverlayRelocationTests(unittest.TestCase):
    def test_layout_boundaries(self):
        for source, target in ((0x32cc, 0x32cc), (0x32ce, None), (0x32d0, 0x32ce),
                               (0x32de, None), (0x32e0, 0x32dc),
                               (0xb2be, 0xb2ba), (0xb2c0, 0xb2c0)):
            self.assertEqual(map_offset(source), target)

    def test_detects_unexplained_changes(self):
        original = bytearray(0xb980)
        original[0x32ce:0x32d0] = bytes.fromhex("1035")
        original[0x32de:0x32e0] = bytes.fromhex("c046")
        target = bytearray(0xb980)
        layout = (0x0223b140, len(original), 0)
        self.assertEqual(audit((*layout, original), (*layout, target))["unexplained"], [])
        target[0x100] = 0x12
        self.assertEqual(audit((*layout, original), (*layout, target))["unexplained"][0]["clean_offset"],
                         "0x100")


if __name__ == "__main__":
    unittest.main()
