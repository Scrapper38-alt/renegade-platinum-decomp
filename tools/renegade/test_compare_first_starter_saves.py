import struct
import unittest

from compare_first_starter_saves import box_hash_without_owner
from compare_save_contents import BLOCK_POSITIONS, crypt_words
from test_compare_save_contents import make_box


def change_box_word(box, block_offset, value):
    personality, flags, checksum = struct.unpack_from("<IHH", box)
    plain = bytearray(crypt_words(box[8:], checksum))
    position = BLOCK_POSITIONS[((personality >> 13) & 31) % 24][0] * 32
    struct.pack_into("<I", plain, position + block_offset, value)
    checksum = sum(word for (word,) in struct.iter_unpack("<H", plain)) & 0xffff
    return struct.pack("<IHH", personality, flags, checksum) + crypt_words(plain, checksum)


class FirstStarterComparisonTests(unittest.TestCase):
    def test_only_owner_id_is_ignored_for_every_block_order(self):
        for order in range(32):
            box = make_box(order << 13)
            owner = change_box_word(box, 4, 123456)
            other_data = change_box_word(box, 8, 999)
            self.assertEqual(box_hash_without_owner(box), box_hash_without_owner(owner))
            self.assertNotEqual(box_hash_without_owner(box), box_hash_without_owner(other_data))

    def test_invalid_checksum_is_rejected(self):
        box = bytearray(make_box(0))
        box[8] ^= 1
        with self.assertRaises(ValueError):
            box_hash_without_owner(box)


if __name__ == "__main__":
    unittest.main()
