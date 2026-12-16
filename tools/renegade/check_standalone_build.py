#!/usr/bin/env python3
"""Check the Ninja dependency graph for ROM and patch inputs."""
import argparse
from pathlib import Path
import shlex
import subprocess

ROM_SUFFIXES = {".nds", ".dsi", ".xdelta", ".bps", ".ips", ".ups"}


def forbidden_input(path):
    path = Path(path)
    return (path.suffix.lower() in ROM_SUFFIXES
            or path.name.lower().startswith("baserom")
            or any(part.lower() in {"reference-material", "reference-roms"}
                   for part in path.parts))


def graph_inputs(output):
    paths = []
    for line in output.splitlines():
        fields = shlex.split(line)
        if len(fields) != 1:
            raise ValueError(f"Unexpected Ninja input line: {line!r}")
        paths.append(fields[0])
    if not paths:
        raise ValueError("Ninja returned no inputs")
    return paths


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build", type=Path)
    parser.add_argument("--ninja", default="ninja")
    parser.add_argument("--target", default="pokeplatinum.us.nds")
    args = parser.parse_args()
    output = subprocess.check_output(
        [args.ninja, "-t", "inputs", args.target], cwd=args.build, text=True)
    inputs = graph_inputs(output)
    rejected = [path for path in inputs if forbidden_input(path)]
    print(f"{len(inputs)} graph inputs checked, {len(rejected)} ROM or patch inputs")
    for path in rejected:
        print(path)
    return int(bool(rejected))


if __name__ == "__main__":
    raise SystemExit(main())
