#!/usr/bin/env python3
"""Generate diagnostic inputs from the Route 202 post-battle save to Jubilife."""

import argparse
import json
from pathlib import Path


def jubilife_inputs():
    events = []

    def press(frame, button, duration=6):
        events.append({"start": frame, "end": frame + duration, "buttons": [button]})

    # Continue the saved game, then use a Repel from the bag.
    for frame in range(4800, 6600, 120):
        press(frame, "A")
    for frame, button in ((7000, "X"), (7100, "DOWN"), (7200, "DOWN"),
                          (7300, "A"), (7500, "A"), (7700, "A"),
                          (7900, "A"), (8100, "B"), (8250, "B")):
        press(frame, button)
    for frame, button, duration in ((9000, "LEFT", 160), (9300, "UP", 160),
                                    (9600, "LEFT", 200), (10050, "LEFT", 40),
                                    (10200, "UP", 200), (10550, "LEFT", 200),
                                    (11020, "RIGHT", 100), (11150, "UP", 150),
                                    (11330, "RIGHT", 220)):
        press(frame, button, duration)
    # Advance the first-arrival scene and open the save menu.
    for frame in range(11600, 23100, 100):
        press(frame, "A")
    for frame, button in ((23200, "X"), (23350, "DOWN"), (23450, "DOWN")):
        press(frame, button)
    for frame in (23600, 23800, 24000, 24200, 24400, 24600):
        press(frame, "A")
    return events


def resave_inputs():
    """Load a Jubilife save and confirm overwriting it without moving."""
    events = [{"start": f, "end": f + 6, "buttons": ["A"]}
              for f in range(4800, 6600, 120)]
    events.append({"start": 7000, "end": 7006, "buttons": ["X"]})
    for frame in (7100, 7200, 7300, 7400):
        events.append({"start": frame, "end": frame + 6, "buttons": ["DOWN"]})
    for frame in (7600, 7800, 8000, 8200, 8400):
        events.append({"start": frame, "end": frame + 6, "buttons": ["A"]})
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, help="New input JSON file")
    parser.add_argument("--resave", action="store_true", help="Load and resave in Jubilife")
    args = parser.parse_args()
    with args.output.open("x") as output:
        json.dump(resave_inputs() if args.resave else jubilife_inputs(), output)
        output.write("\n")


if __name__ == "__main__":
    main()
