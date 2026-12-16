#!/usr/bin/env python3
"""Erzeugt Eingaben vom gespeicherten Labor bis zur Route 202.

Start ist ein Spielstand nach dem Pokédex-Erhalt im Labor. Die Eingaben
gelten für melonDS DS 1.4.0 mit absoluter Startzeit im Jahr 2004 und
deaktiviertem Thread-Renderer. Es werden nur Tasten gedrückt.
"""
import argparse
import json
from pathlib import Path


def inputs():
    events = [{"start": x, "end": x + 8, "buttons": ["A"]}
              for x in range(4800, 6961, 90)]
    events.append({"start": 7520, "end": 7640, "buttons": ["DOWN", "B"]})
    events.extend({"start": x, "end": x + 6, "buttons": ["A"]}
                  for x in range(8000, 11000, 60))
    events.extend({"start": 11000 + x, "end": 11005 + x, "buttons": ["B"]}
                  for x in range(10, 9000, 30))
    for offset, start, end, keys in (
        (20000, 10, 42, ["LEFT", "B"]),
        (20000, 65, 210, ["UP", "B"]),
        (20250, 10, 190, ["UP", "B"]),
        (20470, 10, 42, ["RIGHT", "B"]),
        (20470, 65, 240, ["UP", "B"]),
    ):
        events.append({"start": offset + start, "end": offset + end, "buttons": keys})
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    args.output.write_text(json.dumps(inputs(), indent=2) + "\n")


if __name__ == "__main__":
    main()
