import unittest

from make_header_template import EXTENDED_HEADER, make_template


class HeaderTemplateTests(unittest.TestCase):
    def test_only_extended_header_changes(self):
        source = bytes(range(256)) * 4
        result = make_template(source)
        self.assertEqual(result[:0x180], source[:0x180])
        self.assertEqual(result[0x180:0x200], EXTENDED_HEADER)
        self.assertEqual(result[0x200:], source[0x200:])

    def test_rejects_truncated_template(self):
        with self.assertRaises(ValueError):
            make_template(bytes(0x1ff))


if __name__ == "__main__":
    unittest.main()
