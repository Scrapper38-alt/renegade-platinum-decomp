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


def script_body(source, label):
    start = re.search(rf'^{re.escape(label)}:\n', source, re.M)
    if start is None:
        raise ValueError(f'missing script label {label}')
    end = re.search(r'^\w[\w]*:\n', source[start.end():], re.M)
    return source[start.end():start.end() + end.start()] if end else source[start.end():]


def script_family(source, prefix):
    labels = re.findall(r'^(\w+):\n', source, re.M)
    return '\n'.join(
        script_body(source, label)
        for label in labels
        if label == prefix or label.startswith(prefix + '_')
    )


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
            label = 'Route209_HoneyTreeBattle' if name == 'route_209' else 'RenegadeHoneyTree_' + name
            if name == 'route_209':
                body = script_body(source, label)
                family = script_family(source, label)
            else:
                body = source[source.index('\n' + label + ':'):]
                family = body
            if name == 'eterna_forest_outside':
                assert row['rolls'] == ['SPECIES_BEEDRILL']
                assert re.search(r'PlayCry SPECIES_BEEDRILL', family)
                assert re.search(r'StartLegendaryBattle SPECIES_BEEDRILL, (\d+)', family).group(1) == str(level)
            else:
                species_body = script_body(source, label + '_SelectSpecies') if name == 'route_209' else family
                assert re.findall(r'SetVar VAR_0x8004, (SPECIES_\w+)', species_body) == row['rolls']
                assert re.search(r'StartLegendaryBattle VAR_0x8004, (\d+)', family).group(1) == str(level)
            if name == 'route_209':
                assert re.search(r'NPCMessage Route209_Text_Imported_021', script_body(source, 'RenegadeHoneyTree_route_209'))
                mew = script_body(source, 'Route209_MewBuneary')
                sequence = [
                    mew.index('Message Route209_Text_Imported_026'),
                    mew.index('WaitCry'),
                    mew.index('Message Route209_Text_Imported_027'),
                    mew.index('CheckItem ITEM_SITRUS_BERRY'),
                    mew.index('Call Route209_MewBuneary_BunearyDirections'),
                    mew.index('FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_WHITE'),
                    mew.index('Message Route209_Text_Imported_031'),
                ]
                assert sequence == sorted(sequence)
                assert re.search(r'StartWildBattle SPECIES_SPIRITOMB, 30', script_body(source, 'Route209_EncounterSpiritomb'))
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
