#!/usr/bin/env python3
"""Compare hidden-item records and map triggers against a reference ROM."""

import argparse
import collections
import re
import struct
from pathlib import Path

from import_encounters import narc_members


def bg_hidden(data):
    count = struct.unpack_from('<I', data)[0]
    return collections.Counter(
        struct.unpack_from('<HHIIIHH', data, 4 + 20 * i)
        for i in range(count)
        if struct.unpack_from('<H', data, 6 + 20 * i)[0] == 2
    )


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('target_rom', type=Path)
    ap.add_argument('target_nitrofs', type=Path)
    args = ap.parse_args()

    match = re.search(r'^\s*([0-9A-Fa-f]{8})\s+([0-9A-Fa-f]{8})\s+\.rodata gHiddenItems\b',
                      Path('build/main.nef.xMAP').read_text(), re.M)
    if not match:
        raise SystemExit('gHiddenItems symbol is absent in build/main.nef.xMAP')
    address, size = (int(value, 16) for value in match.groups())
    built = Path('build/main.sbin').read_bytes()[address - 0x02000000:address - 0x02000000 + size]
    if size % 8 or len(built) != size or size < 32:
        raise SystemExit('invalid built hidden-item table')
    rom = args.target_rom.read_bytes()
    arm9_offset, _, _, arm9_size = struct.unpack_from('<4I', rom, 0x20)
    arm9 = rom[arm9_offset:arm9_offset + arm9_size]
    signature = built[:32]
    offset = arm9.find(signature)
    if offset < 0 or arm9.find(signature, offset + 1) != -1:
        raise SystemExit('hidden-item table signature missing or ambiguous in target ARM9')
    target = arm9[offset:offset + size]
    if len(target) != size:
        raise SystemExit('truncated target hidden-item table')
    differences = [i for i in range(size // 8) if built[i * 8:i * 8 + 8] != target[i * 8:i * 8 + 8]]

    target_events = narc_members((args.target_nitrofs / 'fielddata/eventdata/zone_event.narc').read_bytes())
    built_events = narc_members(Path('build/res/field/maps/zone_event.narc').read_bytes())
    if len(target_events) != len(built_events):
        raise SystemExit('different map event member counts')
    maps = [i for i, (left, right) in enumerate(zip(target_events, built_events)) if bg_hidden(left) != bg_hidden(right)]
    print(f'hidden item records: {size // 8} compared, mismatches: {differences}')
    print(f'map hidden-event members: {len(target_events)} compared, mismatches: {maps}')
    if differences or maps:
        raise SystemExit(1)


if __name__ == '__main__':
    main()
