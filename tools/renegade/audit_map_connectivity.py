#!/usr/bin/env python3
"""Find map-level paths using matrix neighbors, warps, boats and Distortion World links.

These are candidates. Tile collision, story gates, and event conditions are not
evaluated by this audit.
"""

import argparse
from collections import defaultdict, deque
import json
from pathlib import Path
import re
import struct


def narc_members(blob):
    if blob[:4] != b"NARC" or len(blob) < 16:
        raise ValueError("Invalid NARC header")
    cursor = struct.unpack_from("<H", blob, 12)[0]
    sections = {}
    for _ in range(struct.unpack_from("<H", blob, 14)[0]):
        tag = blob[cursor:cursor + 4]
        size = struct.unpack_from("<I", blob, cursor + 4)[0]
        if size < 8 or cursor + size > len(blob):
            raise ValueError("Invalid NARC section")
        sections[tag] = blob[cursor + 8:cursor + size]
        cursor += size
    fat = sections.get(b"BTAF", sections.get(b"FATB"))
    data = sections.get(b"GMIF", sections.get(b"FIMG"))
    if fat is None or data is None or len(fat) < 4:
        raise ValueError("Missing NARC sections")
    members = []
    for i in range(struct.unpack_from("<H", fat)[0]):
        start, end = struct.unpack_from("<II", fat, 4 + 8 * i)
        if start > end or end > len(data):
            raise ValueError("Invalid NARC member")
        members.append(data[start:end])
    return members


def matrix_neighbors(data, names):
    if len(data) < 5:
        raise ValueError("Truncated map matrix")
    width, height, has_headers, _, prefix_size = data[:5]
    if not has_headers:
        return []
    count = width * height
    offset = 5 + prefix_size
    if offset + 2 * count > len(data):
        raise ValueError("Truncated map matrix headers")
    cells = struct.unpack_from("<" + "H" * count, data, offset)
    if any(cell >= len(names) for cell in cells):
        raise ValueError("Unknown map header in matrix")
    pairs = set()
    for z in range(height):
        for x in range(width):
            current = names[cells[z * width + x]]
            for nx, nz in ((x + 1, z), (x, z + 1)):
                if nx < width and nz < height:
                    other = names[cells[nz * width + nx]]
                    if current != other:
                        pairs.add((current, other))
    return sorted(pairs)


def script_destination(line, names):
    parts = line.replace(",", " ").split()
    if not parts:
        return None
    op = parts[0]
    if op == "Warp" and len(parts) > 1:
        value = parts[1]
    elif op == "PlayBoatCutscene" and len(parts) > 3:
        value = parts[3]
    elif op in ("TakeShipFromCanalave", "TakeShipFromSnowpoint") and len(parts) > 2:
        value = parts[2]
    elif op == "TakeShipToCanalave":
        value = "MAP_HEADER_CANALAVE_CITY"
    elif op == "TakeShipToSnowpoint":
        value = "MAP_HEADER_SNOWPOINT_CITY"
    else:
        return None
    if value in names:
        return value
    try:
        index = int(value, 0)
    except ValueError:
        return None
    return names[index] if 0 <= index < len(names) else None


def reachable_paths(edges, start):
    previous = {start: None}
    queue = deque([start])
    while queue:
        source = queue.popleft()
        for target in sorted(edges.get(source, {})):
            if target not in previous:
                previous[target] = source
                queue.append(target)
    return previous


def load_graph(root, build):
    generated = build / "res/field/maps"
    names = (root / "generated/map_headers.txt").read_text().splitlines()
    blocks = dict(re.findall(r"\[(MAP_HEADER_\w+)\] = \{(.*?)\n    \}",
                             (generated / "headers.h").read_text(), re.S))
    matrix_ids = dict((name, int(index)) for name, index in
                      re.findall(r"#define (map_group_\w+) (\d+)",
                                 (generated / "map_matrix.naix").read_text()))
    headers = {}
    for name, block in blocks.items():
        match = re.search(r"\.mapMatrixID = (\w+)", block)
        if not match or match[1] not in matrix_ids:
            raise ValueError(f"Unknown matrix for {name}")
        headers[name] = (matrix_ids[match[1]], block)
    edges = defaultdict(dict)
    excluded = set(names[:3]) | {"MAP_HEADER_INVALID"}

    def link(source, target, kind, both=False):
        if source in headers and target in headers and source != target and not ({source, target} & excluded):
            edges[source].setdefault(target, kind)
            if both:
                edges[target].setdefault(source, kind)

    for index, member in enumerate(narc_members((generated / "map_matrix.narc").read_bytes())):
        for source, target in matrix_neighbors(member, names):
            if source in headers and target in headers and headers[source][0] == headers[target][0] == index:
                link(source, target, "matrix neighbor", both=True)
    maps = root / "res/field/maps"
    for name, (_, block) in headers.items():
        event = re.search(r"\.eventsArchiveID = events_(\w+)", block)
        script = re.search(r"\.scriptsArchiveID = scripts_(\w+)", block)
        if event:
            path = maps / event[1] / "events.json"
            if path.exists():
                for warp in json.loads(path.read_text()).get("warp_events", []):
                    link(name, warp.get("dest_header_id"), "warp event")
        if script:
            path = maps / script[1] / "scripts.s"
            if path.exists():
                for line in path.read_text().splitlines():
                    link(name, script_destination(line, names), "script transport")
    # Distortion World floor changes are controlled by the special field overlay.
    source = (root / "src/overlay009/ov9_02249960.c").read_text()
    table = source.split("sDistWorldMapConnectionList[DISTORTION_WORLD_MAP_COUNT] = {", 1)
    if len(table) != 2:
        raise ValueError("Distortion World connection table not found")
    table = table[1].split("};", 1)[0]
    for previous, current, following in re.findall(
            r"\.prevID = (MAP_HEADER_\w+),\s*\.currID = (MAP_HEADER_\w+),\s*\.nextID = (MAP_HEADER_\w+)", table):
        link(current, previous, "Distortion World floor", both=True)
        link(current, following, "Distortion World floor", both=True)
    return headers, edges


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[2])
    parser.add_argument("--build", type=Path, required=True, help="directory containing generated map headers and matrix")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    root = args.root.resolve()
    headers, edges = load_graph(root, args.build)
    paths = reachable_paths(edges, "MAP_HEADER_TWINLEAF_TOWN_PLAYER_HOUSE_2F")
    report = {"scope": "Map-level candidates only. Tile collision, story flags and transport conditions are not evaluated.",
              "headers": len(headers), "reachable_candidates": len(paths),
              "unconnected_headers": sorted(set(headers) - paths.keys()),
              "previous": dict(sorted(paths.items()))}
    if args.output:
        args.output.write_text(json.dumps(report, indent=2) + "\n")
    print(f"Map-level candidates: {len(paths)}/{len(headers)}")


if __name__ == "__main__":
    main()
