import unittest

from make_sandgem_inputs import inputs, stages


class SandgemInputTests(unittest.TestCase):
    def test_schedule_is_within_stage_boundaries(self):
        events, milestones = inputs()
        self.assertEqual(milestones[-1][1], 24190)
        self.assertEqual(len(milestones), len(stages()))
        previous = 0
        for _, end in milestones:
            self.assertGreater(end, previous)
            previous = end
        for event in events:
            self.assertLessEqual(0, event["start"])
            self.assertLess(event["start"], event["end"])
            self.assertLessEqual(event["end"], milestones[-1][1])
            self.assertTrue(set(event["buttons"]) <= {"A", "B", "UP", "DOWN", "LEFT", "RIGHT"})

    def test_route_starts_after_lake_exit(self):
        _, milestones = inputs()
        self.assertEqual(milestones[10], ("Kartenwechsel abwarten", 21100))
        self.assertEqual(milestones[-1][0], "Ankunft bei Dawn")


if __name__ == "__main__":
    unittest.main()
