#!/usr/bin/env python3
"""Compare reconstructed honey tree data, map sources and triggers with a target ROM extraction."""
import argparse
import json
import re
import struct
from pathlib import Path

from import_encounters import narc_members


def member(data, index):
    fat, image = data.find(b'BTAF'), data.find(b'GMIF')
    if fat < 0 or image < 0:
        raise ValueError('missing script NARC sections')
    start, end = struct.unpack_from('<II', data, fat + 12 + index * 8)
    if image + 8 + end > len(data):
        raise ValueError('script member outside archive')
    return data[image + 8 + start:image + 8 + end]


def bg_events(data):
    count = struct.unpack_from('<I', data)[0]
    return [struct.unpack_from('<HHIIIHH', data, 4 + 20 * i) for i in range(count)]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('target_root', type=Path, help='extracted target NitroFS root')
    args = parser.parse_args()
    root = Path.cwd()
    entries = json.loads((root / 'tools/renegade/honey_tree_reference.json').read_text())
    species = (root / 'generated/species.txt').read_text().splitlines()
    indices = {n: int(i) for n, i in re.findall(r'#define scripts_(\w+) (\d+)', (root / 'build/res/field/maps/scr_seq.naix').read_text())}
    target_scripts = (args.target_root / 'fielddata/script/scr_seq.narc').read_bytes()
    target_events = narc_members((args.target_root / 'fielddata/eventdata/zone_event.narc').read_bytes())
    built_events = narc_members((root / 'build/res/field/maps/zone_event.narc').read_bytes())
    errors = []
    for row in entries:
        name = row['map']
        try:
            script = member(target_scripts, indices[name])
            base = (row['reference_script'] - 1) * 4
            base += 4 + struct.unpack_from('<i', script, base)[0]
            h = script[base:]
            assert h[:8] == bytes.fromhex('4900dc0560007e00')
            no = base + 27 + struct.unpack_from('<i', h, 23)[0]
            assert script[no:no + 2] == b'\x2c\x00'
            if name == 'eterna_forest_outside':
                assert h[68:70] == b'\x4c\x00'
                ids = [struct.unpack_from('<H', h, 70)[0]]
                level = struct.unpack_from('<H', h, 80)[0]
            else:
                assert h[68:70] == b'\x1a\x00'
                call = base + 74 + struct.unpack_from('<i', h, 70)[0]
                assert script[call:call + 6] == bytes.fromhex('b7010c800a00')
                level = struct.unpack_from('<H', h, 86)[0]
                ids, pos = [], call + 6
                for roll in range(10):
                    assert script[pos:pos + 4] == bytes.fromhex('28000480')
                    ids.append(struct.unpack_from('<H', script, pos + 4)[0])
                    if roll < 9:
                        assert script[pos + 6:pos + 10] == bytes.fromhex('11000c80')
                        assert struct.unpack_from('<H', script, pos + 10)[0] == roll
                        assert script[pos + 12:pos + 15] == bytes.fromhex('1c0001')
                        pos += 19
            assert [species[i] for i in ids] == row['rolls'] and level == row['level']
            text = json.loads((root / 'res/text' / f'{name}.json').read_text())['messages']
            assert [text[i]['id'] for i in (h[29], h[57], script[no + 2])] == [row['prompt'], row['slather'], row['no_honey']]
            source = (root / 'res/field/maps' / name / 'scripts.s').read_text()
            label = 'RenegadeHoneyTree_' + name
            body = source[source.index('\n' + label + ':'):]
            if name == 'eterna_forest_outside':
                assert row['rolls'] == ['SPECIES_BEEDRILL']
                assert re.search(r'PlayCry SPECIES_BEEDRILL', body)
                assert re.search(r'StartLegendaryBattle SPECIES_BEEDRILL, (\d+)', body).group(1) == str(level)
            else:
                assert re.findall(r'SetVar VAR_0x8004, (SPECIES_\w+)', body) == row['rolls']
                assert re.search(r'StartLegendaryBattle VAR_0x8004, (\d+)', body).group(1) == str(level)
            names = re.findall(r'^\s*ScriptEntry\s+(\w+)', source, re.M)
            map_events = json.loads((root / 'res/field/maps' / name / 'events.json').read_text())
            for x, z in row['coordinates']:
                event_scripts = {event['script'] for event in map_events['bg_events'] if event.get('x') == x and event.get('z') == z and 'script' in event}
                assert len(event_scripts) == 1
                built_id = names.index(event_scripts.pop()) + 1
                assert (row['reference_script'], 0, x, z, 0, 0, 0) in bg_events(target_events[row['reference_event']])
                assert (built_id, 0, x, z, 0, 0, 0) in bg_events(built_events[row['reference_event']])
        except (AssertionError, KeyError, ValueError, IndexError, struct.error, AttributeError) as exc:
            errors.append(f'{name}: {exc}')
    for error in errors:
        print(error)
    print(f'{len(entries) - len(errors)}/{len(entries)} honey trees match checked reference values and built triggers')
    if errors:
        raise SystemExit(1)


if __name__ == '__main__':
    main()
