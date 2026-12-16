import unittest

from check_standalone_build import forbidden_input, graph_inputs


class StandaloneBuildTests(unittest.TestCase):
    def test_reference_inputs(self):
        for path in ("../base.NDS", "patch.bps", "baserom.bin",
                     "/tmp/reference-material/header.bin"):
            self.assertTrue(forbidden_input(path))
        for path in ("../src/pokemon.c", "platinum.us/header.sbin", "assets/data.narc"):
            self.assertFalse(forbidden_input(path))

    def test_ninja_paths(self):
        self.assertEqual(graph_inputs("'/tmp/with space.c'\n../src/a.c\n"),
                         ["/tmp/with space.c", "../src/a.c"])
        with self.assertRaises(ValueError):
            graph_inputs("")
        with self.assertRaises(ValueError):
            graph_inputs("unquoted path.c")


if __name__ == "__main__":
    unittest.main()
