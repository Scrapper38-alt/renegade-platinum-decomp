#!/usr/bin/env python3
"""Find static grass paths in the TownsAndRoutes matrix from Route 202.

This checks terrain collision only. Heights, NPCs, story gates, warps and
encounter selection are not simulated.
"""
import argparse
from collections import Counter, deque
import json
from pathlib import Path
import re
import struct

from audit_map_connectivity import narc_members


def matrix_cells(data):
    if len(data) < 5:
        raise ValueError("Truncated matrix")
    width, height, headers, altitudes, prefix = data[:5]
    count = width * height
    offset = 5 + prefix
    if not headers or not count or offset + count * (4 + bool(altitudes)) > len(data):
        raise ValueError("Invalid matrix sections")
    ids = struct.unpack_from(f"<{count}H", data, offset)
    offset += count * (2 + bool(altitudes))
    land_ids = struct.unpack_from(f"<{count}H", data, offset)
    return width, height, ids, land_ids


def terrain_grid(matrix, land):
    width, height, headers, land_ids = matrix_cells(matrix)
    tiles = []
    for land_id in land_ids:
        if land_id == 0xffff:
            tiles.append(None)
            continue
        if land_id >= len(land):
            raise ValueError("Invalid land data ID")
        member = land[land_id]
        if len(member) < 16:
            raise ValueError("Truncated land data header")
        size = struct.unpack_from("<I", member)[0]
        if size == 0:
            tiles.append(None)
        elif size != 0x800 or len(member) < 16 + size:
            raise ValueError("Invalid terrain attributes")
        else:
            tiles.append(struct.unpack_from("<1024H", member, 16))
    return width, height, headers, tiles


def reachable_grass(grid, start):
    width, height, headers, tiles = grid
    w, h = width * 32, height * 32

    def attribute(x, z):
        if not (0 <= x < w and 0 <= z < h):
            return 0x8000
        block = tiles[x // 32 + z // 32 * width]
        return block[(z % 32) * 32 + x % 32] if block is not None else 0x8000

    def passable(x, z):
        value = attribute(x, z)
        return not value & 0x8000 and value & 255 in (0, 2, 3)

    x, z = start
    if not passable(x, z):
        raise ValueError("Start tile is not passable")
    seen = bytearray(w * h)
    seen[z * w + x] = 1
    queue = deque([start])
    grass = Counter()
    while queue:
        x, z = queue.popleft()
        if attribute(x, z) & 255 in (2, 3):
            grass[headers[x // 32 + z // 32 * width]] += 1
        for nx, nz in ((x - 1, z), (x + 1, z), (x, z - 1), (x, z + 1)):
            if not (0 <= nx < w and 0 <= nz < h):
                continue
            index = nz * w + nx
            if not seen[index] and passable(nx, nz):
                seen[index] = 1
                queue.append((nx, nz))
    return sum(seen), grass


def audit(root, build, start=(180, 826)):
    field = build / "res/field"
    matrices = narc_members((field / "maps/map_matrix.narc").read_bytes())
    land = narc_members((field / "mapmodels/data/land_data.narc").read_bytes())
    names = (root / "generated/map_headers.txt").read_text().splitlines()
    grid = terrain_grid(matrices[0], land)
    visited, grass = reachable_grass(grid, start)
    text = (field / "maps/headers.h").read_text()
    blocks = dict(re.findall(r"\[(MAP_HEADER_\w+)\] = \{(.*?)\n    \}", text, re.S))
    maps, eligible = {}, []
    for header_id in sorted(set(grid[2])):
        if header_id >= len(names):
            raise ValueError("Unknown map header")
        name = names[header_id]
        block = blocks.get(name, "")
        encounter = re.search(r"\.wildEncountersArchiveID = encounters_(\w+)", block)
        if not encounter:
            continue
        path = root / "res/field/maps" / encounter[1] / "encounters.json"
        if not path.exists():
            continue
        data = json.loads(path.read_text())
        if data.get("land_rate", 0) <= 0:
            continue
        eligible.append(name)
        if grass[header_id]:
            species = sorted({slot["species"] for slot in data.get("land_encounters", [])})
            maps[name] = {"reachable_grass_tiles": grass[header_id],
                          "encounters": str(path.relative_to(root)), "land_species": species}
    return {"scope": "Static terrain only, TownsAndRoutes matrix. "
            "Height, NPCs, story gates, warps and encounter selection are not evaluated.",
            "start": list(start),
            "reachable_tiles": visited, "land_encounter_headers_in_matrix": len(eligible),
            "maps_with_reachable_grass": maps,
            "headers_without_reachable_grass": sorted(set(eligible) - maps.keys())}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build", type=Path)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[2])
    parser.add_argument("--output", type=Path)
    parser.add_argument("--start", type=int, nargs=2, default=(180, 826), metavar=("X", "Z"))
    args = parser.parse_args()
    result = audit(args.root, args.build, tuple(args.start))
    if args.output:
        args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(f"{len(result['maps_with_reachable_grass'])} maps with reachable grass; "
          f"{result['reachable_tiles']} terrain tiles")


if __name__ == "__main__":
    main()
