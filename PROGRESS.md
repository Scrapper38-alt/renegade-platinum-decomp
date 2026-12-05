# Reconstruction Progress

## Current state

- Reconstruction target: Pokémon Renegade Platinum v1.3.0 Complete, English.
- Upstream: `pret/pokeplatinum`, cloned at `79f40c44924565dc1e88a498db9728f633dabe01`.
- Working branch: `codex/renegade-platinum-reconstruction`.
- The checkout contains the reconstruction status documents; no gameplay source files have been changed.
- Upstream README and INSTALL instructions were reviewed. On this commit, `make` is the documented build command and the expected upstream ROM hashes are `0862ec35b24de5c7e2dcb88c9eea0873110d755c` (US Rev 1) and `ce81046eda7d232513069519cb2085349896dec7` (US Rev 0).

## Baseline build and reference ROM

- A clean Pokémon Platinum US Rev 0 ROM is available in the workspace as `../Pokemon - Platinum Version (USA).nds`; SHA-1 `ce81046eda7d232513069519cb2085349896dec7` matches the upstream Rev 0 hash exactly. Do not add it to Git.
- System `make`, compilers, and `sudo` are unavailable, so task-local Fedora build tools were unpacked under `.toolchain/` without changing upstream source. The upstream build completed successfully as US Rev 1.
- `build/pokeplatinum.us.nds` SHA-1 is `0862ec35b24de5c7e2dcb88c9eea0873110d755c`, an exact match to the upstream documented US Rev 1 hash.
- The official v1.3.0 patch was applied to the clean US Rev 0 ROM. Reference ROM SHA-1: `d4ee068b7e0a19a848436369f145e3154afe13ca`. Both clean and patched ROMs remain outside Git.
- The official `RenegadePlatinumV130.zip` package was downloaded from Drayano's linked Google Drive folder. Its SHA-256 is `6f66647d134b19369157876879ef9a90458dba0e94208e896d87818cbf55ce8b`. It is stored outside the Git checkout at `../reference-material/official-release/`. The package contains xdelta patches and documentation; the official documentation, changelog, patch readmes, and patching guide have been extracted beside it.
- Direct Pastebin downloads return HTTP 403, but the official package's copies of those documents were acquired successfully. The community wiki remains available for cross-checking.

## Acquired sources

- Upstream source repository: `pokeplatinum/` at the commit above.
- Community documentation repository: `../renegade-platinum-wiki/`, commit `7e8956b8f138deaece1ed9c3ee7be22dc1437438`. It contains v1.3.0 text documents for Pokémon, moves, types, evolution, trainers, wild Pokémon, items, NPCs, trades, special events, FAQs, and changelog, plus location reference pages. These are secondary sources pending comparison with Drayano's release package.
- The brief's PokéDaisy URL, `lidor30/pokedaisy`, returned GitHub 404 during clone attempt; research is pending.

## Differential progress

- Built the unmodified upstream source as US Rev 1 and US Rev 0 and verified exact documented SHA-1 values for both revisions.
- Applied the official patch to the user-provided clean Rev 0 ROM; the reference ROM is outside Git.
- Added `tools/renegade/nds_diff.py` and `tools/renegade/narc_diff.py`. Initial raw comparison found 30 named NitroFS paths changed; ARM9 differs, ARM7 matches. NARC member analysis is partial and flags malformed bounds for some archives.
- Implemented zero egg cycles and imported target stats, catch/experience values, EV yields, held items, friendship, abilities, and TM/HM compatibility into native species JSON. Rebuilt ROM matches the target personal NARC at every byte except 60 type bytes (14 at offset 6, 46 at offset 7); all 508 records were checked. Direct Ninja packaging succeeds; vanilla checksum checks are expected to fail after game data changes.
- Added category inventories: `INVENTORY_POKEMON_MOVES.md`, `INVENTORY_TRAINERS.md`, and `INVENTORY_WORLD_ITEMS.md`.
- Wrote `RECONSTRUCTION_MANIFEST.md`, `VALIDATION_REPORT.md`, and `ARCHITECTURE.md`; all state clearly that implementation and semantic/runtime validation remain incomplete.

## Next steps

1. Complete parsing/normalization of every changed NARC, the ARM9, and changed overlays; explain archive bounds anomalies.
2. Implement target Fairy types, type matchups and presentation; reconstruct all other Pokémon learnsets and evolution changes from official docs plus reference-ROM data.
3. Continue trainers, encounters, items, events, battle engine, graphics, and audio in native data/code batches with comparisons after each batch.
4. Test runtime milestones and save migration; report all remaining differences without claiming unsupported equivalence.

## Current implementation status

No gameplay implementation has started. No reconstruction changes have been made to upstream source files. The baseline build is verified and the official patched reference ROM is available outside Git.
