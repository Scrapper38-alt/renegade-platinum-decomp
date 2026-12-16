#!/usr/bin/env python3
"""Compare the three Renegade NARC containers directly in NitroFS."""
import argparse
import hashlib
import json
from pathlib import Path
import struct

from narc_diff import parse_narc
from nds_diff import rom_inventory

ARCHIVES = ("battle/graphic/pl_batt_obj.narc", "data/mmodel/mmodel.narc", "wazaeffect/we.arc")


def verify(build, reference):
    inventories = [{row["path"]: row for row in rom_inventory(path)["files"]}
                   for path in (build, reference)]
    results = []
    with build.open("rb") as a, reference.open("rb") as b:
        for name in ARCHIVES:
            payloads = []
            for stream, inventory in zip((a, b), inventories):
                row = inventory[name]
                stream.seek(row["offset"])
                payloads.append(stream.read(row["size"]))
            _, invalid, _ = parse_narc(payloads[1], use_file_bounds=True)
            cursor = struct.unpack_from("<H", payloads[1], 12)[0]
            while payloads[1][cursor:cursor + 4] not in (b"GMIF", b"FIMG"):
                size = struct.unpack_from("<I", payloads[1], cursor + 4)[0]
                if size < 8:
                    raise ValueError("Invalid section size")
                cursor += size
                if cursor + 8 > len(payloads[1]):
                    raise ValueError("Missing GMIF")
            size = struct.unpack_from("<I", payloads[1], cursor + 4)[0]
            results.append({"path": name, "exact": payloads[0] == payloads[1],
                            "invalid_members": len(invalid),
                            "bytes_after_declared_gmif": len(payloads[1]) - cursor - size,
                            "sha256": hashlib.sha256(payloads[1]).hexdigest()})
    return results


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build", type=Path)
    parser.add_argument("reference", type=Path)
    args = parser.parse_args()
    results = verify(args.build, args.reference)
    print(json.dumps(results, indent=2))
    if not all(row["exact"] and not row["invalid_members"] for row in results):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
