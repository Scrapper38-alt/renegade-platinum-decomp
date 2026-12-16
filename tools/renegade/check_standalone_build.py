#!/usr/bin/env python3
"""Check Renegade build settings and declared Ninja inputs."""
import argparse
import hashlib
import json
from pathlib import Path
import shlex
import struct
import subprocess

ROM_SUFFIXES = {".nds", ".dsi", ".xdelta", ".bps", ".ips", ".ups"}
DS_LOGO_PREFIX = bytes.fromhex("24ffae51699aa2213d84820a84e409ad")
PATCH_HEADERS = (b"PATCH", b"BPS1", b"UPS1", bytes.fromhex("d6c3c4"))
# Unchanged upstream download data, also copied into the game's NitroFS.
UPSTREAM_DOWNLOAD_HASHES = {
    "8c02d5557051ea41f7a5402ff4dadf6cc9b2cea4e0417dbf35c00ba03b45120d",
    "423741a42eb490dd80a0fe2c6a91855d62863b6db1ec3a6a390ce7b88248f3b0",
}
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


def reference_content(path):
    """Recognize ROM and patch headers even when the file has been renamed."""
    with path.open("rb") as source:
        header = source.read(0x160)
    if header.startswith(PATCH_HEADERS):
        return True
    if (header[0xc0:0xc0 + len(DS_LOGO_PREFIX)] != DS_LOGO_PREFIX
            or len(header) < 0x30 or path.stat().st_size < 0x4000
            or struct.unpack_from("<I", header, 0x2c)[0] == 0):
        return False
    return hashlib.sha256(path.read_bytes()).hexdigest() not in UPSTREAM_DOWNLOAD_HASHES


def rejected_input(path, build):
    resolved = (build / path).resolve()
    return (forbidden_input(path) or forbidden_input(resolved)
            or reference_content(resolved))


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
    rejected = [path for path in inputs if rejected_input(path, args.build)]
    print(f"{len(inputs)} graph inputs checked, {len(rejected)} prohibited ROM or patch inputs")
    for path in rejected:
        print(path)
    return int(bool(rejected))


if __name__ == "__main__":
    raise SystemExit(main())
