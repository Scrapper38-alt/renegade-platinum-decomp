# Validation Report

## Completed

- The clean US Rev 0 ROM supplied in the project folder hashes to `ce81046eda7d232513069519cb2085349896dec7`, matching the documented upstream base hash. It is not in Git.
- The unmodified upstream checkout built as both US Rev 1 and US Rev 0, with exact matches to documented hashes `0862ec35b24de5c7e2dcb88c9eea0873110d755c` and `ce81046eda7d232513069519cb2085349896dec7`, respectively. The build directory currently contains Rev 0.
- The official v1.3.0 Complete patch was applied to the supplied clean ROM. The generated reference remains outside Git and hashes to `d4ee068b7e0a19a848436369f145e3154afe13ca`.
- A reusable NitroFS inventory/diff script and NARC member comparison script are in `tools/renegade/`. Raw outputs are stored outside Git under `../reference-material/rom-diff/`.
- Initial clean-to-reference comparison found 30 named NitroFS paths changed; ARM9 differs and ARM7 is byte-identical. Both ROMs have 122 ARM9 overlay records.

## Important limitations

- The comparison is currently byte-level. It does not normalize embedded compression, script semantics, resource palettes, NARC ordering, or ARM relocation.
- Initial NARC parsing reports malformed section/FAT bounds for some patched archives, and `fielddata/script/scr_seq.narc` remains unparsed. These are unresolved audit items, not evidence that the game is defective.
- The reference output's ROM header revision byte is 1 although the clean input hash is US Rev 0.
- The first native data change is implemented: all 508 species/form records now have zero hatch cycles. The rebuilt ROM differs from clean only in `poketool/personal/pl_personal.narc`; 507 archive members changed.
- `tools/renegade/verify_hatch_cycles.py` confirmed all 508 built personal records have hatchCycles=0 and the 507 changed records differ from clean only at byte 17.
- Direct Ninja ROM packaging succeeded. The `make` wrapper subsequently failed its two vanilla-only checksum checks, as expected after data changes. Its other three bundled checksum checks passed.
- No emulator boot, playthrough, save migration, or hardware tests have been completed.
- No claim of semantic equivalence, playability, feature coverage, or reconstruction completion is made.

## Still required

Normalize all changed archive members and compressed resources; analyze ARM9/overlay diffs against source; implement remaining documented and discovered changes in native data, code, scripts, and assets; rebuild in batches; compare every target data category; test representative runtime progression; and evaluate save compatibility.
