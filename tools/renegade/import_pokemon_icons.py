#!/usr/bin/env python3
"""Import target Pokémon icon pixels into the native per-species PNG assets."""

from __future__ import annotations

import argparse
import json
import shutil
import subprocess
import tempfile
from pathlib import Path

from import_encounters import narc_members


def run_nitrogfx(executable: Path, source: Path, destination: Path, *options: str) -> None:
    subprocess.run([str(executable), str(source), str(destination), *options], check=True)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path, help="target poketool/icongra/pl_poke_icon.narc")
    parser.add_argument("--mapping", type=Path, default=Path("tools/renegade/pokemon_icon_source_order.json"))
    parser.add_argument("--root", type=Path, default=Path.cwd(), help="repository source root")
    parser.add_argument("--nitrogfx", type=Path, default=Path("build/tools/nitrogfx/nitrogfx"))
    args = parser.parse_args()

    root = args.root.resolve()
    mapping = json.loads(args.mapping.read_text())
    if not isinstance(mapping, list) or not all(isinstance(item, str) for item in mapping):
        raise SystemExit("icon source mapping must be a JSON list of repository-relative paths")
    sources = [(root / rel).resolve() for rel in mapping]
    if any(not path.is_relative_to(root) or not path.is_file() for path in sources):
        raise SystemExit("icon source mapping contains a missing or out-of-root asset")

    members = narc_members(args.target.read_bytes())
    first_icon_member = 7  # Six shared animation/cell resources and one shared palette.
    if len(members) - first_icon_member != len(sources):
        raise SystemExit(
            f"target has {len(members) - first_icon_member} icon members; mapping has {len(sources)} sources"
        )
    palette = members[0]
    if palette[:4] != b"RLCN":
        raise SystemExit("target member 0 is not the expected shared NCLR palette")

    with tempfile.TemporaryDirectory(prefix="renegade-icons-") as temp_name:
        temp = Path(temp_name)
        palette_path = temp / "shared.NCLR"
        palette_path.write_bytes(palette)
        converted: list[tuple[Path, Path]] = []
        source_pixels: dict[Path, bytes] = {}

        # Stage and round-trip every image before changing any repository asset.
        for source_index, source in enumerate(sources):
            member_index = first_icon_member + source_index
            ncgr = temp / f"icon_{source_index:05}.NCGR"
            png = temp / f"icon_{source_index:05}.png"
            rebuilt = temp / f"icon_{source_index:05}.roundtrip.NCGR"
            ncgr.write_bytes(members[member_index])
            run_nitrogfx(args.nitrogfx, ncgr, png, "-palette", str(palette_path), "-palindex", "1", "-width", "4")
            run_nitrogfx(args.nitrogfx, png, rebuilt, "-clobbersize", "-version101")
            roundtrip = rebuilt.read_bytes()
            if roundtrip != members[member_index]:
                mismatch = next(
                    (i for i, (left, right) in enumerate(zip(roundtrip, members[member_index])) if left != right),
                    min(len(roundtrip), len(members[member_index])),
                )
                raise SystemExit(
                    f"lossy icon conversion at member {member_index} ({source}): "
                    f"target={len(members[member_index])} bytes, roundtrip={len(roundtrip)}, first difference={mismatch}"
                )
            png_pixels = png.read_bytes()
            if source in source_pixels and source_pixels[source] != png_pixels:
                raise SystemExit(f"reused source {source} maps to different target icons")
            source_pixels[source] = png_pixels
            converted.append((png, source))

        written: set[Path] = set()
        for staged_png, source in converted:
            if source in written:
                continue
            shutil.copyfile(staged_png, source)
            written.add(source)

    print(f"Imported {len(written)} native PNG assets for {len(converted)} target icon members; all NCGR round-trips were byte-exact.")


if __name__ == "__main__":
    main()
