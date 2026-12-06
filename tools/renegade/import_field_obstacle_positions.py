#!/usr/bin/env python3
"""Reconcile map-object obstacle coordinates with a target zone-event archive."""

import argparse
import json
import re
import struct
from pathlib import Path

from import_encounters import narc_members


def objects(data):
    backgrounds = struct.unpack_from('<I', data)[0]
    offset = 4 + backgrounds * 20
    count = struct.unpack_from('<I', data, offset)[0]
    offset += 4
    return [struct.unpack_from('<16H', data, offset + 32 * i) for i in range(count)]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('target', type=Path, help='target zone_event.narc')
    parser.add_argument('--check', action='store_true', help='report remaining differences without writing')
    args = parser.parse_args()

    target = narc_members(args.target.read_bytes())
    built = narc_members(Path('build/res/field/maps/zone_event.narc').read_bytes())
    names = {int(index): name for name, index in re.findall(
        r'#define events_(\w+) (\d+)', Path('build/res/field/maps/zone_event.naix').read_text())}
    if len(target) != len(built):
        raise SystemExit('event archives have different member counts')
    staged = []
    total = 0
    for index, (ref, current) in enumerate(zip(target, built)):
        changes = []
        for original, compiled in zip(objects(ref), objects(current)):
            diff = {i for i in range(16) if original[i] != compiled[i]}
            if original[1] in (84, 85, 86) and diff and diff <= {12, 13, 14, 15}:
                if original[14] != 0:
                    raise SystemExit(f'non-integral height in {names[index]}, object {original[0]}')
                changes.append((original, compiled))
        if not changes:
            continue
        path = Path('res/field/maps') / names[index] / 'events.json'
        data = json.loads(path.read_text())
        for original, compiled in changes:
            pos = compiled[0]
            entry = data['object_events'][pos]
            if (entry['x'], entry['z'], entry['y']) != (compiled[12], compiled[13], compiled[15]):
                raise SystemExit(f'stale build or source in {names[index]}, object {pos}')
            entry.update(x=original[12], z=original[13], y=original[15])
        staged.append((path, data, len(changes)))
        total += len(changes)
    if not args.check:
        for path, data, _ in staged:
            path.write_text(json.dumps(data, indent=4) + '\n')
    print(f'{total} matching obstacle positions differ across {len(staged)} maps' + (' (not written)' if args.check else ' and were imported'))
    if args.check and total:
        raise SystemExit(1)


if __name__ == '__main__':
    main()
