#!/usr/bin/env python3
"""Erzeugt Eingaben für die Fangvorführung aus dem dokumentierten Route-202-Spielstand."""
import argparse
import json
from pathlib import Path


def inputs():
    events = [{"start": x, "end": x + 6, "buttons": ["A"]}
              for x in range(4800, 6481, 120)]
    events.extend([
        {"start": 7000, "end": 7280, "buttons": ["DOWN", "B"]},
        {"start": 7360, "end": 7470, "buttons": ["LEFT", "B"]},
    ])
    events.extend({"start": x, "end": x + 6, "buttons": ["A"]}
                  for x in range(7800, 15000, 100))
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    args.output.write_text(json.dumps(inputs(), indent=2) + "\n")


if __name__ == "__main__":
    main()
