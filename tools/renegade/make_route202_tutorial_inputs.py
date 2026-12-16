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


def save_inputs():
    """Öffnet nach der Vorführung das Menü und bestätigt das Speichern."""
    events = inputs()
    events.append({"start": 15500, "end": 15506, "buttons": ["X"]})
    events.extend({"start": f, "end": f + 6, "buttons": ["DOWN"]}
                  for f in (15700, 15800, 15900, 16000))
    events.extend({"start": f, "end": f + 6, "buttons": ["A"]}
                  for f in range(16200, 19500, 200))
    return events


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("--save-after", action="store_true")
    args = parser.parse_args()
    args.output.write_text(json.dumps(save_inputs() if args.save_after else inputs(), indent=2) + "\n")


if __name__ == "__main__":
    main()
