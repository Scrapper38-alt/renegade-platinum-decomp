import struct
import unittest

from audit_outdoor_grass_access import matrix_cells, reachable_grass, terrain_grid


class OutdoorGrassTests(unittest.TestCase):
    def test_matrix_with_altitudes(self):
        matrix = bytes([2, 1, 1, 1, 0]) + struct.pack("<2H", 4, 5)
        matrix += bytes([7, 8]) + struct.pack("<2H", 1, 0xffff)
        self.assertEqual(matrix_cells(matrix), (2, 1, (4, 5), (1, 0xffff)))
        with self.assertRaises(ValueError):
            matrix_cells(matrix[:-1])

    def test_collision_and_grass_are_separate(self):
        first = [0x8002] * 1024
        first[0], first[1], first[2], first[32] = 0, 2, 3, 0x8002
        grid = (1, 1, (9,), [first])
        self.assertEqual(reachable_grass(grid, (0, 0)), (3, {9: 2}))
        with self.assertRaises(ValueError):
            reachable_grass(grid, (0, 1))

    def test_land_header_size_is_checked(self):
        matrix = bytes([1, 1, 1, 0, 0]) + struct.pack("<2H", 3, 0)
        with self.assertRaises(ValueError):
            terrain_grid(matrix, [struct.pack("<4I", 1, 0, 0, 0) + b"x"])
        land = struct.pack("<4I", 0x800, 0, 0, 0) + bytes(0x800)
        self.assertEqual(len(terrain_grid(matrix, [land])[3][0]), 1024)


if __name__ == "__main__":
    unittest.main()
