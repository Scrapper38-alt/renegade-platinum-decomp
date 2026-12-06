#!/usr/bin/env python3
"""Import target visible-item script assignments into editable native script source."""

import argparse
import re
import struct
from pathlib import Path


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('target', type=Path, help='target fielddata/script/scr_seq.narc')
    parser.add_argument('--check', action='store_true', help='report differences without writing')
    args = parser.parse_args()

    path = Path('res/field/scripts/visible_items.s')
    source = path.read_text()
    labels = re.findall(r'^\s*ScriptEntry\s+(\w+)', source, re.M)
    scripts = {name: int(index) for name, index in re.findall(
        r'#define scripts_(\w+) (\d+)', Path('build/res/field/maps/scr_seq.naix').read_text())}
    items = {int(value): name for name, value in re.findall(
        r'\b(ITEM_[A-Z0-9_]+)\s*=\s*(\d+)', Path('build/generated/items.h').read_text())}
    narc = args.target.read_bytes()
    fat, image = narc.find(b'BTAF'), narc.find(b'GMIF')
    if narc[:4] != b'NARC' or fat < 0 or image < 0:
        raise SystemExit('invalid reference script archive')
    start, end = struct.unpack_from('<II', narc, fat + 12 + scripts['visible_items'] * 8)
    blob = narc[image + 8 + start:image + 8 + end]
    if len(blob) != end - start:
        raise SystemExit('truncated reference script member')

    changes = []
    for index, label in enumerate(labels):
        if label == 'VisibleItems_TryGiveItem':
            continue
        offset = index * 4 + 4 + struct.unpack_from('<i', blob, index * 4)[0]
        if offset < 0 or offset + 12 > len(blob):
            raise SystemExit(f'invalid target script offset for {label}')
        cmd, var, item, cmd2, var2, count = struct.unpack_from('<HHHHHH', blob, offset)
        if (cmd, var, cmd2, var2) != (40, 0x8008, 40, 0x8009) or item not in items:
            raise SystemExit(f'unexpected target assignment for {label}')
        pattern = (r'(^' + re.escape(label) + r':\n\s*SetVar VAR_0x8008, )'
                   r'(ITEM_\w+)(\s+SetVar VAR_0x8009, )(\d+)')
        matches = list(re.finditer(pattern, source, re.M))
        if len(matches) != 1:
            raise SystemExit(f'expected exactly one native assignment for {label}')
        match = matches[0]
        target = (items[item], str(count))
        if (match.group(2), match.group(4)) != target:
            changes.append((match.start(), match.end(), match.group(1) + target[0] + match.group(3) + target[1], label))

    for start, end, replacement, _ in reversed(changes):
        source = source[:start] + replacement + source[end:]
    if changes and not args.check:
        path.write_text(source)
    print(f'{len(labels) - 1} target assignments checked; {len(changes)} differences' + (' (not written)' if args.check else ' imported'))
    if args.check and changes:
        raise SystemExit(1)


if __name__ == '__main__':
    main()
