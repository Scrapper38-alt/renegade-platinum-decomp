"""Erzeugt Eingaben vom frischen Zimmer-Spielstand bis zur Speicherung nach dem Rivalenkampf.

Start mit dem jeweils eigenen, in Zweiblatt 2F gespeicherten Spielstand.
Die Framezahlen gelten für melonDS DS 1.4.0 mit absoluter Startzeit
(Jahr 2004) und deaktiviertem Thread-Renderer. Es werden nur Tasten gedrückt.
"""
import argparse
import json
from pathlib import Path


def button(start, end, key):
    return {"start": start, "end": end, "buttons": [key]}


def pulses(start, stop, step=90, width=8):
    return [button(i, i + width, "A") for i in range(start, stop, step)]


def stages():
    return [
        ("Zimmer und Rivalen-Gespräch", 10000, [
            *pulses(4800, 6481, 120, 8), button(7000, 7070, "RIGHT"),
            button(7120, 7170, "UP"), *pulses(7300, 9461, 90, 8),
            button(9600, 9700, "RIGHT"), button(9750, 9800, "UP"),
        ]),
        ("Treppe zum Erdgeschoss", 500, [button(20, 52, "LEFT"), button(85, 130, "UP"), button(160, 200, "RIGHT")]),
        ("Weg im Elternhaus", 450, [button(20, 120, "DOWN"), button(155, 220, "LEFT"), button(255, 285, "DOWN")]),
        ("Gespräch mit Mutter", 1600, [*pulses(20, 1461, 90, 8)]),
        ("Gespräch schließen", 150, [button(20, 28, "A")]),
        ("Weg im Elternhaus", 450, [button(20, 120, "DOWN"), button(155, 220, "LEFT"), button(255, 285, "DOWN")]),
        ("Haustür", 300, [button(20, 38, "UP"), button(65, 98, "LEFT"), button(125, 160, "DOWN")]),
        ("Weg durch Zweiblatt", 450, [button(20, 132, "LEFT"), button(165, 325, "UP")]),
        ("Rivale an der Haustür", 200, [button(20, 85, "LEFT")]),
        ("Rivalen-Szene", 3000, [*pulses(20, 2991, 90, 8)]),
        ("Rivalenhaus betreten", 200, [button(20, 55, "UP")]),
        ("Weg zur Treppe im Rivalenhaus", 450, [button(20, 68, "LEFT"), button(100, 210, "UP"), button(240, 290, "LEFT")]),
        ("Treppe zum Rivalen", 300, [button(20, 38, "RIGHT"), button(65, 100, "UP"), button(130, 165, "RIGHT")]),
        ("Gespräch im Rivalenzimmer", 2500, [*pulses(20, 2361, 90, 8)]),
        ("Zurück ins Erdgeschoss", 200, [button(20, 38, "UP"), button(65, 105, "LEFT")]),
        ("Rivalenhaus verlassen", 400, [button(20, 120, "DOWN"), button(155, 220, "RIGHT"), button(250, 285, "DOWN")]),
        ("Weg Richtung Route 201", 650, [button(20, 116, "RIGHT"), button(155, 555, "UP")]),
        ("Gespräch mit Rivale", 2650, [*pulses(20, 1911, 90, 8), button(2050, 2550, "UP")]),
        ("Übergang zur Professor-Szene", 2000, [*pulses(20, 1281, 90, 8), button(1350, 1800, "UP")]),
        ("Professor-Szene", 4000, [*pulses(20, 3891, 90, 8)]),
        ("Professor-Szene", 4000, [*pulses(20, 3891, 90, 8)]),
        ("Professor-Szene", 4000, [*pulses(20, 3891, 90, 8)]),
        ("Professor-Szene", 4000, [*pulses(20, 3891, 90, 8)]),
        ("Aktenkoffer und Starterwahl", 5000, [button(20, 36, "LEFT"), button(65, 73, "A"), *pulses(450, 4951, 60, 5)]),
        ("Rivalenkampf und Rückweg", 12000, [*pulses(10, 11951, 60, 5)]),
        ("Gespräch mit Mutter nach dem Kampf", 3300, [
            *pulses(10, 3000, 60, 5), button(3100, 3110, "X"),
        ]),
        ("Gespräch abschließen", 5300, [
            *pulses(10, 5000, 24, 5), button(5100, 5110, "X"),
        ]),
        ("Letzte Nachricht schließen", 800, [
            button(i, i + 8, "B") for i in range(10, 800, 30)
        ]),
        ("Menü öffnen", 200, [button(20, 30, "X")]),
        ("Speichern auswählen", 300, [
            button(20, 26, "DOWN"), button(45, 51, "DOWN"),
            button(70, 76, "DOWN"), button(100, 106, "A"),
        ]),
        ("Speichern bestätigen", 1100, [
            button(20, 26, "A"), button(180, 186, "A"),
            button(500, 506, "A"), button(900, 906, "B"),
        ]),
    ]


def inputs():
    result = []
    offset = 0
    milestones = []
    for name, duration, events in stages():
        for event in events:
            if not 0 <= event["start"] < event["end"] <= duration:
                raise ValueError(f"Ungültige Eingabe in {name}")
            result.append({**event, "start": offset + event["start"],
                           "end": offset + event["end"]})
        offset += duration
        milestones.append((name, offset))
    return result, milestones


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
