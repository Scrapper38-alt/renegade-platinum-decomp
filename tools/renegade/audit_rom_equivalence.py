#!/usr/bin/env python3
"""Compare ROM file IDs and NARC payloads, retaining unresolved binary differences."""
import argparse
import json
from pathlib import Path

from narc_diff import parse_narc
from nds_diff import rom_inventory


def audit(build_path, target_path):
    build, target = (rom_inventory(path) for path in (build_path, target_path))
    left = {row["id"]: row for row in build["files"]}
    right = {row["id"]: row for row in target["files"]}
    overlay_ids = {}
    for kind, rows in target["overlays"].items():
        for row in rows:
            overlay_ids[row["file_id"]] = f'{kind}:{row["overlay_id"]}'
    report = {"missing_file_ids": [], "extra_file_ids": [], "path_mismatches": [],
              "non_narc_differences": [], "narc_differences": [], "overlay_differences": []}
    totals = {"common_narcs": 0, "target_valid_members": 0, "matching_members": 0,
              "invalid_target_entries": 0, "members_beyond_declared_image": 0}
    with build_path.open("rb") as a, target_path.open("rb") as b:
        def payload(stream, row):
            stream.seek(row["offset"])
            return stream.read(row["size"])

        for file_id in sorted(left.keys() | right.keys()):
            x, y = left.get(file_id), right.get(file_id)
            if x is None:
                report["missing_file_ids"].append(file_id)
                continue
            if y is None:
                report["extra_file_ids"].append(file_id)
                continue
            if x["path"] != y["path"]:
                report["path_mismatches"].append({"id": file_id, "build": x["path"], "target": y["path"]})
            label = {"id": file_id, "path": y["path"]}
            if file_id in overlay_ids:
                if x["sha256"] != y["sha256"]:
                    report["overlay_differences"].append({**label, "overlay": overlay_ids[file_id]})
                continue
            native, original = payload(a, x), payload(b, y)
            if not (native.startswith(b"NARC") and original.startswith(b"NARC")):
                if native != original:
                    report["non_narc_differences"].append(label)
                continue
            nm, ni, _ = parse_narc(native, use_file_bounds=True)
            tm, ti, issues = parse_narc(original, use_file_bounds=True)
            nh = {r["index"]: r["sha256"] for r in nm}
            th = {r["index"]: r["sha256"] for r in tm}
            missing = sorted(th.keys() - nh.keys())
            different = sorted(i for i in th.keys() & nh.keys() if th[i] != nh[i])
            extra = sorted(nh.keys() - th.keys())
            beyond = []
            if any(i.get("section") in ("GMIF", "FIMG") and i["declared_size"] < i["available_size"]
                   for i in issues):
                declared, _, _ = parse_narc(original)
                beyond = sorted(th.keys() - {r["index"] for r in declared})
            totals["common_narcs"] += 1
            totals["target_valid_members"] += len(th)
            totals["matching_members"] += len(th) - len(missing) - len(different)
            totals["invalid_target_entries"] += len(ti)
            totals["members_beyond_declared_image"] += len(beyond)
            if native != original or missing or different or extra or ti or ni:
                report["narc_differences"].append({
                    **label, "raw_equal": native == original, "missing": missing, "different": different,
                    "extra": extra, "invalid_target": ti, "invalid_build": ni, "beyond_declared": beyond})
    overlay_metadata = {}
    for kind in ("arm9", "arm7"):
        def metadata(image):
            return {r["overlay_id"]: {k: v for k, v in r.items() if k != "file_sha256"}
                    for r in image["overlays"][kind]}
        x, y = metadata(build), metadata(target)
        overlay_metadata[kind] = [
            {"id": i, "build": x.get(i), "target": y.get(i)}
            for i in sorted(x.keys() | y.keys()) if x.get(i) != y.get(i)
        ]
    return {"build": str(build_path), "target": str(target_path), "headers": [build["header"], target["header"]],
            "arm9_equal": build["arm9"]["sha256"] == target["arm9"]["sha256"],
            "arm7_equal": build["arm7"]["sha256"] == target["arm7"]["sha256"],
            "narc_totals": totals, "overlay_metadata_differences": overlay_metadata, **report,
            "scope": "NARC members are compared by index within actual file bounds. Overlay code, "
                     "container semantics and runtime behavior require separate checks."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build", type=Path)
    parser.add_argument("target", type=Path)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    result = audit(args.build, args.target)
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({**result["narc_totals"],
                      "non_narc_differences": len(result["non_narc_differences"]),
                      "overlay_differences": len(result["overlay_differences"]),
                      "path_mismatches": len(result["path_mismatches"])}, indent=2))
    # A zero exit must not imply that differing executable code was verified.
    # Matching NARC payloads alone cannot establish engine equivalence.
    if (not result["arm9_equal"] or not result["arm7_equal"] or result["overlay_differences"]
            or any(result["overlay_metadata_differences"].values())
            or result["headers"][0] != result["headers"][1]
            or result["missing_file_ids"] or result["extra_file_ids"] or result["path_mismatches"]
            or result["non_narc_differences"]
            or result["narc_totals"]["invalid_target_entries"]
            or any(r["invalid_build"] or r["missing"] or r["different"] or r["extra"]
                   for r in result["narc_differences"])
            or result["narc_totals"]["matching_members"] != result["narc_totals"]["target_valid_members"]):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
