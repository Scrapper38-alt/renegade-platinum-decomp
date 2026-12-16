import unittest

from verify_trainer_graphics import compare, member_names


class TrainerGraphicsTests(unittest.TestCase):
    def test_header_names_and_aliases(self):
        names = member_names("#define front_NCGR 0\n#define alias 0\n#define cell 2\n")
        self.assertEqual(names, {0: ["front_NCGR", "alias"], 2: ["cell"]})

    def test_reports_changed_and_missing_members(self):
        result = compare([b"a", b"b", b"c"], [b"a", b"x"], {1: ["palette"]})
        self.assertEqual(result["matching"], 1)
        self.assertEqual(result["differences"][0]["names"], ["palette"])
        self.assertIsNone(result["differences"][1]["build_size"])

    def test_extra_build_member(self):
        result = compare([b"a"], [b"a", b""], {})
        self.assertEqual(result["matching"], 1)
        self.assertIsNone(result["differences"][0]["reference_size"])


if __name__ == "__main__":
    unittest.main()
