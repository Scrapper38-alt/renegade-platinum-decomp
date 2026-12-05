# Renegade Platinum Inventory: Encounters, Items, NPCs, Trades, and Events

Scope: documentation-to-source mapping only. This is not a ROM differential audit and does not claim that every reference-ROM change has been found.

## Evidence reviewed

Primary source: the official v1.3.0 Complete release documentation extracted from Drayano's release package:

- `../reference-material/official-release/extracted/Documentation/WildPokemon.txt` — area-by-area land, time-of-day, Poké Radar, Surf, fishing, Honey Tree, and level ranges. Its general changes section says Honey Tree encounters occur immediately after applying Honey; Old/Good/Super Rod fixed levels are 10/25/50; Super Rod moves to Snowpoint City; shiny rate is 1/512 unless normal-rate patch used.
- `../reference-material/official-release/extracted/Documentation/ItemChanges.txt` — item behavior/prices, TM contents/quantities/locations, and item locations. Notable examples: Poké Ball prices decrease to $50/$150/$300 for Poké/Great/Ultra Balls; TMs have zero cost, quantity 99 on acquisition, are removed from marts, and a League NPC resets the inventory to 99 of every TM; six TM move changes are enumerated.
- `../reference-material/official-release/extracted/Documentation/NPCChanges.txt` — evolution-item seller, Hidden Power tellers, Floaroma Item Fanatic, relocated Move Deleter, free Move Relearner/Tutors, rare-berry seller, and Solaceon training NPCs including progression unlocks and EV training behavior.
- `../reference-material/official-release/extracted/Documentation/TradeChanges.txt` — four altered/moved in-game trades and removal of traded-Pokémon obedience badge restrictions.
- `../reference-material/official-release/extracted/Documentation/SpecialEvents.txt` — eggs/gifts, starters, fossils, static encounters, and full legendary quest/event instructions.
- `../reference-material/official-release/extracted/Documentation/EvolutionChanges.txt` — evolution-item activation requirements and changed evolution levels/methods, relevant to item behavior and availability.
- `../reference-material/official-release/extracted/Documentation/FrequentlyAskedQuestions.txt` — progress gates (Pal Park before Canalave), shiny-rate interaction caveats, and save migration notes.

## Native source mapping in `pret/pokeplatinum`

| Behavior/data | Native editable inputs and implementation path |
| --- | --- |
| Route/area wild encounters | `res/field/maps/<map>/encounters.json`; each map can define land slots/rate, day/night, swarms, Radar, dual-slot, Surf, rods, and form rates. 158 map encounter JSON files are present in this checkout. `tools/dataproc/src/maps/encounterproc.c` compiles the JSON format into the game encounter structure; `include/struct_defs/wild_encounters.h` defines that structure. |
| Map events, item balls, hidden items, NPC placement | `res/field/maps/<map>/events.json` and `header.json`; per-map scripts are in `res/field/maps/<map>/scripts.s` and initialization logic in `init.s`. 534 `events.json` and 481 per-map `scripts.s` inputs are present. Common scripts also live under `res/field/scripts/`. |
| Item definitions, shop price/effect/field-use behavior | `res/items/data/<item>.json` (446 files in checkout), documented in `docs/datafiles/items.md`; built by `tools/dataproc/src/itemproc.c`. Native item constants are in `generated/items.txt` and `include/constants/items.h`. |
| Shop/mart stock and NPC transaction logic | Map-level scripts/events for `res/field/maps/*_mart/` and shop-specific maps; `src/scrcmd_shop.c` plus `src/shop_misc.c` implement shop commands/helpers. Exact stock is usually associated with map script data, not the item JSON. |
| Four in-game trades | `res/npc_trades/*.json` (four records), documented in `docs/datafiles/ingame_trades.md`; `tools/dataproc/src/npctradeproc.c` compiles these records. Target Pokémon, requested species, held item, IVs, and personality now match all four target records byte-for-byte; nickname inputs updated. Map placement/scripts and obedience bypass still need reconstruction. |
| Story progression, gifts, static/legendary encounters, tutorials, service NPCs | Map event objects and scripts under `res/field/maps/<map>/events.json` and `scripts.s`, plus shared field scripts under `res/field/scripts/`. `src/scrcmd_item.c`, `src/scrcmd_shop.c`, `src/evolution.c`, and encounter/event runtime code provide relevant engine commands. |
| Pokémon availability and evolution progression | Combine `res/field/maps/*/encounters.json`, NPC trade JSON, map scripts/events, item JSON, and species/evolution inputs under `res/pokemon/`. Static and gift distribution cannot be represented by wild encounter JSON alone. |

