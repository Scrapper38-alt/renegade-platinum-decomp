#!/usr/bin/env python3
"""Plane einen Kandidatenpfad anhand der Kollisionsdaten für Route 202."""
import argparse
import heapq
import json
from pathlib import Path
import struct

from audit_map_connectivity import narc_members


def plan(root, build, start=(180, 826)):
    field = build / "res/field"
    land = narc_members((field / "mapmodels/data/land_data.narc").read_bytes())
    matrix = narc_members((field / "maps/map_matrix.narc").read_bytes())[0]
    width, height, headers, altitudes, prefix = matrix[:5]
    if not headers:
        raise ValueError("Map matrix has no headers")
    count = width * height
    cells = struct.unpack_from(f"<{count}H", matrix, 5 + prefix)
    offset = 5 + prefix + count * (2 + bool(altitudes))
    land_ids = struct.unpack_from(f"<{count}H", matrix, offset)
    names = (root / "generated/map_headers.txt").read_text().splitlines()
    city = names.index("MAP_HEADER_JUBILIFE_CITY")
    route = names.index("MAP_HEADER_ROUTE_202")
    objects = json.loads((root / "res/field/maps/route_202/events.json").read_text())["object_events"]
    blocked = {(obj["x"], obj["z"]) for obj in objects}
    sight = {(obj["x"], obj["z"] + step) for obj in objects if "trainer" in obj
             for step in range(1, obj["trainer"]["sight_range"] + 1)}

    def cell(x, z):
        return x // 32 + z // 32 * width

    def attribute(x, z):
        index = cell(x, z)
        return struct.unpack_from("<H", land[land_ids[index]],
                                  16 + ((z % 32) * 32 + x % 32) * 2)[0]

    queue, distance, previous = [(0, start)], {start: 0}, {}
    while queue:
        cost, pos = heapq.heappop(queue)
        if cost != distance[pos]:
            continue
        x, z = pos
        if cells[cell(x, z)] == city:
            path = [pos]
            while pos != start:
                pos = previous[pos]
                path.append(pos)
            return list(reversed(path))
        for nxt in ((x - 1, z), (x + 1, z), (x, z - 1), (x, z + 1)):
            nx, nz = nxt
            if not (160 <= nx < 192 and 790 <= nz < 832) or nxt in blocked:
                continue
            if cells[cell(nx, nz)] not in (route, city):
                continue
            attr = attribute(nx, nz)
            if attr & 0x8000 or attr & 255 not in (0, 2):
                continue
            candidate = cost + 1 + (4 if attr & 255 == 2 else 0) + (12 if nxt in sight else 0)
            if candidate < distance.get(nxt, float("inf")):
                distance[nxt], previous[nxt] = candidate, pos
                heapq.heappush(queue, (candidate, nxt))
    raise ValueError("No candidate path found")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[2])
    parser.add_argument("--start", type=int, nargs=2, metavar=("X", "Z"),
                        default=(180, 826), help="Gespeicherte Spielerposition auf Route 202")
    args = parser.parse_args()
    x, z = args.start
    if not (160 <= x < 192 and 790 <= z < 832):
        parser.error("Startposition liegt außerhalb des geprüften Kartenausschnitts")
    args.output.write_text(json.dumps(plan(args.root, args.build, (x, z))) + "\n")


if __name__ == "__main__":
    main()
