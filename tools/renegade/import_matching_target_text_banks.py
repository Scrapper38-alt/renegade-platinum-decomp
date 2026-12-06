#!/usr/bin/env python3
"""Import target text into native JSON banks without shifting existing IDs.

Banks with more target messages can be imported with --append-messages. New
indices receive deterministic symbols; banks with fewer target messages stay
untouched so existing source references cannot disappear.
"""

from __future__ import annotations

import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

from import_encounters import narc_members


def bank_names(path: Path) -> list[str]:
    return [
        line.split()[0].lower().removeprefix("text_bank_")
        for line in path.read_text(encoding="utf-8").splitlines()
        if line.strip() and not line.startswith("#")
    ]


def json_indent(text: str) -> int:
    match = re.search(r"^( +)\"(?:key|messages)\":", text, re.MULTILINE)
    return len(match.group(1)) if match else 4


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("clean", type=Path, help="clean Platinum msgdata/pl_msg.narc")
    parser.add_argument("target", type=Path, help="Renegade Platinum msgdata/pl_msg.narc")
    parser.add_argument("--root", type=Path, default=Path.cwd())
    parser.add_argument("--bank-list", type=Path, default=Path("generated/text_banks.txt"))
    parser.add_argument("--msgenc", type=Path, default=Path("build/tools/msgenc/msgenc"))
    parser.add_argument("--charmap", type=Path, default=Path("tools/msgenc/charmap.txt"))
    parser.add_argument(
        "--append-messages",
        action="store_true",
        help="append new target messages with generated symbols when the target bank is larger",
    )
    parser.add_argument("--report", type=Path)
    args = parser.parse_args()

    root = args.root.resolve()
    names = bank_names(root / args.bank_list)
    clean_members = narc_members(args.clean.read_bytes())
    target_members = narc_members(args.target.read_bytes())
    if len(names) != len(clean_members) or len(names) != len(target_members):
        raise SystemExit(
            f"bank list has {len(names)} entries; clean/target archives have "
            f"{len(clean_members)}/{len(target_members)} members"
        )

    report = {
        "imported": [],
        "skipped_count_mismatch": [],
        "skipped_missing_source": [],
    }
    tmp_root = root / ".toolchain/tmp"
    tmp_root.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="matching-target-text-", dir=tmp_root) as tmp_name:
        tmp = Path(tmp_name)
        for index, (clean_blob, target_blob, name) in enumerate(
            zip(clean_members, target_members, names)
        ):
            if clean_blob == target_blob:
                continue
            source_path = root / "res/text" / f"{name}.json"
            if not source_path.exists():
                report["skipped_missing_source"].append({"index": index, "bank": name})
                continue

            source_text = source_path.read_text(encoding="utf-8")
            source = json.loads(source_text)
            indent = json_indent(source_text)
            target_binary = tmp / f"bank_{index}.bin"
            target_json = tmp / f"bank_{index}.json"
            target_binary.write_bytes(target_blob)
            subprocess.run(
                [
                    str((root / args.msgenc).resolve()),
                    "-d",
                    "--json",
                    "-c",
                    str((root / args.charmap).resolve()),
                    str(target_json),
                    str(target_binary),
                ],
                check=True,
                stdout=subprocess.DEVNULL,
            )
            decoded = json.loads(target_json.read_text(encoding="utf-8"))
            source_messages = source.get("messages", [])
            target_messages = decoded.get("messages", [])
            if len(target_messages) < len(source_messages) or (
                len(target_messages) != len(source_messages) and not args.append_messages
            ):
                report["skipped_count_mismatch"].append(
                    {
                        "index": index,
                        "bank": name,
                        "source_messages": len(source_messages),
                        "target_messages": len(target_messages),
                    }
                )
                continue

            source["key"] = decoded["key"]
            messages = [
                dict(target_message, id=source_message["id"])
                for source_message, target_message in zip(source_messages, target_messages)
            ]
            added_messages = []
            if len(target_messages) > len(source_messages):
                existing_ids = {message["id"] for message in source_messages}
                prefix = next(
                    (
                        message["id"].split("_Text_", 1)[0]
                        for message in source_messages
                        if "_Text_" in message["id"]
                    ),
                    f"TextBank{index:03d}",
                )
                for message_index in range(len(source_messages), len(target_messages)):
                    message_id = f"{prefix}_Text_Imported_{message_index:03d}"
                    if message_id in existing_ids:
                        message_id = f"{prefix}_Text_Renegade_{message_index:03d}"
                    existing_ids.add(message_id)
                    messages.append(dict(target_messages[message_index], id=message_id))
                    added_messages.append(message_id)
            source["messages"] = messages
            source_path.write_text(
                json.dumps(source, indent=indent, ensure_ascii=False) + "\n", encoding="utf-8"
            )
            report["imported"].append(
                {
                    "index": index,
                    "bank": name,
                    "messages": len(target_messages),
                    "added_ids": added_messages,
                }
            )

    if args.report:
        report_path = root / args.report
        report_path.parent.mkdir(parents=True, exist_ok=True)
        report_path.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(
        f"Imported {len(report['imported'])} target text banks; "
        f"added {sum(len(x['added_ids']) for x in report['imported'])} new message IDs; "
        f"skipped {len(report['skipped_count_mismatch'])} banks with too few target messages "
        f"and {len(report['skipped_missing_source'])} banks without a native JSON source."
    )


if __name__ == "__main__":
    main()
