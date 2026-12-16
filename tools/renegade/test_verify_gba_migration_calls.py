import struct
import unittest

from verify_gba_migration_calls import CALLS, EXTERNAL, SIZES, verify


def encode_call(source, target):
    delta = target - source - 4
    if delta % 2 or not -0x400000 <= delta < 0x400000:
        raise ValueError("Unreachable Thumb call")
    return struct.pack("<HH", 0xf000 | ((delta >> 12) & 0x7ff), 0xf800 | ((delta >> 1) & 0x7ff))


def fixture():
    base, ref_base = 0x02200000, 0x02300000
    image, ref = bytearray(), bytearray()
    addresses, ref_addresses = {}, {}
    lines = ["#>02200000 SDK_OVERLAY.main_menu.START (linker command file)"]
    for index, (name, size) in enumerate(SIZES.items()):
        addresses[name], ref_addresses[name] = base + len(image), ref_base + len(ref)
        lines.append(f"  {addresses[name]:08X} {size:08X} .text {name} (source.o)")
        image.extend(bytes([0x11 + index]) * size)
        ref.extend(bytes([0x11 + index]) * size)
        while len(image) % 4:
            image.append(0)
        while len(ref) % 4:
            ref.append(0)
        ref.extend(bytes(4))
    table_addr, ref_table = base + len(image), ref_base + len(ref)
    lines.append(f"  {table_addr:08X} 00000240 .data sGBAToDSSpecies (source.o)")
    table = bytes(range(1, 256)) * 2 + bytes(range(1, 67))
    image.extend(table)
    ref.extend(table)
    lines.append("#>02300000 SDK_OVERLAY.main_menu.END (linker command file)")
    # The table reader also requires all selected table symbols.
    from verify_gba_migration_tables import TABLES
    for name, size in TABLES.items():
        if name != "sGBAToDSSpecies":
            lines.insert(-1, f"  02200000 {size:08X} .data {name} (source.o)")
    for i, name in enumerate(EXTERNAL):
        addresses[name] = ref_addresses[name] = 0x02001000 + i * 0x1000
        lines.append(f"  {addresses[name]:08X} 00000000 .text {name} (source.o)")
    for name, sites in CALLS.items():
        for offset, callee in sites.items():
            a, b = addresses[name] - base + offset, ref_addresses[name] - ref_base + offset
            image[a:a + 4] = encode_call(addresses[name] + offset, addresses[callee])
            ref[b:b + 4] = encode_call(ref_addresses[name] + offset, ref_addresses[callee])
    for buf, addr, origin, table in ((image, addresses["GBAPokemon_ConvertSpeciesToDS"], base, table_addr),
                                     (ref, ref_addresses["GBAPokemon_ConvertSpeciesToDS"], ref_base, ref_table)):
        struct.pack_into("<II", buf, addr - origin + 40, table, table + 2)
    arm = bytearray(0x2000 + 484)
    arm[0x1000:0x1000 + 34] = b"A" * 34
    arm[0x2000:0x2000 + 484] = b"B" * 484
    return ((base, len(image), 0, bytes(image)), (ref_base, len(ref), 0, bytes(ref)),
            (0x02000000, bytes(arm)), "\n".join(lines))


class GBAMigrationCallsTest(unittest.TestCase):
    def test_graph(self):
        build, ref, arm, mapping = fixture()
        result = verify(build, ref, arm, arm, mapping)
        self.assertEqual(len(result["routines"]), 7)
        self.assertEqual(sum(row["calls"] for row in result["routines"].values()), 16)

    def test_rejects_changed_instruction(self):
        build, ref, arm, mapping = fixture()
        damaged = bytearray(ref[3])
        damaged[0] ^= 1
        with self.assertRaises(ValueError):
            verify(build, (*ref[:3], bytes(damaged)), arm, arm, mapping)

    def test_rejects_changed_external(self):
        build, ref, arm, mapping = fixture()
        damaged = bytearray(arm[1])
        damaged[0x2000] ^= 1
        with self.assertRaises(ValueError):
            verify(build, ref, arm, (arm[0], bytes(damaged)), mapping)


if __name__ == "__main__":
    unittest.main()
