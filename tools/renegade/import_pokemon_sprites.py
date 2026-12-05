#!/usr/bin/env python3
"""Import changed Renegade Pokémon battle sprites and palettes as native assets."""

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
    parser.add_argument("target", type=Path, help="target poketool/pokegra/pl_pokegra.narc")
    parser.add_argument("baseline", type=Path, help="archive built from current source assets")
    parser.add_argument("--mapping", type=Path, default=Path("tools/renegade/pokemon_icon_source_order.json"))
    parser.add_argument("--root", type=Path, default=Path.cwd(), help="repository source root")
    parser.add_argument("--nitrogfx", type=Path, default=Path("build/tools/nitrogfx/nitrogfx"))
    args = parser.parse_args()

    root = args.root.resolve()
    nitrogfx = args.nitrogfx.resolve()
    mapping = json.loads(args.mapping.read_text())
    species_dirs = [root / Path(rel).parent for rel in mapping[:494]]
    if len(species_dirs) != 494 or any(not path.is_dir() for path in species_dirs):
        raise SystemExit("source mapping must start with the 494 species used by pl_pokegra")

    target_members = narc_members(args.target.read_bytes())
    baseline_members = narc_members(args.baseline.read_bytes())
    if len(target_members) != 494 * 6 or len(baseline_members) != len(target_members):
        raise SystemExit(f"unexpected sprite archive sizes: target={len(target_members)}, baseline={len(baseline_members)}")
    changed = [i for i, (left, right) in enumerate(zip(target_members, baseline_members)) if left != right]
    if not changed:
        print("Sprite archive already matches the target.")
        return

    temp_root = root / ".toolchain/tmp"
    temp_root.mkdir(parents=True, exist_ok=True)
    staged: list[tuple[Path, Path]] = []
    with tempfile.TemporaryDirectory(prefix="renegade-sprites-", dir=temp_root) as temp_name:
        temp = Path(temp_name)

        for member_index in changed:
            data = target_members[member_index]
            species_index, slot = divmod(member_index, 6)
            species_dir = species_dirs[species_index]
            target_path = temp / f"{member_index:04}.{'NCGR' if slot < 4 else 'NCLR'}"
            target_path.write_bytes(data)

            if slot < 4:
                if not data:
                    # The native packer represents absent gender sprites as zero-byte members.
                    continue
                face = "back" if slot < 2 else "front"
                gender = "female" if slot % 2 == 0 else "male"
                destination = species_dir / f"{gender}_{face}.png"
                # Shiny and ordinary palettes share the same indexed character data.
                palette_index = species_index * 6 + 4
                palette_path = temp / f"{palette_index:04}.NCLR"
                palette_path.write_bytes(target_members[palette_index])
                png = temp / f"{member_index:04}.png"
                rebuilt = temp / f"{member_index:04}.roundtrip.NCGR"
                run_nitrogfx(nitrogfx, target_path, png, "-palette", str(palette_path), "-encodefronttoback")
                run_nitrogfx(nitrogfx, png, rebuilt, "-encodefronttoback", "-scan")
                if rebuilt.read_bytes() != data:
                    raise SystemExit(f"lossy NCGR conversion at member {member_index} ({destination})")
                staged.append((png, destination))
                staged.append((Path(f"{png}.key"), destination.with_suffix(destination.suffix + ".key")))
            elif species_index == 0:
                destination = species_dir / ("normal_pal.NCLR" if slot == 4 else "shiny_pal.NCLR")
                staged.append((target_path, destination))
            else:
                destination = species_dir / ("normal.pal" if slot == 4 else "shiny.pal")
                palette = temp / f"{member_index:04}.pal"
                rebuilt = temp / f"{member_index:04}.roundtrip.NCLR"
                run_nitrogfx(nitrogfx, target_path, palette, "-bitdepth", "8")
                run_nitrogfx(nitrogfx, palette, rebuilt, "-bitdepth", "8", "-nopad", "-comp", "10")
                if rebuilt.read_bytes() != data:
                    raise SystemExit(f"lossy NCLR conversion at member {member_index} ({destination})")
                staged.append((palette, destination))

        for source, destination in staged:
            if not destination.resolve().is_relative_to(root):
                raise SystemExit(f"refusing to write outside repository: {destination}")
            destination.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(source, destination)

    print(f"Imported {len(staged)} native assets for {len(changed)} changed archive members; every conversion round-tripped exactly.")


if __name__ == "__main__":
    main()
