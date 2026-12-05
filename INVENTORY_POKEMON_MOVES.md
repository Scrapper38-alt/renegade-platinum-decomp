# Pokémon and move inventory (documentation/source mapping)

## Evidence reviewed

Primary-source files from the official v1.3.0 release package:

- `../reference-material/official-release/extracted/Documentation/PokemonChanges.txt`
- `../reference-material/official-release/extracted/Documentation/MoveChanges.txt`
- `../reference-material/official-release/extracted/Documentation/TypeChanges.txt`
- `../reference-material/official-release/extracted/Documentation/EvolutionChanges.txt`

The observations are based on these release documents, inspection of the clean source at commit `79f40c44924565dc1e88a498db9728f633dabe01`, and a comparison against the user-provided clean and officially patched reference ROMs. Current focused validators report exact target matches for personal records, learnsets, evolutions, move data, move effect scripts, move names/descriptions, and move animations. Broader engine behavior and acquisition/runtime checks remain incomplete.

## Native source mapping

| Data/system | Native source of truth in this checkout | Build/runtime considerations |
| --- | --- | --- |
| Species stats, types, catch rate, base EXP, EV yield, held items, hatch cycles, friendship, growth rate, egg groups, abilities, learnsets, evolutions, Pokédex metadata | One JSON record per species at `res/pokemon/<species>/data.json` (forms have form-specific records); compiled by `tools/dataproc/src/speciesproc.c` | Shared generator emits the species tables and learnsets. The per-species directory also owns sprites, palettes, cries, and sprite metadata, so visual/form differences must be audited separately. |
| Move type, class, power, accuracy, PP, effect/chance, range, priority, flags, contest metadata | `res/moves/<move>/data.json` | Move scripts and animation live alongside the data (`script.s`, `anim.s`). A table-only edit does not necessarily implement an effect or presentation change. |
| Type IDs/names and generated species/evolution enums | `include/constants/types.h`, `include/constants/moves.h`; generated headers are produced during build | Adding Fairy affects enums, resources that index by type, and systems assuming the Gen IV type count. Identify all index-sensitive callers before changing the enum. |
| Battle type effectiveness and type-dependent mechanics | `src/battle/battle_lib.c`, including the matchup table; other battle code and trainer AI also reference type IDs | Fairy needs matchup entries plus a sweep for type-count assumptions and logic using `TYPE_MYSTERY` as a sentinel. A chart-only change is insufficient. |
| Displayed type/move names and graphics | `res/text/pokemon_type_names.json`, move text resources, and battle/Pokédex type-icon resources under `res/graphics/` | Text, icons, Pokédex/move tester graphics, and any type-indexed UI must be checked along with battle logic. |
| Evolution behavior | Per-species `evolutions` arrays in `res/pokemon/*/data.json`, compiled by `speciesproc.c`; evolution methods are enumerated in generated evolution-method headers | New item-triggered and level-up evolution methods may require engine support beyond changing a species record. Confirm `EVO_*` method implementation and trigger semantics. |

## Documented target changes

### Pokémon records

`PokemonChanges.txt` states that all 493 species receive USUM-derived base stats and types, subject to exceptions/custom Complete-version changes; wild held items are updated toward USUM with stated exceptions; every Pokémon receives zero egg cycles; Wingull, Pelipper, and Torkoal gain later-generation abilities; and some ability slots are flipped because trainer Pokémon use the first ability. It separately documents ability, stat, type, move-pool, and other custom deltas, with `(Complete)` and `(Classic)` tags. The requested target is **Complete**, so version-tagged entries must be filtered accordingly.

The document says level-up move lists have been changed for every species and includes per-species sections through #493. It also documents new TM/tutor compatibility and marks some newly available moves with `!!`. This means a sparse patch of only explicitly listed stats or headline species is inadequate: all species records and form variants need comparison or deterministic regeneration.

Concrete baseline evidence: `res/pokemon/bulbasaur/data.json` has the vanilla ability order `Overgrow / None`, 20 hatch cycles, and a vanilla level-up set beginning Tackle at 1, Growl at 3, Leech Seed at 7. The official document’s Bulbasaur section changes abilities to `Chlorophyll / Overgrow`, gives zero egg cycles in the general rules, and lists Vine Whip at 5, Leech Seed at 8, and a different expanded level-up set. The target stats, abilities, hatch cycles, and TM/HM masks have now been imported into native records from the official reference ROM; type IDs remain a follow-up.

### Types and Fairy/battle behavior

`TypeChanges.txt` documents Fairy replacing the formerly unused ??? type; all Pokémon that are Fairy-type in Gen VI onward use Fairy in both Complete and Classic; Rotom appliance forms adopt their Gen V+ secondary types; and the listed custom type changes are Complete-only. The Complete-only table includes (among others) Charizard Fire/Dragon, Ninetales Fire/Fairy, Golduck Water/Psychic, Ampharos Electric/Dragon, Flygon Bug/Dragon, Milotic Water/Fairy, and Luxray Electric/Dark. Preserve the Complete/Classic distinction in any converter or manifest.