## Documented change batches to account for

1. **Wild encounters and acquisition:** regenerate every map encounter table from the full Wild Pokémon document, preserving percentages/slot ordering, time, fishing, Surf, Radar, Honey Tree, and level ranges. Audit special, gift, fossil, trade, starter, legendary, and postgame acquisition separately using Special Events and Trade Changes; the Wild Pokémon tables are not a complete availability list.
2. **Item economy and TM distribution:** diff item JSON for prices, zero-sale/unsellable flags, use behavior, TM move associations, and berry/item properties. Reconcile all item-ball/hidden-item locations, NPC gifts, shop inventory/prices, and removed/relocated items against Item Changes. Track the TM 99-stack reward/reset script and shops separately from item records.
3. **NPC and training scripts:** implement the locations, eligibility checks, payments, dialogue, flags, and progression conditions from NPC Changes. Especially preserve Solaceon experience-training unlock thresholds (Maylene, Celestic, Candice, Victory Road, Champion, Stark Mountain) and stat-training tiers. Tutors/relearner costs and move-pool choices need exact validation.
4. **In-game trades:** replace all four trade requirements, species, held items, IVs/natures, OT/language metadata as documented, move the Snowpoint trade to Floaroma, and verify badge obedience logic independently.
5. **Special-event progression:** encode all documented gift/static/legendary chains with exact prerequisites, items, flags, repeatability, levels, and locations. Documentation establishes many specific chains (e.g. post-Distortion World legendary unlocks, Steven quest chain, Arceus Plate/Pokédex/Azure Flute progression), but does not expose implementation flag IDs; obtain those from reference extraction/differential analysis.

## Reusable automated validation opportunities

- Parse all 158 encounter JSON files into normalized map → encounter-type → level/species/slot records; compare to the area listing in `WildPokemon.txt` and report each slot mismatch.
- Parse the 446 item JSON files and compare the documented named properties and TM-to-move mapping against Item Changes.
- Parse the four `res/npc_trades/*.json` records against the official species, requested species, item, IV, nature/personality, trainer name/ID, gender, language, and OT constraints.
- Extract item-ball/hidden-item and event script tables from both reference ROM and source build, then normalize map IDs, event coordinates, flags, and payloads before comparing.
- For static encounter/event scripts, compare trigger conditions, species/form/level, repeatability, and reset behavior; documentation provides behavior but not binary flag identities.

## Unverified items and risks

- No clean-vs-reference ROM extraction or semantic comparison has been performed for these categories in this subtask. All change claims above are attributed to official documentation, not independently verified game behavior.
- The complete wild table, all item/location records, and full legendary event steps are large; implementation must be mechanically checked against the whole documents rather than examples in this summary.
- Official docs describe player-visible behavior but omit script IDs, exact flag/variable values, encounter-slot internals for each version, and some dialogue/conditions. These must be recovered from normalized ROM data or tested against the reference ROM.
- Community wiki evidence was not used to override official documentation. Any conflicts should be resolved against the patched reference ROM.
- Renegade Platinum save compatibility is claimed between hack versions in the FAQ, but reconstructed-ROM compatibility still requires direct save testing; script/event flags and item structures must remain compatible.
