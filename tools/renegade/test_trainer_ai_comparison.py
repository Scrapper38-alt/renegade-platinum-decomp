import struct
import unittest

from verify_engine_reconstruction import match_relocated_thumb, overlay_symbol_owners, require_overlay_symbols


class TrainerAIComparisonTests(unittest.TestCase):
    def test_overlay_symbol_ownership(self):
        map_text = """
  02001000 00000004 .text MainRoutine (main.o)
#>0000000E SDK_OVERLAY.trainer_ai.ID (linker command file)
  02201000 00000004 .text TrainerRoutine (trainer.o)
#>00000012 SDK_OVERLAY.other.ID (linker command file)
  02201000 00000004 .text OtherRoutine (other.o)
"""
        owners = overlay_symbol_owners(map_text)
        self.assertEqual(owners["MainRoutine"], {None})
        self.assertEqual(owners["TrainerRoutine"], {14})
        self.assertEqual(owners["OtherRoutine"], {18})

    def test_overlapping_overlay_rejected(self):
        owners = {"Routine": {14}}
        require_overlay_symbols(owners, ("Routine",), 14)
        with self.assertRaises(ValueError):
            require_overlay_symbols(owners, ("Routine",), 18)

    def test_relocated_pointer_requires_same_offset(self):
        left = (0x2200000, 0x1000, 0, b"")
        right = (0x2200360, 0x1000, 0, b"")
        code = struct.pack("<I", left[0] + 0x100)
        self.assertTrue(match_relocated_thumb(
            code, struct.pack("<I", right[0] + 0x100), 0, left, right))
        self.assertFalse(match_relocated_thumb(
            code, struct.pack("<I", right[0] + 0x104), 0, left, right))


if __name__ == "__main__":
    unittest.main()
