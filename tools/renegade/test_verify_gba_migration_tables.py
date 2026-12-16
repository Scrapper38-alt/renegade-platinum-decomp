import hashlib
import unittest

from verify_gba_migration_tables import ROUTINES, TABLES, table_symbols, verify


class GBAMigrationTablesTest(unittest.TestCase):
    def fixture(self):
        data = bytearray()
        lines = ["#>02000000 SDK_OVERLAY.main_menu.START (linker command file)"]
        for name, size in (TABLES | ROUTINES).items():
            section = "text" if name in ROUTINES else "data"
            lines.append(f"  {0x02000000 + len(data):08X} {size:08X} .{section} {name} (source.o)")
            digest = hashlib.sha256(name.encode()).digest()
            data.extend((digest * ((size + 31) // 32))[:size])
        lines.append("#>02001000 SDK_OVERLAY.main_menu.END (linker command file)")
        overlay = (0x02000000, len(data), 0, bytes(data))
        return overlay, "\n".join(lines)

    def test_exact_tables(self):
        overlay, mapping = self.fixture()
        self.assertEqual(len(table_symbols(mapping)), 8)
        self.assertEqual(sum(row["bytes"] for row in verify(overlay, overlay, overlay, mapping)["routines"].values()), 226)
        self.assertEqual(sum(row["bytes"] for row in verify(overlay, overlay, overlay, mapping)["tables"].values()), 2208)

    def test_rejects_modified_table(self):
        overlay, mapping = self.fixture()
        damaged = (*overlay[:3], bytes([overlay[3][0] ^ 1]) + overlay[3][1:])
        with self.assertRaises(ValueError):
            verify(damaged, overlay, overlay, mapping)

    def test_rejects_wrong_overlay(self):
        overlay, mapping = self.fixture()
        with self.assertRaises(ValueError):
            verify(overlay, overlay, overlay, mapping.replace("main_menu.START", "other.START"))


if __name__ == "__main__":
    unittest.main()
