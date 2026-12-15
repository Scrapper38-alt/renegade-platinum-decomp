import unittest

from compare_save_contents import VARIABLE_COUNT
from verify_gym_saves import compare_random_variables


class GymRandomFieldTests(unittest.TestCase):
    def test_only_bounded_random_fields_are_accepted(self):
        first, second = [0] * VARIABLE_COUNT, [0] * VARIABLE_COUNT
        first[0x41], second[0x41] = 60, 86
        first[0x5a], second[0x5a] = 4, 0
        first[0x4e], second[0x4e] = 3, 0xff
        first[0x42] = 1
        accepted, unexpected = compare_random_variables(first, second)
        self.assertEqual([d["variable"] for d in accepted], ["0x4041", "0x404e", "0x405a"])
        self.assertEqual([d["variable"] for d in unexpected], ["0x4042"])

    def test_out_of_range_values_are_not_accepted(self):
        first, second = [0] * VARIABLE_COUNT, [0] * VARIABLE_COUNT
        first[0x41], second[0x41] = 100, 2
        first[0x5a], second[0x5a] = 5, 0
        first[0x4e], second[0x4e] = 15, 0
        accepted, unexpected = compare_random_variables(first, second)
        self.assertFalse(accepted)
        self.assertEqual(len(unexpected), 3)

    def test_invalid_table_size_is_rejected(self):
        with self.assertRaises(ValueError):
            compare_random_variables([], [])


if __name__ == "__main__":
    unittest.main()
