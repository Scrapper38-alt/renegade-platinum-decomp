import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

import plan_route202_city_path as planner


class Route202PlannerTests(unittest.TestCase):
    def test_explicit_start_is_passed_to_planner(self):
        with TemporaryDirectory() as directory:
            output = Path(directory) / "path.json"
            argv = ["planner", "build", str(output), "--start", "185", "809"]
            with patch.object(sys, "argv", argv), patch.object(
                planner, "plan", return_value=[(185, 809), (184, 809)]
            ) as plan:
                planner.main()
            self.assertEqual(plan.call_args.args[1:], (Path("build"), (185, 809)))
            self.assertEqual(json.loads(output.read_text()), [[185, 809], [184, 809]])

    def test_start_outside_map_is_rejected(self):
        with patch.object(sys, "argv", ["planner", "build", "path.json", "--start", "-1", "809"]), \
                patch.object(planner, "plan") as plan:
            with self.assertRaises(SystemExit) as error:
                planner.main()
            self.assertEqual(error.exception.code, 2)
            plan.assert_not_called()


if __name__ == "__main__":
    unittest.main()
