"""Compare encounter callees in overlay 6 using its own ELF symbols."""

from collections import defaultdict
import struct

from elf_code_compare import elf_section_symbols, is_data_range, section_mapping_symbols, normalize_mapped_calls


def compare_special_dates(build, target, start, other_start, objects, base, other_base):
    """Compare the twelve month records and their referenced day arrays."""
    if start < 0 or other_start < 0 or start + 96 > len(build) or other_start + 96 > len(target):
        return None
    entries = []
    for i in range(12):
        count, pointer = struct.unpack_from("<II", build, start + i * 8)
        other_count, other_pointer = struct.unpack_from("<II", target, other_start + i * 8)
        if not 1 <= count <= 31 or count != other_count:
            return None
        a, b = pointer - base, other_pointer - other_base
        matches = [(s, n) for p, s, n in objects if p == pointer and s >= count * 2]
        if not matches or a < 0 or b < 0 or a + count * 2 > len(build) or b + count * 2 > len(target):
            return None
        if build[a:a + count * 2] != target[b:b + count * 2]:
            return None
        entries.append(count)
    return {"months": len(entries), "day_entries": sum(entries)}


def compare_overlay6(elf, build, target, candidates, state_anchors, system_size):
    symbols = elf_section_symbols(elf, "overlay6")
    mappings = section_mapping_symbols(elf, "overlay6")
    functions, objects = defaultdict(list), []
    for address, size, name, kind in symbols:
        if size and kind == 2:
            functions[address & ~1].append((size, name))
        elif size and kind == 1:
            objects.append((address, size, name))
    roots = {}
    for address, destination in candidates.items():
        if (address in functions and destination - target[0] == address - build[0]
                and 0 <= address - build[0] < len(build[3])):
            roots[address] = destination
    known, pending = dict(roots), list(roots.items())
    matched, unmatched, conflicts = [], [], []
    external = defaultdict(set)

    def enqueue(address, destination):
        if address in known:
            if known[address] != destination:
                conflicts.append({"build": hex(address), "targets": [hex(known[address]), hex(destination)]})
            return
        known[address] = destination
        pending.append((address, destination))

    while pending:
        address, destination = pending.pop()
        choices = functions[address]
        found = False
        for size, name in choices:
            a, b = address - build[0], destination - target[0]
            if not (0 <= a <= len(build[3]) - size and 0 <= b <= len(target[3]) - size):
                continue
            x, left_calls = normalize_mapped_calls(build[3][a:a + size], address, address, mappings)
            y, right_calls = normalize_mapped_calls(target[3][b:b + size], destination, address, mappings)
            if [p for p, _ in left_calls] != [p for p, _ in right_calls]:
                continue
            left, right = bytearray(x), bytearray(y)
            references, code_refs = [], []
            for offset in range((-address) % 4, size - 3, 4):
                if left[offset:offset + 4] == right[offset:offset + 4]:
                    continue
                if (destination + offset) % 4 or not is_data_range(mappings, address + offset, 4):
                    continue
                p = struct.unpack_from("<I", left, offset)[0]
                q = struct.unpack_from("<I", right, offset)[0]
                reference = None
                for anchor, (other, label) in state_anchors.items():
                    # gSystem's size is supplied by its verified build symbol.
                    limit = system_size if label == "gSystem" else 0
                    if (p == anchor and q == other) or (limit and anchor <= p < anchor + limit
                                                       and q - other == p - anchor):
                        reference = {"symbol": label, "offset": p - anchor, "kind": "state"}
                        break
                if reference is None:
                    for start, length, label in objects:
                        if not start <= p < start + length:
                            continue
                        other_start = q - (p - start)
                        i, j = start - build[0], other_start - target[0]
                        if (0 <= i <= len(build[3]) - length and 0 <= j <= len(target[3]) - length
                                and build[3][i:i + length] == target[3][j:j + length]):
                            reference = {"symbol": label, "bytes": length, "offset": p - start}
                            break
                        if label == "sSpecialDates" and length == 96 and p == start:
                            dates = compare_special_dates(
                                build[3], target[3], i, j, objects, build[0], target[0])
                            if dates:
                                reference = {"symbol": label, **dates, "kind": "structured_data"}
                                break
                if reference is None and (p & 1) == (q & 1) and p & ~1 in functions:
                    local, other = p & ~1, q & ~1
                    if 0 <= other - target[0] < len(target[3]):
                        reference = {"symbol": functions[local][0][1], "kind": "code"}
                        code_refs.append((local, other))
                if reference is not None:
                    references.append(reference)
                    left[offset:offset + 4] = right[offset:offset + 4] = bytes(4)
            if left != right:
                continue
            matched.append({"symbol": name, "build": hex(address), "target": hex(destination),
                            "bytes": size, "call_sites": len(left_calls), "references": references})
            for local, other in code_refs:
                enqueue(local, other)
            for (_, local), (_, other) in zip(left_calls, right_calls):
                if local in functions and 0 <= other - target[0] < len(target[3]):
                    enqueue(local, other)
                else:
                    external[local].add(other)
            found = True
            break
        if not found:
            unmatched.append({"build": hex(address), "target": hex(destination),
                              "symbols": [name for _, name in choices]})
    external_conflicts = [{"build": hex(a), "targets": [hex(x) for x in sorted(v)]}
                          for a, v in sorted(external.items()) if len(v) > 1]
    return {"root_targets": len(roots), "visited_targets": len(known), "matched_bodies": matched,
            "unmatched_targets": unmatched, "mapping_conflicts": conflicts,
            "external_targets": [{"build": hex(a), "targets": [hex(x) for x in sorted(v)]}
                                 for a, v in sorted(external.items())],
            "external_mapping_conflicts": external_conflicts,
            "scope": "Overlay 6 bodies, call displacements, referenced objects and anchored state "
                     "references are compared. External callees and runtime behavior remain separate."}
