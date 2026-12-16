#!/usr/bin/env python3
"""Convert the target male player trainer graphics to editable source assets."""

import argparse
from pathlib import Path
import shutil
import subprocess
from tempfile import TemporaryDirectory

from import_encounters import narc_members


TARGET_MEMBERS = (
    (475, "front.NCGR", 3248),
    (476, "front.NCLR", 552),
    (477, "front_cell.NCER", 151),
)


def convert(archive, nitrogfx, destination):
    members = narc_members(archive.read_bytes())
    with TemporaryDirectory() as directory:
        root = Path(directory)
        for index, name, size in TARGET_MEMBERS:
            if index >= len(members) or len(members[index]) != size:
                raise ValueError(f"Unexpected trainer graphics member {index}")
            (root / name).write_bytes(members[index])

        def run(*args):
            subprocess.run([str(nitrogfx), *map(str, args)], check=True)

        run(root / "front.NCGR", root / "front.png", "-palette", root / "front.NCLR", "-width", "10", "-object")
        run(root / "front.NCLR", root / "front.pal")
        run(root / "front_cell.NCER", root / "front_cell.json")
        run(root / "front.png", root / "check.NCGR", "-version101", "-vram",
            "-mapping1d", "-mappingtype", "64", "-sizeadjust", "4")
        run(root / "front.pal", root / "check.NCLR", "-bitdepth", "4")
        run(root / "front_cell.json", root / "check.NCER")
        for index, extension in ((475, "NCGR"), (476, "NCLR"), (477, "NCER")):
            if (root / f"check.{extension}").read_bytes() != members[index]:
                raise ValueError(f"Round-trip mismatch for {extension}")
        destination.mkdir(parents=True, exist_ok=True)
        for name in ("front.png", "front.pal", "front_cell.json"):
            shutil.copyfile(root / name, destination / name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path, help="target trfgra.narc")
    parser.add_argument("--nitrogfx", type=Path, required=True, help="built nitrogfx executable")
    parser.add_argument("--root", type=Path, default=Path.cwd(), help="repository source root")
    args = parser.parse_args()
    convert(args.target, args.nitrogfx.resolve(), args.root / "res/trainers/classes/dp_player_male")


if __name__ == "__main__":
    main()
