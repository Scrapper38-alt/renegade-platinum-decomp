# Pokémon Renegade Platinum – Decompilation Reconstruction

This repository is a source reconstruction snapshot of **Pokémon Renegade
Platinum v1.3.0 Complete**, based on
[pret/pokeplatinum](https://github.com/pret/pokeplatinum)
(base commit `79f40c44924565dc1e88a498db9728f633dabe01`).

> **Note:** This work was created with **OpenAI Codex**. The repository contains
> **no ROMs, no patch files, no save files, no build directories, no toolchain,
> and no reference material**. Building the ROM or applying the patch requires a
> legally obtained clean Pokémon Platinum ROM.

The current state is a **partial reconstruction**. Game data and archives are
largely byte-identical to the reference ROM, but the whole ROM is **not**
byte-identical. A complete natural playthrough, physical DS hardware testing, and
full semantic equivalence remain open. No global completion or equality
percentage is claimed.

## Download / Patch

Under **Releases** (GitHub's download section) there is a patch:

- `renegade-platinum-v1.3.0-reconstruction.xdelta`
- Size: 1,789,579 bytes
- SHA-256: `a970ed11354ce003804f764739aab32a2e5d31b038c13e6738c56fd5460bf211`
- Format: xdelta3 (created with xdelta3 3.1.0)

The patch expects the clean **Pokémon Platinum US Rev 0** ROM (No-Intro 3541)
and produces the reconstruction ROM described here.

| Input | Value |
| --- | --- |
| Clean Platinum ROM | `Pokemon - Platinum Version (USA).nds` |
| Size | 134,217,728 bytes (128 MiB) |
| SHA-1 | `ce81046eda7d232513069519cb2085349896dec7` |
| SHA-256 | `ede62292aa7f7014ff27d42097e769753380531739889c29b968b67b80f80678` |

Apply it (Linux example):

```bash
xdelta3 -d -s "Pokemon - Platinum Version (USA).nds" \
  renegade-platinum-v1.3.0-reconstruction.xdelta pokeplatinum.us.nds
```

The resulting ROM must have exactly these values:

| Output | Value |
| --- | --- |
| File | `pokeplatinum.us.nds` |
| Size | 134,217,728 bytes (128 MiB) |
| SHA-1 | `7e5e334475a1bacd8811ae4b6e21c664147639a0` |
| SHA-256 | `e890e2a285dd96f56ab51e5bab3cf3c715f26e4995618200a66418b344a84e19` |
| Header | Title `POKEMON PL`, code `CPUE`, revision 1 |

After creating the patch, it was applied to the clean ROM and checked with
`cmp` against the build; the result is byte-identical to the build.

## Byte Equality and Remaining Differences

The final build (`build-verify-final/pokeplatinum.us.nds`, SHA-1
`7e5e334475a1bacd8811ae4b6e21c664147639a0`) was compared with the reference ROM
(Renegade Platinum v1.3.0 Complete, SHA-1
`d4ee068b7e0a19a848436369f145e3154afe13ca`, SHA-256
`c76667d191a8c9032ced5650ba87206d5286102c83fb85bb7226484283bbf72c`,
size 104,923,028 bytes).

### What Is Byte-Identical

| Area | Result |
| --- | --- |
| NitroFS files outside overlays | **339/339 byte-identical** |
| NARC archives | **214/214 archives raw byte-identical** |
| Valid NARC members | **53,301/53,301 byte-identical** (100%) |
| Changed NARC members relative to clean Platinum | **6,492/6,492 byte-identical** |
| Changed script members in `scr_seq.narc` | **215/215 byte-identical** |
| File paths / FAT mapping | 0 missing or extra file IDs, 0 path mismatches, 0 differences in other non-NARC files |
| ARM7 | **byte-identical** |

The 53,301 valid NARC members include 32 entries that lie beyond the declared
GMIF length but inside the actual NitroFS file. The comparison respects those
file bounds because the game reads members via FAT offsets. There are no target
entries outside the files and no invalid target entries left.

### What Is Not Byte-Identical

| Area | Result / Cause |
| --- | --- |
| Whole ROM | **Not byte-identical.** Different SHA-1/SHA-256 hashes and different file size (build 128 MiB, reference ~100 MiB). |
| Header / secure area | Both headers report revision 1. The secure-area checksum was recalculated after packing: build `60eb`, reference `f8b8`. Header/startup checks pass 31/31. |
| ARM9 | Raw-different. All 94/94 identified ARM9 patch groups relative to clean Platinum are accounted for; 6 data symbols totaling 15,078 bytes match exactly. Selected routines match after call-address normalization, but all ARM9 code is not proven semantically identical. In the encounter call graph, 554/643 ARM9 targets (86.16%) are accounted for and 89 remain open. |
| Overlays | 6/122 overlays are raw byte-identical, **116/122 differ raw**. Overlay metadata (including load addresses) differs for 121/122 entries. Of 924 named overlay symbols, 761 are accounted for, 158 are unresolved, and 3 are excluded. |
| Overlays 61, 66, and 97 | These three overlays have different lengths in the build than in the reference and clean Platinum ROM: 61 is 96 bytes shorter, 66 is 32 bytes shorter, and 97 (main menu/GBA migration) is 1,280 bytes shorter. The difference comes from the decomp build, not from a Renegade-specific change. |
| Raw overlay diagnostics | Among the 114 same-length overlays unchanged between clean Platinum and the reference, 2,190,252 bytes are directly equal; 167,052 bytes are Thumb calls with identical absolute targets, 51,832 bytes are possible internal pointer relocations, 34,564 bytes are unresolved call patterns, and 10,892 bytes are other unexplained differences. This is pattern analysis over mixed code/data regions, not a semantic proof. |
| Compressed/animated containers | All 501/501 FAT-addressed animation members match; the GMIF size field of `wazaeffect/we.arc` differs in two bytes (the reference declares 1,104 bytes fewer than the physical file; the build keeps the regular archive header). |

**Why do the hashes differ?** On the one hand, because of the intentionally
recalculated secure-area/header checksums and the different ROM size/layout; on
the other hand, because of the Metrowerks build of ARM9 and the overlays:
addresses, relocations, linker layout, and some generated code differ raw. The
NitroFS game data is separate from that and is listed individually above.
`audit_rom_equivalence.py` therefore intentionally exits with status 1 even
though all valid NARC payloads match.

## What Was Tested

Detailed individual evidence is in [PROGRESS.md](PROGRESS.md),
[VALIDATION_REPORT.md](VALIDATION_REPORT.md),
[RECONSTRUCTION_MANIFEST.md](RECONSTRUCTION_MANIFEST.md), and
[RECONSTRUCTION_MANIFEST.json](RECONSTRUCTION_MANIFEST.json). The following
summarizes the tested scope; it is **not** a global gameplay-equality rating.

### Build and Structure

- Fresh source build with QEMU/Metrowerks and local dependencies:
  **14,018/14,018 build steps** succeeded. The build was reproducibly
  byte-identical to its previous build (SHA-1
  `5634ae9a503dd593e70f9e4a2f0727975f522ecb`, before the final CRC adjustment).
- Final build after recalculating the secure ROM checksum:
  **31/31 startup/header checks**, **23/23 structural checks**,
  **7/7 tool tests**, and `make check` with 23/23 checks, 214 archives, and
  53,301 members passed.
- Standalone build check: no ROM or patch files in the declared Ninja dependency
  graph (declared inputs only; no full runtime monitoring of external tools).
- Changed-binary audit: **1,568/1,568 changed tracked binary files** are valid
  PNGs or associated 4-byte sprite keys (1,067 PNGs, 501 keys).
- `make check` and tool tests verify structure, header, file bounds, overlay
  table, and NARC layout; they do not replace a full functional proof.

### Data, Graphics, and Code Comparisons

- **ROM comparison:** 214/214 NARC archives raw byte-identical, 53,301/53,301
  valid members byte-identical, 0 path/file/non-NARC differences; ARM7 equal,
  ARM9 and 116/122 overlays raw-different.
- **Scripts:** 215/215 changed script members byte-identical; all valid entries
  checked, no missing target indices.
- **Trainer graphics:** 525/525 members of `trfgra.narc` byte-identical.
- **Battle/engine routines (after address normalization or execution):**
  - Type effectiveness: 708/708 instruction bytes, 990 type-table bytes, and
    **5,832/5,832** attacking/defending type combinations in compiled code.
  - Damage calculation: 3,128/3,128 bytes, 12/12 direct helpers (3,266 bytes),
    9/9 second-level helpers (730 bytes), 3/3 third-level helpers (474 bytes).
  - Critical hits: 268/268 bytes, 5/5 rates, 5 direct overlay helpers.
  - Save table: 38/38 IDs/block mappings and 76/76 callback bodies.
  - Encounter graph: 37/37 native routines, 47 external ARM9 routines
    byte-identical, 7/7 overlay-6 helpers; 554/643 ARM9 targets accounted for.
  - Hidden Power: **16,384/16,384** field cases, **16,384/16,384** battle cases,
    **16,384/16,384** Trainer AI cases, and **4,096/4,096** AI damage cases.
  - Experience/level: **2,400/2,400** cases, 8 growth tables byte-identical.
  - GTS level lookup: **20,402/20,402** cases; GTS level selection: 23/23
    selections and round trips.
  - Honey trees: 7/7 selection/time routines, 18/18 table entries, 19/19 call
    sites.
  - Walking friendship: 3/3 routines and 30 table bytes after address checks.
  - Wireless distribution: 66,564 state/argument pairs.
  - Other tested areas: abilities, evolution, trainer parties, Trainer AI, item
    effects, critical hits, money loss, damage variance, save/battle/item tables,
    and numerous relocated pointers and call targets.
- **Availability/source audits:** 48/48 selected item-based evolution rules have
  at least one visible, scripted, or shop candidate; 30/48 have a hidden-location
  candidate and 26/48 a shop candidate. This does not verify story conditions or
  actual reachability.

### Emulator and Runtime Tests (melonDS DS 1.4.0)

- **Intro smoke test:** build, packed intermediate, and reference each ran
  16,000 frames with identical inputs; **5/5 video checkpoints** matched and
  there were no RAM writes.
- **Save compatibility:** reference and build saves load and save in both
  directions; 9/9 checked categories, valid checksums. PC test preserved
  540/540 slots. PC settings and box names: 10/10 categories in each direction.
- **Story/game sections with prepared saves:** including starter selection,
  Sandgem lab/parcel, Route 202 (including catching tutorial), Route 203,
  Oreburgh (mine, gym, Roark), Eterna (HM01, gym/Gardenia, Galactic Building,
  Jupiter, Moon Stone, fossil gift), gyms (8/8 leaders won in both ROMs), league
  (5/5 battles including Cynthia; with fixed clock mode a prepared run produced a
  byte-identical save), Steven postgame (10/10 categories and byte-identical
  saves in one run without seed injection), Mewtwo, Ho-Oh, Giratina, fossil
  revival (7/7), item/trade/stone evolutions (45/45 positive item cases, 13/13
  trade alternatives, 7/7 Eevee branches), egg/step and friendship mechanics,
  GTS level display, Pal Park, Veilstone scenes, and other targeted flows.
- **Known open or differing runtime observations:**
  - One Veilstone storage-key scene run had 2/4 differing frame samples
    (784/98,304 = 0.80% and 860/98,304 = 0.87% pixels, upper-right region). A
    control run of the same reference ROM also differed at other frames; the
    cause is unknown.
  - In Route 202 tutorial/training runs, different inputs were needed; three
    variables, one flag, HP, experience, and friendship differed. The cause is
    open.
  - In some battles (e.g., the Route 203 rival), turn counts/PP differed; in some
    saves, daily random values (daily level, villa visitor/message) differed and
    are reported separately.
  - An archived Route 202 wild-encounter run could not be reproduced from the
    preserved inputs/saves; the random-encounter difference is not fully
    resolved.
  - No complete natural playthrough, no physical DS hardware test, and no full
    audio playback verification.
  - ARM9 and 116/122 overlays are raw-different; full semantic equivalence is not
    proven.

## Building

Standard prerequisites are in [INSTALL.md](INSTALL.md). The Renegade build
recalculates the secure ROM area and header checksums after packing. If the
encryption start changes, the build stops for review. The final file is
`pokeplatinum.us.nds`; `pokeplatinum.us.packed.nds` is an intermediate file.

After setting up the prerequisites, `make` builds the US revision 0
reconstruction by default. The ROM is then at `build/pokeplatinum.us.nds`.
Alternatively:

```bash
tools/renegade/build_reconstruction.sh
```

The helper uses QEMU by default and creates `build-reconstruction`. With
`--native` it selects the native Metrowerks compiler; `BUILD_JOBS` controls
parallelism. If `.toolchain/root` exists, the helper uses the local Fedora
toolchain. The helper does not download any ROM or patch.

For a QEMU environment, `MW_QEMU` and `MW_SYSROOT` apply; Metroskrew SDK files
must be installed under `tools/metroskrew` and Meson subprojects must exist
locally. A fresh build from a clean copy:

```bash
python3 tools/scripts/lsfgen.py platinum.us/main.lsf.in --prefix-dir main.nef.p/ \
  --dest-lsf platinum.us/main.lsf --dest-c src/meson.build
meson setup build-clean --cross-file meson/cross_qemu.ini --native-file meson/native.ini -Drevision=0
ninja -C build-clean pokeplatinum.us.nds
```

For US Rev 0, `-Drenegade_header=true` (default) selects the reference header
revision; `-Drenegade_archive_headers=true` (default) sets the GMIF length
fields of the three affected archives to match the reference. Setting
`-Drenegade_header=false` or `-Drenegade_archive_headers=false` disables those
adjustments. Details on toolchain workarounds, `make check`,
`make check-standalone`, and comparison tools are in
[ARCHITECTURE.md](ARCHITECTURE.md) and [VALIDATION_REPORT.md](VALIDATION_REPORT.md).

## Comparison Tools and Repository Rules

- `tools/renegade/audit_rom_equivalence.py BUILD_ROM REFERENCE_ROM --output report.json`
  compares file IDs, NARC payloads, and raw overlay data.
- `tools/renegade/audit_all_narcs.py TARGET_NITROFS REBUILT_NITROFS --output report.json`
  compares valid NARC members.
- `tools/renegade/audit_overlay_relocations.py CLEAN_ROM BUILD_ROM REFERENCE_ROM --output report.json`
  analyzes overlay differences.
- `tools/renegade/run_libretro.py CORE_SO ROM --frames 16000 --inputs tools/renegade/intro_smoke_inputs.json --output test-output`
  runs the intro smoke test with a separately installed DS libretro core
  (e.g., melonDS DS).
- Base ROMs, reference ROMs, patches, save files, build outputs, toolchains, and
  test artifacts do **not** belong in version control and are excluded in
  `.gitignore`.

## Repository Content and Copyright Check

A full Git history and tree check confirmed that the repository contains **no**
playable ROM images, no patched ROMs, no xdelta/BPS/IPS patch files, no save
files, no private keys/tokens, and no toolchain or Metroskrew SDK files. The
largest stored blob is a 16 MB NARC archive from the upstream decompilation; no
history blob reaches ROM size.

However, this is a decompilation project: like the upstream
`pret/pokeplatinum` repository, it necessarily contains **copyrighted game data
and assets** derived from Pokémon Platinum and Renegade Platinum, including NARC
archives, the SDAT sound data, graphics/PNGs, sprite data, models, music/MIDI and
WAV files, text, and modified Renegade assets. The repository is therefore **not
copyright-free**. It does not contain the full ROM and cannot be played on its
own; users must supply their own legally obtained ROM for building or patching.
The patch itself is distributed separately under Releases.

## Sources and Credits

- Pokémon and Pokémon Platinum belong to their respective copyright holders.
- Renegade Platinum was created by **Drayano**.
- The decompilation foundation is [pret/pokeplatinum](https://github.com/pret/pokeplatinum).
- Emulator tests use a separately provided
  [melonDS DS core](https://docs.libretro.com/library/melonds_ds/).
- This state was created with **OpenAI Codex**.
- This repository contains no ROMs and is not a standalone playable game.
