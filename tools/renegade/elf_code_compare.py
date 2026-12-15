"""Decode ARM/Thumb calls using the build ELF's instruction mapping symbols."""

from bisect import bisect_right
import struct


def elf_section_symbols(path, section_name):
    """Read symbols belonging to sections with the given ELF32 section name."""
    data = path.read_bytes()
    header = struct.unpack_from("<16sHHIIIIIHHHHHH", data)
    if header[0][:6] != b"\x7fELF\x01\x01" or header[2] != 40 or header[11] != 40:
        raise ValueError("Expected a little-endian ARM ELF32 file")
    sections = [struct.unpack_from("<10I", data, header[6] + i * header[11])
                for i in range(header[12])]

    def string(table, offset):
        start = table[4] + offset
        if offset >= table[5]:
            raise ValueError("Invalid ELF string offset")
        end = data.index(0, start, table[4] + table[5])
        return data[start:end]

    section_names = sections[header[13]]
    result = []
    for section in sections:
        if section[1] != 2:
            continue
        if section[9] != 16:
            raise ValueError("Unexpected ELF symbol size")
        strings = sections[section[6]]
        for offset in range(section[4], section[4] + section[5], section[9]):
            name, address, size, info, _, index = struct.unpack_from("<IIIBBH", data, offset)
            if (not name or index >= len(sections)
                    or string(section_names, sections[index][0]) != section_name.encode()):
                continue
            result.append((address, size, string(strings, name).decode("ascii", "replace"), info & 15))
    return result


def section_mapping_symbols(path, section_name):
    """Read $a, $t and $d symbols for the named section."""
    mappings = {}
    for address, _, name, _ in elf_section_symbols(path, section_name):
        kind = name.encode()
        if kind not in (b"$a", b"$t", b"$d"):
            continue
        mode = chr(kind[1])
        if address in mappings and mappings[address] != mode:
            raise ValueError(f"Conflicting ELF mapping at {address:#x}")
        mappings[address] = mode
    if not mappings:
        raise ValueError(f"No mapping symbols for {section_name}")
    return sorted(mappings.items())


def main_mapping_symbols(path):
    return section_mapping_symbols(path, "main")


def normalize_mapped_calls(code, address, layout_address, mappings):
    """Mask only decoded calls. Use the build layout for both versions of a body."""
    positions = [pos for pos, _ in mappings]
    output = bytearray(code)
    calls = []

    def mode_at(pos):
        index = bisect_right(positions, pos) - 1
        return mappings[index][1] if index >= 0 else "d"

    offset = 0
    while offset + 2 <= len(code):
        mode = mode_at(layout_address + offset)
        whole = offset + 4 <= len(code) and mode_at(layout_address + offset + 3) == mode
        if mode == "t" and whole and (address + offset) % 2 == 0:
            first, second = struct.unpack_from("<HH", code, offset)
            if first & 0xf800 == 0xf000 and second & 0xf800 in (0xf800, 0xe800):
                delta = ((first & 0x7ff) << 12) | ((second & 0x7ff) << 1)
                if delta & 0x400000:
                    delta -= 0x800000
                target = address + offset + 4 + delta
                if second & 0xf800 == 0xe800:
                    target &= ~3
                calls.append((offset, target))
                struct.pack_into("<HH", output, offset, 0xf000, second & 0xf800)
                offset += 4
                continue
        if mode == "a" and whole and (address + offset) % 4 == 0:
            word = struct.unpack_from("<I", code, offset)[0]
            if word & 0x0f000000 == 0x0b000000 and word >> 28 != 15:
                delta = (word & 0xffffff) << 2
                if delta & 0x2000000:
                    delta -= 0x4000000
                calls.append((offset, address + offset + 8 + delta))
                struct.pack_into("<I", output, offset, word & 0xff000000)
                offset += 4
                continue
        offset += 2
    return bytes(output), calls


def mapping_mode(mappings, address):
    index = bisect_right(mappings, (address, "z")) - 1
    return mappings[index][1] if index >= 0 else "?"


def is_data_range(mappings, address, size):
    if size <= 0 or mapping_mode(mappings, address) != "d":
        return False
    start = bisect_right(mappings, (address, "z"))
    end = bisect_right(mappings, (address + size - 1, "z"))
    return all(mode == "d" for _, mode in mappings[start:end])
