#!/usr/bin/env python3
"""Separate NARC payload differences from container bytes at equal offsets."""

import argparse
import json
from pathlib import Path
import struct

from narc_diff import parse_narc


def layout(blob, use_file_bounds=False):
    """Return the FIMG start and valid member ranges in absolute offsets."""
    cursor = struct.unpack_from('<H', blob, 12)[0]
    fat = None
    image = None
    section_count = struct.unpack_from('<H', blob, 14)[0]
    for section_index in range(section_count):
        tag, size = struct.unpack_from('<4sI', blob, cursor)
        if size < 8:
            raise ValueError('invalid section size')
        if tag in (b'BTAF', b'FATB'):
            fat = blob[cursor + 8:cursor + size]
        elif tag in (b'GMIF', b'FIMG'):
            image = (cursor + 8, min(cursor + size, len(blob)))
            if use_file_bounds and section_index == section_count - 1:
                image = (cursor + 8, len(blob))
            if cursor + size > len(blob):
                break
        cursor += size
    if fat is None or image is None:
        raise ValueError('missing FAT or image')
    count = struct.unpack_from('<H', fat)[0]
    ranges = []
    for i in range(count):
        start, end = struct.unpack_from('<II', fat, 4 + 8 * i)
        ranges.append((image[0] + start, image[0] + end)
                      if start <= end and image[0] + end <= image[1] else None)
    return image, ranges


def compare(left, right):
    a, invalid_a, _ = parse_narc(left, use_file_bounds=True)
    b, invalid_b, _ = parse_narc(right, use_file_bounds=True)
    hashes_a = {r['index']: (r['size'], r['sha256']) for r in a}
    hashes_b = {r['index']: (r['size'], r['sha256']) for r in b}
    different = [i for i in sorted(hashes_a)
                 if hashes_a.get(i) != hashes_b.get(i)]
    image_a, ranges_a = layout(left, use_file_bounds=True)
    image_b, ranges_b = layout(right, use_file_bounds=True)
    result = {'raw_equal': left == right,
              'same_layout': image_a[0] == image_b[0] and ranges_a == ranges_b,
              'target_size': len(left), 'rebuilt_size': len(right),
              'changed_member_ranges': sum(x != y for x, y in zip(ranges_a, ranges_b))
                                       + abs(len(ranges_a) - len(ranges_b)),
              'different_valid_members': different,
              'extra_rebuilt_indices': sorted(hashes_b.keys() - hashes_a.keys()),
              'invalid_entries': [len(invalid_a), len(invalid_b)]}
    if result['same_layout']:
        occupied = bytearray(len(left))
        for span in ranges_a:
            if span:
                start, end = span
                occupied[start:end] = b'\x01' * (end - start)
        counts = {'member': 0, 'image_padding': 0, 'container': 0}
        for pos, (x, y) in enumerate(zip(left, right)):
            if x != y:
                key = ('member' if occupied[pos] else 'image_padding'
                       if image_a[0] <= pos < max(image_a[1], image_b[1]) else 'container')
                counts[key] += 1
        result['different_bytes_at_common_offsets'] = counts
        result['extra_bytes'] = [max(0, len(left) - len(right)), max(0, len(right) - len(left))]
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('target', type=Path)
    parser.add_argument('rebuilt', type=Path)
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    rows = {}
    for path in sorted(args.target.rglob('*')):
        if not path.is_file():
            continue
        other = args.rebuilt / path.relative_to(args.target)
        if not other.is_file():
            continue
        with path.open('rb') as f, other.open('rb') as g:
            if f.read(4) != b'NARC' or g.read(4) != b'NARC':
                continue
        rows[str(path.relative_to(args.target))] = compare(path.read_bytes(), other.read_bytes())
    changed = {path: row for path, row in rows.items() if not row['raw_equal']}
    report = {'common_archives': len(rows), 'raw_different': len(changed),
              'different_valid_members': sum(len(r['different_valid_members']) for r in rows.values()),
              'changed_archives': changed,
              'note': 'Byte regions are classified only for equal layouts. Invalid entries are excluded from member hashes.'}
    encoded = json.dumps(report, indent=2) + '\n'
    if args.output:
        args.output.write_text(encoded)
    else:
        print(encoded, end='')
    if not rows or report['different_valid_members']:
        raise SystemExit(1)


if __name__ == '__main__':
    main()
