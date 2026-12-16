#!/usr/bin/env python3
"""Replay the parcel detour from a saved Sandgem laboratory scene.

Requires melonDS DS 1.4.0, the documented absolute clock and a matching
FieldSystem pointer. Only button inputs and read-only field coordinates are
used. The starting save must reproduce the laboratory scene used in the test.
"""
import argparse
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

from check_route202_prerequisites import check_block
from check_save_blocks import inspect_blocks
from compare_save_contents import active_block, inspect_contents
from make_sandgem_town_inputs import inputs as town_inputs


def home_path():
    # Collision-data route from Sandgem's east side to the player's door.
    x, z = 187, 844
    path = [(x, z)]
    for dx, dz, count in ((-1, 0, 38), (0, 1, 1), (-1, 0, 3),
                           (0, 1, 7), (-1, 0, 33), (0, 1, 34), (1, 0, 3)):
        for _ in range(count):
            x, z = x + dx, z + dz
            path.append((x, z))
    return path


def press(start, end, *buttons):
    return {"start": start, "end": end, "buttons": list(buttons)}


def repeat(key, start, stop, step):
    return [press(f, f + 5, key) for f in range(start, stop, step)]


def stages():
    town = [event for event in town_inputs() if event["end"] <= 11000]
    return [
        ("laboratory", 11000, town, False),
        ("finish_guide", 4200, repeat("B", 10, 4000, 40), False),
        ("walk_home", 7500, [], True),
        ("enter_house", 3300, [press(20, 68, "UP", "B")] + repeat("B", 250, 3000, 40), False),
        ("approach_mother", 4200, [press(20, 36, "UP"), press(70, 80, "A")] + repeat("B", 120, 4000, 40), False),
        ("speak_to_mother", 4200, [press(20, 30, "UP"), press(55, 59, "RIGHT"), press(70, 78, "A")] + repeat("B", 120, 4000, 40), False),
        ("advance_scene", 3600, repeat("A", 10, 3000, 60), False),
        ("finish_scene", 1000, repeat("A", 10, 700, 60), False),
        ("save", 4200, [press(20, 26, "X")] + [press(f, f + 6, "DOWN") for f in (220, 320, 420, 520)] + [press(f, f + 6, "A") for f in range(720, 4000, 160)], False),
    ]


def verify_save(data):
    block = active_block(data, 0)
    checks = check_block(block)
    contents = inspect_contents(data)
    checks["parcel_item"] = any(item == 459 and quantity > 0
                                for pocket in contents["bag"] for item, quantity in pocket)
    blocks = inspect_blocks(data)
    checks["checksums"] = ({b["block_id"] for b in blocks} == {0, 1}
                           and all(b["crc_valid"] for b in blocks))
    # This replay finishes at home, before walking back to Route 202.
    checks.pop("route_202")
    return checks


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("core", "rom", "lab_save", "output_save"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--field-pointer", type=lambda s: int(s, 0), default=0x021c047c)
    args = parser.parse_args()
    runner = Path(__file__).with_name("run_libretro.py").resolve()
    with tempfile.TemporaryDirectory(dir=args.output_save.resolve().parent) as temp:
        root = Path(temp)
        path_file = root / "path.json"
        path_file.write_text(json.dumps(home_path()))
        previous = None
        for index, (name, frames, events, walk) in enumerate(stages()):
            state = root / f"{index}.state"
            inputs = root / f"{index}.json"
            inputs.write_text(json.dumps(events))
            out = root / name
            command = [sys.executable, str(runner), str(args.core.resolve()), str(args.rom.resolve()),
                       "--frames", str(frames), "--inputs", str(inputs), "--output", str(out),
                       "--state-out", str(state), "--snapshots", str(frames),
                       "--option", "melonds_start_time_mode=absolute",
                       "--option", "melonds_start_time_absolute_year=2004",
                       "--option", "melonds_threaded_renderer=disabled"]
            command += ["--state-in", str(previous)] if previous else ["--save", str(args.lab_save.resolve())]
            if walk:
                command += ["--field-path", str(path_file), "--field-pointer", hex(args.field_pointer),
                            "--field-battle-assist", "--battle-command-fight", "--battle-move-slot", "0"]
            with (root / f"{name}.log").open("w") as log:
                result = subprocess.run(command, stdout=log, stderr=subprocess.STDOUT)
            if result.returncode:
                raise SystemExit(f"Schritt {name} fehlgeschlagen. " + (root / f"{name}.log").read_text()[-1500:])
            if walk and not json.loads((out / "run.json").read_text())["field_path_complete"]:
                raise SystemExit("Der Weg zum Elternhaus wurde nicht vollständig durchlaufen.")
            if previous:
                previous.unlink()
            previous = state
        data = (out / "cartridge.sav").read_bytes()
        checks = verify_save(data)
        print(json.dumps(checks, indent=2))
        if not all(checks.values()):
            raise SystemExit("Paket-Spielstand konnte nicht bestätigt werden.")
        shutil.copyfile(out / "cartridge.sav", args.output_save)


if __name__ == "__main__":
    main()
