#!/usr/bin/env python3
"""Erzeugt Eingaben vom ersten Rivalen-Speicherstand bis zum Forschungslabor.

Für melonDS DS 1.4.0 mit absoluter Uhrzeit (Jahr 2004), deaktiviertem
Thread-Renderer und der Fluchthilfe des Runners. Zufallszustände können den
Weg verändern. Die Eingaben schreiben keine Werte in den Spielspeicher.
"""

import argparse
import json
from pathlib import Path

from make_sandgem_inputs import inputs as sandgem_inputs


def inputs():
    events, milestones = sandgem_inputs()
    offset = milestones[-1][1]

    def press(start, end, key, run=False):
        events.append({"start": offset + start, "end": offset + end,
                       "buttons": [key, "B"] if run else [key]})

    # Zur Nordseite der Baumreihe und anschließend nach Osten.
    for start, end, key in ((10, 130, "UP"), (150, 270, "RIGHT"),
                            (290, 410, "UP")):
        press(start, end, key, True)
    offset += 450
    press(10, 310, "RIGHT", True)
    offset += 350
    # Den Übergang entlanggehen und dabei die freie Passage nach Sandgem nehmen.
    for i in range(25):
        start = 10 + i * 32
        press(start, start + 12, "DOWN", True)
        press(start + 16, start + 28, "RIGHT", True)
    offset += 820
    for start in range(10, 5000, 90):
        press(start, start + 6, "A")
    offset += 5000
    for start in range(10, 12000, 60):
        press(start, start + 6, "A")
    return events, offset + 12000


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    events, frames = inputs()
    args.output.write_text(json.dumps(events, indent=2) + "\n")
    print(f"Geplante Frames: {frames}")


if __name__ == "__main__":
    main()
