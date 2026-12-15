import unittest

from compare_battle_traces import compare, rng_steps


class BattleTraceTests(unittest.TestCase):
    def test_equal_and_empty(self):
        samples = [(0, 1), (1, 2)]
        result = compare(samples, samples)
        self.assertEqual(result["equal_samples"], 2)
        self.assertEqual(result["unresolved"], [])
        self.assertEqual(compare([], [])["left_samples"], 0)

    def test_intermediate_rng_states_are_only_candidates(self):
        first = 0x31fa820f
        states = [first]
        for _ in range(6):
            states.append((states[-1] * 0x41c64e6d + 0x6073) & 0xffffffff)
        self.assertIn(states[-1], rng_steps(first))
        result = compare([(5, first), (5, states[2]), (5, states[6])],
                         [(5, first), (5, states[3]), (5, states[6])])
        self.assertEqual(len(result["sampling_candidates"]), 1)
        self.assertEqual(result["unresolved"], [])

    def test_unrelated_state_or_turn_is_unresolved(self):
        result = compare([(0, 1), (0, 2), (1, 3)],
                         [(0, 1), (0, 4), (1, 3)])
        self.assertEqual(len(result["unresolved"]), 1)


if __name__ == "__main__":
    unittest.main()
