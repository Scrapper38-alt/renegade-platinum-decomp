import struct
import unittest

from compare_save_contents import BAG_OFFSET, PARTY_OFFSET, active_block, crypt_words, decode_party_mon
from make_dawn_evolution_fixture import DAWN_STONE, SPECIES, dawn_fixture
from test_compare_save_contents import make_block, make_box


class DawnEvolutionTests(unittest.TestCase):
    def test_species_gender_and_checksum_in_all_block_orders(self):
        for order in range(32):
            personality = order << 13
            body = bytearray(0x2000)
            struct.pack_into("<ii", body, PARTY_OFFSET, 6, 1)
            mon = make_box(personality) + crypt_words(bytes(0x64), personality)
            body[PARTY_OFFSET + 8:PARTY_OFFSET + 8 + len(mon)] = mon
            source = make_block(body, 0, 1)
            for species, (species_id, ability) in SPECIES.items():
                for gender in ("male", "female"):
                    block = active_block(dawn_fixture(source, species, gender), 0)
                    result = decode_party_mon(block[PARTY_OFFSET + 8:PARTY_OFFSET + 8 + 0xec])
                    self.assertEqual((result["species"], result["ability"]), (species_id, ability))
                    self.assertEqual((result["personality"] & 0xff) < 127, gender == "female")
                    self.assertEqual(struct.unpack_from("<HH", block, BAG_OFFSET), (DAWN_STONE, 1))


if __name__ == "__main__":
    unittest.main()
