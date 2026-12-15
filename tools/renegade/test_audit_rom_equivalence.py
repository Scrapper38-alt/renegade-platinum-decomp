import hashlib
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

from audit_rom_equivalence import audit
from test_narc_file_bounds import archive


def inventory(path, blobs, names):
    rows = []
    data = bytearray()
    for index, (blob, name) in enumerate(zip(blobs, names)):
        rows.append({"id": index, "path": name, "offset": len(data), "size": len(blob),
                     "sha256": hashlib.sha256(blob).hexdigest()})
        data.extend(blob)
    path.write_bytes(data)
    return {"files": rows, "header": {}, "arm9": {"sha256": ""}, "arm7": {"sha256": ""},
            "overlays": {"arm9": [], "arm7": []}}


class RomAuditTests(unittest.TestCase):
    def test_payload_and_container_differences_are_separate(self):
        with TemporaryDirectory() as directory:
            a, b = (Path(directory) / n for n in ("build", "target"))
            native = inventory(a, [archive(b"abcd"), archive(b"abcX"), b"new"], ["a", "b", "c"])
            target = inventory(b, [archive(b"abcd"), archive(b"abcd"), b"old"], ["a", "b", "c"])
            with patch("audit_rom_equivalence.rom_inventory", side_effect=[native, target]):
                result = audit(a, b)
        self.assertEqual(result["narc_totals"]["matching_members"], 1)
        self.assertEqual(result["narc_totals"]["target_valid_members"], 2)
        self.assertEqual(result["narc_differences"][0]["different"], [0])
        self.assertEqual(result["non_narc_differences"][0]["path"], "c")


if __name__ == "__main__":
    unittest.main()
