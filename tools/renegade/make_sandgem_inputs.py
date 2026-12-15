"""Eingaben vom ersten Starter-Spielstand bis zur Begegnung mit Dawn in Sandgem.

Die Eingaben verwenden nur Tasten. Zufallsbegegnungen können den Ablauf ändern.
Für melonDS DS 1.4.0 mit absoluter Startzeit (Jahr 2004) und deaktiviertem
Thread-Renderer. Start ist der mit make_first_starter_inputs.py erzeugte Save.
"""
import argparse
import json
from pathlib import Path


def button(start, end, *keys):
    return {"start": start, "end": end, "buttons": list(keys)}


def presses(start, stop, step, key):
    return [button(i, i + 8, key) for i in range(start, stop, step)]


def stages():
    return [
        ("Spielstand laden", 7500, [*presses(4800, 6961, 90, "A")]),
        ("Gespräch im Elternhaus beenden", 3000, [*presses(10, 2971, 40, "B")]),
        ("Haus verlassen", 250, [button(20, 68, "DOWN")]),
        ("Weg zur Route 201", 800, [button(20, 100, "LEFT"), button(135, 700, "UP")]),
        ("Rivalen folgen", 2350, [*presses(10, 1971, 40, "B"), button(2050, 2250, "UP", "B")]),
        ("Weg zum Verity-See", 600, [button(20, 132, "LEFT"), button(165, 181, "DOWN"), button(210, 530, "LEFT", "B")]),
        ("See-Eingang", 300, [button(20, 145, "UP", "B")]),
        ("Gespräch am See", 3400, [*presses(10, 2971, 40, "B"), button(3050, 3250, "UP", "B")]),
        ("See-Handlung", 2350, [*presses(10, 1971, 40, "B"), button(2050, 2250, "UP", "B")]),
        ("See verlassen", 250, [button(20, 120, "DOWN", "B")]),
        ("Kartenwechsel abwarten", 300, []),
        ("Route 201 nach Osten", 900, [button(20, 100, "DOWN", "B"), button(135, 835, "RIGHT", "B")]),
        ("Weg am Hügel", 450, [button(20, 36, "LEFT", "B"), button(65, 105, "UP", "B"), button(135, 335, "RIGHT", "B")]),
        ("Zurück zum Übergang", 620, [button(20, 132, "LEFT", "B"), button(165, 213, "UP", "B"), button(245, 545, "RIGHT", "B")]),
        ("Weg nach Sandgem", 400, [button(20, 44, "UP", "B"), button(75, 315, "RIGHT", "B")]),
        ("Ankunft bei Dawn", 720, [button(20, 68, "DOWN", "B"), button(100, 228, "LEFT", "B"), button(260, 340, "UP", "B"), button(370, 650, "RIGHT", "B")]),
    ]


def inputs():
    events = []
    offset = 0
    milestones = []
    for name, duration, stage in stages():
        for event in stage:
            if not 0 <= event["start"] < event["end"] <= duration:
                raise ValueError(f"Ungültige Eingabe in {name}")
            events.append({**event, "start": offset + event["start"],
                           "end": offset + event["end"]})
        offset += duration
        milestones.append((name, offset))
    return events, milestones


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    events, milestones = inputs()
    args.output.write_text(json.dumps(events, indent=2) + "\n")
    for name, frame in milestones:
        print(f"{frame}: {name}")


if __name__ == "__main__":
    main()
