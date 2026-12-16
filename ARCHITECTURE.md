# Reconstruction Architecture Notes

This checkout is the `pret/pokeplatinum` decompilation at commit `79f40c44924565dc1e88a498db9728f633dabe01`. The reconstruction keeps game logic and data in the repository's native structures so the normal build pipeline can produce a standalone DS ROM. Reference ROMs and generated comparison artifacts stay outside Git.

## Native data paths

- Species records, evolutions, and learnsets: `res/pokemon/<species>/data.json`, compiled by `speciesproc`.
- Moves and effects: `res/moves/<move>/data.json`, move scripts, and battle engine code under `src/battle/`.
- Trainer definitions and parties: `res/trainers/data/*.json`, compiled by `trainerproc`; rematch selection is also controlled by field scripts.
- Wild encounters: per-map `res/field/maps/<map>/encounters.json`, compiled by `encounterproc`.
- Items: `res/items/data/*.json`; shop stocks, item placements, and event rewards are usually in map scripts/events.
- Trades: `res/npc_trades/*.json`; static gifts, progression, NPC behavior, and legendary events are map event/script logic.
- Graphics, sound, text, and archives live under `res/` and are converted by repository tooling.

## Local differential tooling

`tools/renegade/nds_diff.py` inventories NitroFS paths, ARM9/ARM7 hashes, and overlay records, and can extract a ROM's named NitroFS files. `tools/renegade/narc_diff.py` compares NARC members by index while recording invalid table bounds. `import_encounters.py` converts target encounter records into editable map JSON; `verify_encounters.py` checks the rebuilt archive and ignores only omitted trailing zero padding. They are audit/import tools, not general semantic validators. See `../reference-material/rom-diff/` for the latest local outputs.

## Build environment

For the Renegade US build, `tools/renegade/fix_secure_crc.py` updates the
secure-area and header CRCs after packing. It verifies the unchanged first
0x800 ARM9 bytes and uses the stock CPUE encrypted/decrypted CRC difference.
The remaining bytes in the 0x4000-byte secure area are included in the CRC.
If the encryption prefix changes, the build stops because a new encrypted CRC
calculation is required. The `.packed.nds` file is an intermediate artifact.

The repository build was verified against its published US Rev 1 checksum using a task-local Fedora toolchain unpacked under `.toolchain/` because system package installation is unavailable in this container. The clean Rev 0 input and patched reference must remain outside source control. For standard development environments, follow upstream `INSTALL.md`; build Rev 0 with `ROM_REVISION=0 make`.


For environments that cannot execute the native i386 tools, `meson/cross_qemu.ini`
uses `tools/renegade/mw_qemu.py` to run the same SDK compiler, assembler and
linker under QEMU. The runner reads the SDK version mappings from
`tools/metroskrew` and supplies the SDK include and library paths. Configure
`MW_QEMU` and `MW_SYSROOT` as described in README.md.

`tools/renegade/reconstruct_field_script.py` translates supported fixed width
commands and movement actions into editable native macros. Build and compare
the resulting archive member against the reference before accepting a
reconstruction. Scripts with embedded data or unsupported commands require
manual work.
