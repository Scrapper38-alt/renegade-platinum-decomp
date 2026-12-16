#!/usr/bin/env python3
"""Plane den Feldweg vom Elternhaus zur Fangvorführung anhand der Kartenkollisionen."""
import argparse
import heapq
import json
from pathlib import Path
import struct

from audit_map_connectivity import narc_members


def plan(root, build, start=(116, 886), goal=(181, 826)):
    field = build / "res/field"
    land = narc_members((field / "mapmodels/data/land_data.narc").read_bytes())
    matrix = narc_members((field / "maps/map_matrix.narc").read_bytes())[0]
    width, height, headers, altitudes, prefix = matrix[:5]
    if not headers:
        raise ValueError("Kartenmatrix ohne Header")
    count = width * height
    cells = struct.unpack_from(f"<{count}H", matrix, 5 + prefix)
    offset = 5 + prefix + count * (2 + bool(altitudes))
    land_ids = struct.unpack_from(f"<{count}H", matrix, offset)
    names = (root / "generated/map_headers.txt").read_text().splitlines()
    allowed = {names.index("MAP_HEADER_" + name) for name in
               ("TWINLEAF_TOWN", "ROUTE_201", "SANDGEM_TOWN", "ROUTE_202")}
    blocked, sight = set(), set()
    for name in ("twinleaf_town", "route_201", "sandgem_town", "route_202"):
        events = json.loads((root / "res/field/maps" / name / "events.json").read_text())
        for obj in events.get("object_events", []):
            x, z = obj["x"], obj["z"]
            blocked.add((x, z))
            if "trainer" in obj:
                dx, dz = {"DIR_NORTH": (0, -1), "DIR_SOUTH": (0, 1),
                          "DIR_WEST": (-1, 0), "DIR_EAST": (1, 0)}.get(obj.get("initial_dir"), (0, 0))
                sight.update((x + dx * i, z + dz * i)
                             for i in range(1, obj["trainer"]["sight_range"] + 1))
        blocked.update((w["x"], w["z"]) for w in events.get("warp_events", []))
    # Die Vorführung beginnt erst nach Ende des gesteuerten Weges.
    blocked.update((180, z) for z in range(825, 830))

    def cell(x, z):
        return x // 32 + z // 32 * width

    def attribute(x, z):
        index = cell(x, z)
        if not 0 <= index < count or cells[index] not in allowed:
            return 0xffff
        lid = land_ids[index]
        if lid >= len(land):
            return 0xffff
        return struct.unpack_from("<H", land[lid], 16 + ((z % 32) * 32 + x % 32) * 2)[0]

    queue, distance, previous = [(0, start)], {start: 0}, {}
    while queue:
        cost, pos = heapq.heappop(queue)
        if cost != distance[pos]:
            continue
        if pos == goal:
            path = [pos]
            while pos != start:
                pos = previous[pos]
                path.append(pos)
            return list(reversed(path))
        x, z = pos
        for nxt in ((x - 1, z), (x + 1, z), (x, z - 1), (x, z + 1)):
            nx, nz = nxt
            if not (95 <= nx < 192 and 790 <= nz < 910) or nxt in blocked:
                continue
            attr = attribute(nx, nz)
            if attr & 0x8000 or attr & 255 not in (0, 2):
                continue
            candidate = cost + 1 + (4 if attr & 255 == 2 else 0) + (12 if nxt in sight else 0)
            if candidate < distance.get(nxt, float("inf")):
                distance[nxt], previous[nxt] = candidate, pos
                heapq.heappush(queue, (candidate, nxt))
    raise ValueError("Kein Kandidatenpfad gefunden")


def training_path(root, build, steps):
    if steps < 0:
        raise ValueError("Negative Anzahl Trainingsschritte")
    approach = plan(root, build, (181, 826), (141, 842))
    return approach + [(142, 842), (141, 842)] * steps + list(reversed(approach[:-1]))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[2])
    parser.add_argument("--training-steps", type=int, default=0,
                        help="Hin- und Rückschritte im Gras vor der Vorführung")
    args = parser.parse_args()
    if args.training_steps < 0:
        parser.error("--training-steps darf nicht negativ sein")
    if args.training_steps:
        route = training_path(args.root, args.build, args.training_steps)
    else:
        route = plan(args.root, args.build)
    args.output.write_text(json.dumps(route) + "\n")


if __name__ == "__main__":
    main()
