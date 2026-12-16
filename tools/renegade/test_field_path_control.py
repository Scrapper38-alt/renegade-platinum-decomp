import unittest
from unittest.mock import patch

from field_path_control import FieldPathControl


class FieldPathControlTests(unittest.TestCase):
    def test_repeated_positions_do_not_advance_without_movement(self):
        control = FieldPathControl([(1, 1), (2, 1), (1, 1), (2, 1)], None, 0, 0, 0)
        with patch.object(control, "position", return_value=(1, 1)) as position:
            control.update(0)
            control.update(1)
            self.assertEqual(control.index, 0)
            position.return_value = (2, 1)
            control.update(2)
            self.assertEqual(control.index, 1)
            position.return_value = (1, 1)
            control.update(3)
            self.assertEqual(control.index, 2)

    def test_requires_adjacent_positions(self):
        with self.assertRaises(ValueError):
            FieldPathControl([(0, 0), (2, 0)], None, 0, 0, 0)

    def test_moves_retries_and_settles(self):
        control = FieldPathControl([(1, 2), (2, 2), (2, 1)], None, 0, 0, 10)
        with patch.object(control, "position", return_value=(1, 2)) as position:
            self.assertIsNone(control.update(9))
            self.assertEqual(control.update(10), ["RIGHT", "B"])
            control.stalled = 64
            self.assertEqual(control.update(11), ["A"])
            self.assertEqual(control.update(12), ["RIGHT", "B"])
            position.return_value = (2, 2)
            self.assertEqual(control.update(13), ["UP", "B"])
            position.return_value = (2, 1)
            for frame in range(14, 135):
                self.assertEqual(control.update(frame), [])
            self.assertTrue(control.done)

    def test_off_path_is_reported(self):
        control = FieldPathControl([(1, 2), (2, 2)], None, 0, 0, 0)
        with patch.object(control, "position", return_value=(9, 9)):
            with self.assertRaises(ValueError):
                control.update(0)


if __name__ == "__main__":
    unittest.main()
