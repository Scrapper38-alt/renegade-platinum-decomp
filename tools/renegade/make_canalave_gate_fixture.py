#!/usr/bin/env python3
"""Prepare a local save immediately east of the Route 218 Canalave gate."""

import argparse
import binascii
from pathlib import Path
import struct

from compare_save_contents import BAG_OFFSET, FIELD_OFFSET, FLAGS_OFFSET, active_block_info

GATE_MAP = 390  # MAP_HEADER_ROUTE_218_GATE_TO_CANALAVE_CITY
TICKET = 456  # ITEM_S_S_TICKET, used for the Renegade gate
KEY_ITEMS_START = BAG_OFFSET + 165 * 4
KEY_ITEMS_COUNT = 50
GATE_VAR = 0x406c


def make_fixture(source, with_ticket):
    data = bytearray(source)
    block = active_block_info(data, 0)
    start = block["start"]
    struct.pack_into("<5i", data, start + FIELD_OFFSET + 0x3c, GATE_MAP, -1, 4, 5, 2)
    struct.pack_into("<H", data, start + FLAGS_OFFSET + 2 * (GATE_VAR - 0x4000), 0)
    slots = [start + KEY_ITEMS_START + i * 4 for i in range(KEY_ITEMS_COUNT)]
    for pos in slots:
        if struct.unpack_from("<H", data, pos)[0] == TICKET:
            struct.pack_into("<HH", data, pos, 0, 0)
    if with_ticket:
        empty = next((pos for pos in slots if struct.unpack_from("<H", data, pos)[0] == 0), None)
        if empty is None:
            raise ValueError("No free key-item slot")
        struct.pack_into("<HH", data, empty, TICKET, 1)
    crc = binascii.crc_hqx(data[start:block["footer"]], 0xffff)
    struct.pack_into("<H", data, block["footer"] + 18, crc)
    return bytes(data)


def inputs():
    events = [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(4800, 6600, 120)]
    events += [{"start": f, "end": f + 10, "buttons": ["B"]} for f in (6600, 6800, 7000)]
    events += [{"start": f, "end": f + 24, "buttons": ["LEFT"]} for f in (7400, 7500)]
    events += [{"start": f, "end": f + 6, "buttons": ["A"]} for f in range(7900, 9800, 100)]
    events += [{"start": f, "end": f + 8, "buttons": [key]} for f, key in
               ((10100, "X"), (10400, "DOWN"), (10550, "DOWN"), (10700, "DOWN"),
                (10850, "DOWN"), (11100, "A"), (11400, "A"), (11700, "A"), (12100, "A"))]
    return events


def main():
    import json
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("save", type=Path)
    parser.add_argument("inputs", type=Path)
    parser.add_argument("--without-ticket", action="store_true")
    args = parser.parse_args()
    result = make_fixture(args.source.read_bytes(), not args.without_ticket)
    with args.save.open("xb") as output:
        output.write(result)
    with args.inputs.open("x") as output:
        json.dump(inputs(), output, indent=2)
        output.write("\n")


if __name__ == "__main__":
    main()
