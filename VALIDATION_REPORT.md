# Validation Report

## Completed

- The clean US Rev 0 ROM supplied in the project folder hashes to `ce81046eda7d232513069519cb2085349896dec7`, matching the documented upstream base hash. It is not in Git.
- The unmodified upstream checkout built as both US Rev 1 and US Rev 0, with exact matches to documented hashes `0862ec35b24de5c7e2dcb88c9eea0873110d755c` and `ce81046eda7d232513069519cb2085349896dec7`, respectively. The build directory currently contains Rev 0.
- The official v1.3.0 Complete patch was applied to the supplied clean ROM. The generated reference remains outside Git and hashes to `d4ee068b7e0a19a848436369f145e3154afe13ca`.
- A reusable NitroFS inventory/diff script and NARC member comparison script are in `tools/renegade/`. Raw outputs are stored outside Git under `../reference-material/rom-diff/`.
- Initial clean-to-reference comparison found 30 named NitroFS paths changed; ARM9 differs and ARM7 is byte-identical. Both ROMs have 122 ARM9 overlay records.

## Important limitations

- The latest Fairy batch closes the previous personal-record type-byte gap: all 508 records now match the target exactly. It also adds native Fairy behavior and Pokédex/Battle Hall presentation.
- The rebuilt `resource/eng/zukan/zukan.narc` contains all 130 target members; only members 88, 89, and 90 (Fairy icon, cell, and animation data) differ from the target archive. `git diff --check` passes.
- The rebuilt wild encounter archive contains all 183 target members. All encounter values match; one route 217 entry has 44 trailing zero bytes omitted in the target archive, which the verifier normalizes as padding.
- The latest complete ROM build before the current presentation edits has SHA-1 `f786052b31b4c2c76f1063d454e8ce99a9fb827f`. Refreshing the complete ROM currently stops while rebuilding a native NitroSDK assembly target: host GCC receives the Metrowerks-only `-wrap:sdk` option. Focused archive targets do build; the prior ROM is not output from the current source tree.
- Focused checks: all 508 personal records match target and have zero hatch cycles; 508 learnsets, 508 evolution records, 471 move data records, 501 move effect scripts, 468 move names, 468 descriptions, and 501 animations match exactly. All 183 wild encounter records match semantically (182 byte-exact; one differs only by 44 omitted trailing zero bytes).
- All 1,066 trainer headers and active party payloads match target. The remaining 75 raw `trpoke` member differences are unused/trailing bytes and empty-party padding. Trainer nature is not represented in the native schema, and some target trainer message data remains empty.
- All 446 `pl_item_data.narc` records match target. Ten replacement item icons have matching decompressed image pixels and palette colors, though generated headers/padding differ.
- Title logo palette and tile payload match target; NCGR metadata differs only at offsets 8 and 20. The Fairy battle type icon image matches after decompression, with NCGR metadata differences at offsets 8, 20, and 24–27. Target battle archive member 342 has an invalid FAT range (`165960..166332` beyond a 166316-byte FIMG).

- Aggregate full-ROM comparison is from the prior integrated build; it does not include the latest Fairy battle icon/palette source edit. It also does not normalize all embedded compression, script semantics, NARC ordering, or ARM relocation.
- Initial NARC parsing reports malformed section/FAT bounds for some patched archives, and `fielddata/script/scr_seq.narc` remains unparsed. These are unresolved audit items, not evidence that the game is defective.
- The reference output's ROM header revision byte is 1 although the clean input hash is US Rev 0.
- The native species-data batch imports target stats, catch/experience values, EV yields, held items, friendship, abilities, TM/HM compatibility, types, and zero hatch cycles. The personal-record verifier reports no differing byte positions across all 508 target records.
- Direct Ninja ROM packaging succeeded. The `make` wrapper subsequently failed its two vanilla-only checksum checks, as expected after data changes. Its other three bundled checksum checks passed.
- No emulator executable was available in the container. No boot, playthrough, save migration, or hardware tests have been completed.
- No claim of semantic equivalence, playability, feature coverage, or reconstruction completion is made.

## Still required

Finish remaining item/NPC/event and availability changes; audit maps, gifts/trades, graphics/audio, ARM9 and overlays; resolve the current full-build compiler configuration; rerun the full-ROM differential; test representative runtime progression; and evaluate save compatibility.
