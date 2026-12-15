import struct
import unittest

from compare_save_contents import PARTY_OFFSET, active_block, crypt_words, decode_party_mon
from make_friendship_evolution_fixture import friendship_fixture
from test_compare_save_contents import make_block, make_box


class FriendshipEvolutionTests(unittest.TestCase):
    def test_budew_fixture_preserves_valid_encryption(self):
        for order in range(32):
            personality = order << 13
            body = bytearray(0x2000)
            struct.pack_into("<ii", body, PARTY_OFFSET, 6, 1)
            mon = make_box(personality) + crypt_words(bytes(0x64), personality)
            body[PARTY_OFFSET + 8:PARTY_OFFSET + 8 + len(mon)] = mon
            source = make_block(body, 0, 1)
            block = active_block(friendship_fixture(source, 218), 0)
            result = decode_party_mon(block[PARTY_OFFSET + 8:PARTY_OFFSET + 8 + 0xec])
            self.assertEqual((result["species"], result["friendship"], result["level"]), (406, 218, 17))
            self.assertEqual(result["moves"], [57, 0, 0, 0])
        with self.assertRaises(ValueError):
            friendship_fixture(source, 256)


if __name__ == "__main__":
    unittest.main()
