#!/usr/bin/env python3
"""Check Renegade build settings and declared Ninja inputs."""
import argparse
import json
from pathlib import Path
import shlex
import subprocess

ROM_SUFFIXES = {".nds", ".dsi", ".xdelta", ".bps", ".ips", ".ups"}
RENEGADE_OPTIONS = {"revision": "0", "renegade_header": True, "renegade_archive_headers": True}


def check_options(rows):
    options = {row["name"]: row["value"] for row in rows}
    return [f"{name}={options.get(name)!r}, expected {value!r}"
            for name, value in RENEGADE_OPTIONS.items()
            if type(options.get(name)) is not type(value) or options[name] != value]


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
    options_path = args.build / "meson-info/intro-buildoptions.json"
    if not options_path.is_file():
        parser.error(f"Missing Meson build options: {options_path}")
    errors = check_options(json.loads(options_path.read_text()))
    if errors:
        parser.error("Build is not configured for Renegade: " + "; ".join(errors))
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