`MoveChanges.txt` additionally changes Curse to Ghost, and Charm, Moonlight, and Sweet Kiss to Fairy. Its replacement table maps Barrage→Draining Kiss, Brine→Scald, Constrict→Icicle Crash, Horn Drill→Drill Run, Lunar Dance→Moonblast, Luster Purge→Dazzling Gleam, Mist Ball→Disarming Voice, Sand Tomb→Bulldoze, Submission→Play Rough, Twister→Hurricane, and Volt Tackle→Wild Charge. It says the old move becomes unavailable. These are move-ID/name/resource changes as well as battle-data changes; check references in learnsets, trainers, scripts, move names/descriptions, animations, and move effect scripts.

The same move document specifies per-move numerical and effect changes (for example Cut becomes Grass, 60 power, 100 accuracy, 25 PP, high-crit; Strength becomes 100 power and gains a 10% Attack-raise effect; Rock Climb becomes Rock; Wild Charge is 100 power). It explicitly records Gen IV engine limitations for Draining Kiss recovery (50%), Hurricane confusion (removed), and Scald thaw interaction (enemy thaw removed). Preserve those limitations as documented rather than substituting modern mechanics.

### Evolutions

`EvolutionChanges.txt` documents 14 trade/item evolutions made available by using an evolution item, 23 lower level thresholds, and alternate methods for trade evolutions at level 36; it also changes Eevee’s branch methods to Sun, Moon, Leaf, and Ice Stones, and removes time-of-day requirements for Budew, Chingling, and Riolu. Full exact lists are in that official document. Representations are species-level evolution arrays, but new item trigger options and altered engine conditions may require evolution-method code changes. Verify all branches and form-specific behavior against the reference ROM.

## Validation work still required

1. Parse the entire official species document into normalized structured data, preserving Complete/Classic tags, form distinctions, and the difference between shared baseline rules and individual exceptions.
2. Compare all 493 species and forms against normalized records extracted from the official patched ROM: stats, types, abilities/order, held items/chances, egg cycles, level/TM/tutor/egg moves, and evolutions.
3. Extract and compare all move records, move IDs/names, battle effect scripts, type matchups, type-dependent battle logic, display text, and graphics. The official move document is not a full machine-readable ROM dump.
4. Check for changes not covered by these four documents, especially battle mechanics and the handling of the replaced move IDs. Distinguish documented intended behavior from actual ROM behavior.
5. Data-level exact comparisons now pass for all listed species/move archives. Still required are a complete ROM rebuild after the latest presentation edit, focused battle/evolution runtime tests, type-dependent engine audits, and save-compatibility checks.

## Implementation update (source import complete; animation gap remains)

The target ROM's packed archives were decoded and imported into the native JSON sources. The reusable importer is `tools/renegade/import_battle_species_data.py`; its source inputs are `poketool/personal/wotbl.narc`, `poketool/personal/evo.narc`, `poketool/waza/pl_waza_tbl.narc`, plus move name and description banks 647/646 from `msgdata/pl_msg.narc`.

- Imported target level-up learnsets into 508 species/form source records; 503 records differed from the vanilla source. Ninety-one target records contain 21 actual moves, so the shared source cap was raised from 20 to 21 by the coordinating agent.
- Imported 44 changed evolution arrays across the same 508 records.
- Imported 113 changed move data records (218 fields) and all 468 target move names/descriptions, including reused move slots such as Barrage → Draining Kiss.
- Four target animation slots had byte-identical equivalents in the existing decomp and now reuse those native scripts: Constrict/Icicle Crash (132), Barrage/Draining Kiss (140), Mist Ball/Disarming Voice (296), Sand Tomb/Bulldoze (328).
- The three remaining target-only animation streams were reverse-assembled as native VM commands: Twister/Hurricane (239), Brine/Scald (362), and Lunar Dance/Moonblast (461). They use the existing battle animation command table and particle resources `magma_storm_spa` (480), `hydro_pump_spa` (86), and `mist_ball_spa` (313). No changed particle slot or new VM opcode was needed. `tools/renegade/disassemble_move_animation.py` turns extracted command streams into readable symbolic opcode source.

Focused generation was run with the task-local Ninja toolchain for `res/pokemon/wotbl.narc`, `res/pokemon/evo.narc`, `res/moves/move_data.narc`, `res/moves/move_names.json`, `res/moves/move_descriptions.json`, and `res/moves/anim_scripts.narc`.

`tools/renegade/verify_battle_species_data.py ../reference-material/rom-diff/target-filesystem build` reports exact binary matches for all 508 learnsets, all 508 evolution records, all 471 move data slots, all 501 move effect-sequence scripts, all 468 move names, all 468 move descriptions, and all 501 move animation records. The verifier exits successfully.

This scope did not validate full battle engine behavior, the type-effectiveness table, save compatibility, or a full ROM build. Exact data archive equivalence does not prove complete gameplay or presentation equivalence.
