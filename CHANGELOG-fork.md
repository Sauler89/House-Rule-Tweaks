# Fork changelog

## v3.5-fix1

Based on upstream `2a9bdef` (2026-05-30). Component numbers are unchanged.

### Components that did not install or did nothing
- **#7 Attacks Per Round**: missing file path (`2da/blankclab.2da`) stopped the installation when `CLABMA01.2DA` does not exist (IWD:EE).
- **#7, #31, #42**: stopped on IWD:EE because of the malformed `#BONECIR.SPL` shipped with the game.
- **#18, #19, #21**: now available on EET (upstream issue #7, PRs #8 and #10).
- **#31 Charm**: only duplicated the effect; charms are now really neutral (type 1 -> 0). Dire charm is untouched.
- **#46 Rest on Travel**: `ONE_HOUR` is not defined in IWD:EE, so the script was never added; a duplicated block is gone.
- **#3, #6, #7, #31, #42, #43, #51**: an empty .cre, .itm or .spl left in override by another mod no longer stops the installation.
- **#48**: asks for EEex instead of "installing" nothing without it.

### Wrong results
- **#16 Roleplay Rewards**: the dialogues of Welther, Aesgareth and the statue of Demogorgon showed component names instead of their lines (text taken from the wrong .tra file). Refusing Aesgareth's deal no longer gives the deck for free. The messenger has his own death variable (upstream issue #2).
- **#2 Shapeshifting**: on IWD:EE druids never received Wild Shape and avengers lost their own forms for nothing, because the game uses other abilities: winter wolf, boring beetle and polar bear are now replaced by three uses of it; wolf bites cast the shapeshift spell on the target instead of the knockdown (restored from v1.2); bear hug damage added where `OHRHUG` is missing (IWD:EE); water elemental 30% instead of 100% missile resistance; earth elemental strength bonus starts at level 15; no longer copies every .2da of the game to override.
- **#3 Racial Bonuses**: gnomes get the documented +10% Find Traps (was +20%); with the Artisan's Kitpack multi-class humans the description no longer says that humans may not multi-class.
- **#4 Proficiencies**: single-class clerics, cleric/mages and cleric/thieves get one slot in crossbows, as in their other weapons (was two, but one for their kits); existing higher values are never lowered. With EEex, sorcerers can use the weapons of mages.
- **#6 Racial Proficiency**: elven, dwarven and halfling archers, berserkers, kensai and cavaliers received a second point in weapons their kit cannot specialize in, because the check pointed to the wrong spell; with #4 and EEex, shortbow proficiency was given by the short sword spell.
- **#7 Attacks Per Round**: warriors, monks and multi-classed creatures lost their attacks by level without getting the THAC0-based ones; shamans were missing; references to deleted spells removed.
- **#8 / #108 Backstab**: Assassination gave +2 to the multiplier with #8 and kept the -2 with #108 (inverted condition).
- **#1, #22**: golem description; rows for orcs, goblins and swords were never added; races with a different meaning in IWD:EE are skipped there.
- **#12 Spell Slots**: rangers and paladins lose the bonus when Wisdom (not Charisma) drops, using a spell that exists; bards with 21 Charisma follow the documented table.
- **#15**: resistances written as bytes, no longer spilling into the next field.
- **#24 IWD Soundsets**: 10 sound names that did not exist now point to the files shipped with the mod; four misspelled creature names fixed (Purvis, Vaarglan and an elven cleric stayed silent).
- **#25 IWD Reputation**: 8 of the 10 dialogue changes used numbers that do not exist and were silently ignored, so those quests gave no reputation; the thanks for Egenia, which can be repeated, count once.
- **#27 Experience Books**: the first book gave 9,524 XP instead of 10,000.
- **#28, #29 Blade of Aihonen**: usability written in full; the two-handed version keeps the "magical" flag, and both blades have 1d10 damage and 14 strength.
- **#32**: 145 was missing from the list, so every value from there on was one step (2%) too low.
- **#32-#34, #341 Passive Traps**: monks were never patched; ranger kits follow the same condition as unkitted rangers.
- **#40 Turn Undead**: unkitted paladins included.
- **#41 Trap Activation**: no longer resets lock difficulties and secret doors.
- **#43**: spells with several abilities are patched once.
- **#44 Thief Stronghold**: the gold left with Jariel is now spent (it was endless), exact amounts are enough, deposits need the gold, chapters are right on EET. When the quartermaster has already named his price, each of the four amounts is used in its own case (all four tested `RandomCost` = 1, so with the other values the guild was lost although Jariel had the money; the order 500, 900, 300, 1000 is deduced from the random blocks, not checked in game). The first quota is covered too.
- **#49 XP Progression**: levels 1-20 are left alone (IWD:EE druids were changed from level 15); druids are no longer turned into a second CLERIC row. Levels missing from the original table are filled with an unreachable value instead of -1.
- **#51 Persistent Visuals**: only removes glows from spells where they last at least 300 seconds.

### Documentation
- #5 weapon style descriptions, in game and in the README, match the bonuses really given.
- README: spell slot tables and weapon style numbers match the files; the removed Warrior HLAs component is no longer listed.
