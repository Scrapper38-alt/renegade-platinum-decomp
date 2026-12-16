#!/usr/bin/env python3
"""Vom erspielten Paket-Spielstand bis nach der Fangvorführung laufen."""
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
from plan_parcel_route202 import plan, training_path
from replay_sandgem_parcel import press

ROUTE_STATE = 16519 - 16384


def exit_inputs():
    return [press(f, f + 8, "A") for f in range(4800, 6961, 90)] + [press(7520, 7568, "DOWN", "B")]


def tutorial_inputs():
    return ([press(20, 44, "LEFT")] + [press(f, f + 6, "A") for f in range(120, 11500, 100)]
            + [press(12000, 12006, "X")]
            + [press(f, f + 6, "DOWN") for f in (12200, 12300, 12400, 12500)]
            + [press(f, f + 6, "A") for f in range(12700, 16000, 200)])


def verify_save(data):
    flags = check_block(active_block(data, 0))
    contents = inspect_contents(data)
    blocks = inspect_blocks(data)
    return {
        "route_202": flags["route_202"],
        "parcel": flags["parcel_received"],
        "pokedex": flags["pokedex_received"],
        "tutorial_completed": contents["variables"][ROUTE_STATE] == 1,
        "poke_balls": sum(q for pocket in contents["bag"] for item, q in pocket if item == 4) == 30,
        "checksums": {b["block_id"] for b in blocks} == {0, 1} and all(b["crc_valid"] for b in blocks),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("core", "rom", "build", "parcel_save", "output_save"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--field-pointer", type=lambda s: int(s, 0), default=0x021c047c)
    parser.add_argument("--training-steps", type=int, default=25)
    parser.add_argument("--training-frames", type=int, default=20000)
    parser.add_argument("--training-move-slot", type=int, choices=range(4), default=2)
    args = parser.parse_args()
    if args.training_steps < 0 or args.training_frames < 1:
        parser.error("Ungültige Trainingsdauer")
    root = Path(__file__).resolve().parents[2]
    runner = Path(__file__).with_name("run_libretro.py").resolve()
    route = plan(root, args.build)
    training = training_path(root, args.build, args.training_steps)
    phases = [
        ("exit", 8200, exit_inputs(), None, None),
        ("walk", 16000, [], route, 2),
        ("training", args.training_frames, [], training, args.training_move_slot),
        ("tutorial", 16200, tutorial_inputs(), None, 3),
    ]
    with tempfile.TemporaryDirectory(dir=args.output_save.resolve().parent) as temp:
        directory = Path(temp)
        previous = None
        for name, frames, inputs, path, slot in phases:
            state = directory / (name + ".state")
            input_file = directory / (name + ".json")
            input_file.write_text(json.dumps(inputs))
            out = directory / name
            command = [sys.executable, str(runner), str(args.core.resolve()), str(args.rom.resolve()),
                       "--frames", str(frames), "--inputs", str(input_file), "--output", str(out),
                       "--state-out", str(state), "--snapshots", str(frames),
                       "--option", "melonds_start_time_mode=absolute",
                       "--option", "melonds_start_time_absolute_year=2004",
                       "--option", "melonds_threaded_renderer=disabled"]
            command += ["--state-in", str(previous)] if previous else ["--save", str(args.parcel_save.resolve())]
            if path:
                path_file = directory / (name + "-path.json")
                path_file.write_text(json.dumps(path))
                command += ["--field-path", str(path_file), "--field-pointer", hex(args.field_pointer),
                            "--field-battle-assist"]
            if slot is not None:
                command += ["--battle-command-fight", "--battle-move-slot", str(slot)]
            result = subprocess.run(command, capture_output=True, text=True)
            if result.returncode:
                raise SystemExit(f"{name}: {result.stderr[-1500:]}")
            if path and not json.loads((out / "run.json").read_text())["field_path_complete"]:
                raise SystemExit(f"{name}: Feldweg nicht abgeschlossen")
            if previous:
                previous.unlink()
            previous = state
        save = out / "cartridge.sav"
        checks = verify_save(save.read_bytes())
        print(json.dumps(checks, indent=2))
        if not all(checks.values()):
            raise SystemExit("Fangvorführung konnte nicht bestätigt werden")
        shutil.copyfile(save, args.output_save)


if __name__ == "__main__":
    main()
