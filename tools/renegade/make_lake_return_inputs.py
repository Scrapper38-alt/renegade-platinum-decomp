#!/usr/bin/env python3
"""Print the frame inputs for the Verity Lake return comparison."""

import json
from pathlib import Path


def make_inputs():
    inputs = json.loads(Path(__file__).with_name("lake_verity_inputs.json").read_text())
    inputs.extend({"start": i, "end": i + 6, "buttons": ["A"]}
                  for i in range(12000, 18000, 50))
    inputs.append({"start": 18000, "end": 18600, "buttons": ["DOWN", "B"]})
    for start, end, buttons in ((0, 1400, ["RIGHT", "B"]),
                                (1400, 1650, ["UP", "B"]),
                                (1650, 2150, ["RIGHT", "B"])):
        inputs.append({"start": start + 18800, "end": end + 18800, "buttons": buttons})
    for start, end, buttons in ((0, 32, ["LEFT", "B"]), (48, 72, ["DOWN", "B"]),
                                (88, 112, ["LEFT", "B"]), (128, 184, ["UP", "B"]),
                                (200, 312, ["RIGHT", "B"])):
        inputs.append({"start": start + 21000, "end": end + 21000, "buttons": buttons})
    inputs.extend({"start": i, "end": i + 5, "buttons": ["A"]}
                  for i in range(21400, 24500, 40))
    return inputs


if __name__ == "__main__":
    print(json.dumps(make_inputs()))
