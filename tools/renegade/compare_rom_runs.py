#!/usr/bin/env python3
"""Run two DS ROMs with identical inputs and compare sampled video and SRAM."""

import argparse
import json
from pathlib import Path
import subprocess
import sys

from compare_runtime_frames import compare, pixel_difference


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("core", type=Path)
    parser.add_argument("first", type=Path)
    parser.add_argument("second", type=Path)
    parser.add_argument("output", type=Path, help="New directory for both runs")
    parser.add_argument("--frames", type=int, required=True)
    parser.add_argument("--inputs", type=Path, required=True)
    parser.add_argument("--save", type=Path)
    parser.add_argument("--snapshots", help="Comma-separated frame numbers")
    parser.add_argument("--option", action="append", default=[])
    args = parser.parse_args()
    if args.frames < 1:
        parser.error("--frames must be positive")
    args.output.mkdir(parents=True, exist_ok=False)
    runs = []
    for label, rom in (("first", args.first), ("second", args.second)):
        directory = args.output / label
        command = [sys.executable, str(Path(__file__).with_name("run_libretro.py")),
                   str(args.core.resolve()), str(rom.resolve()), "--frames", str(args.frames),
                   "--inputs", str(args.inputs.resolve()), "--output", str(directory.resolve())]
        if args.save:
            command.extend(["--save", str(args.save.resolve())])
        if args.snapshots:
            command.extend(["--snapshots", args.snapshots])
        for option in args.option:
            command.extend(["--option", option])
        with (args.output / f"{label}.log").open("w") as log:
            subprocess.run(command, stdout=log, stderr=subprocess.STDOUT, check=True)
        runs.append(json.loads((directory / "run.json").read_text()))

    result = compare(*runs)
    result["pixel_differences"] = {
        frame: pixel_difference(args.output / "first" / f"frame-{int(frame):06}.ppm",
                                args.output / "second" / f"frame-{int(frame):06}.ppm")
        for frame in result["different"]
    }
    saves = [(args.output / label / "cartridge.sav").read_bytes() for label in ("first", "second")]
    result["sram_equal"] = saves[0] == saves[1]
    result["shutdown"] = [run["shutdown"] for run in runs]
    result["scope"] = "Sampled video and raw SRAM only. Differences require interpretation."
    (args.output / "comparison.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))
    return int(bool(result["different"] or result["missing_from_first"] or result["missing_from_second"]
                    or not result["sram_equal"] or any(result["shutdown"])))


if __name__ == "__main__":
    raise SystemExit(main())
