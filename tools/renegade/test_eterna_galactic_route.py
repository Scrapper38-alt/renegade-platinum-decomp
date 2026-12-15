import unittest

from make_eterna_galactic_route import galactic_inputs


class GalacticRouteTests(unittest.TestCase):
    def test_inputs(self):
        events = galactic_inputs()
        self.assertTrue(all(a["end"] <= b["start"] for a, b in zip(events, events[1:])))
        self.assertEqual(next(e["start"] for e in events if e["buttons"] == ["X"]), 22000)


if __name__ == "__main__":
    unittest.main()
