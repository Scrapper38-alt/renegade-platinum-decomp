#!/usr/bin/env python3
"""Import target item-icon artwork into native PNG and JASC palette sources."""

from __future__ import annotations

import argparse
import subprocess
import tempfile
from pathlib import Path

from import_encounters import narc_members


ITEMS = {
    359: "s_s_ticket",
    361: "contest_pass",
    417: "coupon_1",
    419: "coupon_2",
    421: "coupon_3",
    550: "loot_sack",
    552: "rule_book",
    598: "storage_key",
    673: "seal_bag",
    681: "point_card",
}


def run(executable: Path, *args: str) -> None:
    subprocess.run([str(executable), *args], check=True)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path, help="target item_icon.narc")
    parser.add_argument("--root", type=Path, default=Path.cwd())
    parser.add_argument("--nitrogfx", type=Path, default=Path("build/tools/nitrogfx/nitrogfx"))
    args = parser.parse_args()

    root = args.root.resolve()
    nitrogfx = args.nitrogfx.resolve()
    members = narc_members(args.target.read_bytes())
    staged: list[tuple[Path, Path, Path, Path]] = []

    with tempfile.TemporaryDirectory(prefix="renegade-item-icons-") as temp_name:
        temp = Path(temp_name)
        for ncgr_index, name in ITEMS.items():
            nclr_index = ncgr_index + 1
            ncgr_bytes, nclr_bytes = members[ncgr_index], members[nclr_index]
            ncgr_path, nclr_path = temp / f"{name}.NCGR", temp / f"{name}.NCLR"
            png_path, rebuilt_ncgr = temp / f"{name}.png", temp / f"{name}.rebuilt.NCGR"
            pal_path, rebuilt_nclr = temp / f"{name}.pal", temp / f"{name}.rebuilt.NCLR"
            ncgr_path.write_bytes(ncgr_bytes)
            nclr_path.write_bytes(nclr_bytes)

            run(nitrogfx, str(ncgr_path), str(png_path), "-palette", str(nclr_path), "-palindex", "1", "-width", "4")
            run(nitrogfx, str(png_path), str(rebuilt_ncgr), "-clobbersize", "-version101", "-mappingtype", "0")
            rebuilt = rebuilt_ncgr.read_bytes()
            # nitrogfx normalizes these NCGR metadata fields when rebuilding; tile pixels and the rest of the
            # file must remain byte-identical.
            if (len(rebuilt) != len(ncgr_bytes) or rebuilt[:8] != ncgr_bytes[:8]
                    or rebuilt[12:20] != ncgr_bytes[12:20] or rebuilt[28:] != ncgr_bytes[28:]):
                raise SystemExit(f"item icon graphics did not round-trip losslessly: {name}")

            run(nitrogfx, str(nclr_path), str(pal_path))
            run(nitrogfx, str(pal_path), str(rebuilt_nclr), "-bitdepth", "4", "-nopad")
            if rebuilt_nclr.read_bytes() != nclr_bytes:
                raise SystemExit(f"item icon palette did not round-trip byte-exactly: {name}")

            source_png = root / "res/items/icons" / f"{name}.png"
            source_pal = root / "res/items/icons" / f"{name}.pal"
            if not source_png.is_file() or not source_pal.is_file():
                raise SystemExit(f"native source files missing for item: {name}")
            staged.append((png_path, pal_path, source_png, source_pal))

        for png_path, pal_path, source_png, source_pal in staged:
            source_png.write_bytes(png_path.read_bytes())
            source_pal.write_bytes(pal_path.read_bytes())

    print(f"Imported {len(ITEMS)} item icons; all palettes are byte-exact and all graphics round-trip except target NCGR size fields.")


if __name__ == "__main__":
    main()
