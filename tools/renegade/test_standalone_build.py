import unittest

from check_standalone_build import check_options, forbidden_input, graph_inputs


class StandaloneBuildTests(unittest.TestCase):
    def test_renegade_options(self):
        options = [{"name": "revision", "value": "0"},
                   {"name": "renegade_header", "value": True},
                   {"name": "renegade_archive_headers", "value": True}]
        self.assertEqual(check_options(options), [])
        self.assertEqual(len(check_options(options[:1])), 2)
        options[0]["value"] = "1"
        self.assertEqual(len(check_options(options)), 1)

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
