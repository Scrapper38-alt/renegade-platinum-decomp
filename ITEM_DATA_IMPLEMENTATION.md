# Item Data Implementation Note

Item definitions and assets were updated under `res/items/**`; the follow-up pass also edits selected native map scripts, shop arrays, and map event objects for TM stack quantity, TM stock removal, and the League North Pokémon Center reset NPC. Wild encounter tables and unrelated item event placements remain outside this pass.

## Source changes

- Set Poké Ball, Great Ball, and Ultra Ball prices to `$50`, `$150`, and `$300`.
- Set all 92 TM item prices to zero, matching the target item's binary records and the release documentation’s statement that TMs are unsellable.
- Made King’s Rock, Deep Sea Tooth/Scale, Dragon Scale, Metal Coat, Up-Grade, Protector, Electirizer, Magmarizer, Dubious Disc, and Reaper Cloth use the existing `ITEM_USE_FUNC_EVO_STONE` native path.
- Updated the six target TM move links: TM55 `MOVE_BRINE` (the ID repurposed as Scald), TM57 `MOVE_VOLT_TACKLE` (repurposed as Wild Charge), TM62 `MOVE_BUG_BUZZ`, TM83 `MOVE_HYPER_VOICE`, TM85 `MOVE_LUSTER_PURGE` (repurposed as Dazzling Gleam), TM88 `MOVE_TWISTER` (repurposed as Hurricane).
- Replaced text/data at reused item IDs with the reference’s items and exact English names/descriptions: Ice Stone, Prism Scale, Red/Blue/Jade Orbs, Silver/Rainbow Wings, Tea, GS Ball, and Odd Invitation. The target ROM calls the item “Odd Invitation”; the official item document says “Mysterious Invitation.”
- Synced additional target item-name spacing, plural/article strings, and all six TM descriptions from the decoded target message banks.
- Replaced ten repurposed item icon PNG/palette pairs with graphics decoded from the reference NARC, keeping their existing source asset names and ID mappings.

## Validation against the reference ROM

- Rebuilt `res/items/pl_item_data.narc`: all 446 item data members are byte-for-byte identical to target `itemtool/itemdata/pl_item_data.narc`.
- Rebuilt the item-name, plural, article, and description text banks and compared their decoded target entries. Names, plurals, and descriptions match. The article bank still has one inconsistency: target item-name text says `SilverPowder`, but its target “with article” bank says `a Silver Powder`. The shared native generator derives both from one name string, so only one can match without adding a source-tool override.
- Rebuilt `item_icon.narc`: all ten replaced sprites’ NCGR pixel payloads and all corresponding NCLR palette color data match the target. Raw NARC member bytes differ only in generated container headers/default palette padding; target NCLR entries are shorter than the source builder’s padded NCLR entries.

## Remaining item work outside these inputs

The release’s location table, mart stock, NPC rewards, and stack quantities live in map event objects/scripts and runtime flows, not in `res/items/data/*.json`. Still to implement and validate:

- Audit every documented shop inventory beyond the two Veilstone Department Store 3F arrays.
- Runtime-test the quantity-99 TM rewards and League NPC reset behavior.
- Update item-ball and hidden-item placements, hidden items, NPC gifts, trade-held items, and the many special-event rewards/conditions listed in `ItemChanges.txt` and `SpecialEvents.txt`.
- Implement the evolution-item seller, rare-berry seller, Item Fanatic, training NPC reward/cost behavior, and relevant progression flags.

## Item script progress

- Changed all 24 direct TM award branches in 23 map scripts to request 99 copies, including Gym rewards, one-off NPC gifts, the Veilstone Game Corner bonus award, and the unused Eterna condominium script. The changes preserve each script's existing bag-capacity check and reward flags.
- Updated the dynamic Veilstone Prize Exchange so TM prizes request 99 copies while non-TM prizes remain quantity 1; its capacity check uses the same quantity that is awarded. The current prize table confirms all entries at or above `ITEM_TM01` are TMs.
- Removed the TM stock from both Veilstone Department Store 3F shop arrays; the other common Poké Mart stock arrays contain no TMs.
- Compared reference and source `zone_event.narc`: 163 of 534 members differ. Added the League North Pokémon Center reset NPC at the target's exact `(19, 3)` position and sprite ID; the rebuilt map event member is byte-for-byte identical to target member 174. Its source script removes each TM's current quantity and adds 99 of each TM. The target event uses script entry 9, which the new source object now references.
- The target also adds objects at Jubilife Trainers' School and Solaceon Day Care, matching documented new NPCs; those interactions remain unimplemented.

Still outstanding: the target-derived reset script itself has not been runtime-tested; the target-added seller, Item Fanatic, Hidden Power teller, and training NPC scripts and associated text; item-ball/hidden-item replacements and moved rewards; and exact item locations/rewards in all target event members. Target event object coordinates are available for reverse mapping, but many event script member differences still need translation into maintainable source scripts. These features have not yet been claimed as implemented.

## Validation notes

- An earlier Ninja invocation for `res/field/maps/scr_seq.narc` stopped because `trainerproc` found 1,066 trainer records but only 928 trainer flags. The trainer ID/flag mapping was subsequently extended and trainer archives were generated; later mapproc runs rebuilt map script/event NARCs.
- The rebuilt `zone_event.narc` has 534 members; its League North Poké Center member exactly matches the target ROM. `scr_seq.narc` was generated as a valid NARC with 1,124 members; the reconstructed League reset script member differs from the target and still needs behavioral/runtime comparison.

Many location and NPC scripts are still untouched and require target-based reconstruction.
