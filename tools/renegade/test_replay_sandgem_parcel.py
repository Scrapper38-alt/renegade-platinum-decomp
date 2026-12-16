import unittest

from replay_sandgem_parcel import home_path, stages


class ParcelReplayTests(unittest.TestCase):
    def test_home_path_is_adjacent_and_ends_at_door(self):
        path = home_path()
        self.assertEqual(path[0], (187, 844))
        self.assertEqual(path[-1], (116, 886))
        self.assertTrue(all(abs(x - a) + abs(z - b) == 1
                            for (x, z), (a, b) in zip(path, path[1:])))

    def test_inputs_fit_stages(self):
        for name, frames, events, _ in stages():
            for event in events:
                self.assertTrue(0 <= event["start"] < event["end"] <= frames, name)


if __name__ == "__main__":
    unittest.main()
