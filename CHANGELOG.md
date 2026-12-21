# Changelog

Notable changes to **DungeonJourney (3.3.5a)**. Follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [Unreleased]

---

## [3.5.0] - 2026-12-21

### Added
- **Vertical boss portrait rail and pinned controls** (`UI/Widgets.lua`, `UI/Views/Preparation.lua`, `UI/Window.lua`, `Locales/ruRU.lua`): instances with two or more bosses show a vertical column of boss portraits (`All` at the top, `28×28` portraits below, mouse-wheel scroll and up/down buttons when there are 15 or more bosses) along the left edge of the `Bosses & Loot` panel. Difficulty tabs (`Normal`/`Heroic`, `10N`/`10H`/`25N`/`25H`), `Loot Filter`, `Query Server`, `2 Columns`, and `Collapse All` / `Show All` stay pinned above the loot scroll area. Clicking a portrait shows only that boss; in `All` mode each boss header expands or collapses on click and shows its drop count (or filter matches).
- **Wide 2-column loot view** (`UI/Window.lua`, `UI/Views/Preparation.lua`, `UI/Widgets.lua`, `Core.lua`): the `2 Columns` button next to `Bosses & Loot` expands loot to the full width right of the instance rail (saved per character in `DungeonJourneyCharacterDB.filters.wideLoot`). Shows the dungeon banner, difficulty tabs and filter controls on top, a scrollable boss list with drop/filter/BiS counts and Wishlist stars on the left, and a 2-column drop grid on the right. `Quests + Loot` returns to the split view, and opening any quest switches back to quest details until closed.
- **Boss focus from map and Wishlist** (`UI/Widgets.lua`): `UI:PrepareBoss(key, bossIndex)` selects and expands the clicked boss in both split and wide views, scrolling the boss rail or sidebar to it.
- Regression test 25 in `verify_v310_maps.mjs` covering the vertical boss rail (including scrolling in Naxxramas), pinned header, collapsible boss headers, 2-column grid layout, Wishlist updates, `PrepareBoss`, single-boss raids, quest fallback, and language switching in wide view.

### Changed
- **Native 3.3.5a UI icons instead of text arrows and checkmarks** (`UI/Widgets.lua`, `UI/Window.lua`, `UI/Settings.lua`, `UI/LootFilterWindow.lua`, `UI/Views/Preparation.lua`, `UI/Views/Attunements.lua`, `UI/Views/LootSearch.lua`): replaced ASCII symbols (`v`, `>`, `<`, `>>`, `<-`, `> `, `×`, `+`/`-`) in dropdowns, Back/Map buttons, `2 Columns` / `Quests + Loot`, boss headers, expandable quest chains, search clear, and filter +/- controls with stock 3.3.5a textures (`UI-SortArrow`, `ChatFrameExpandArrow`, `Arrow-Left-Up`, `Arrow-Right-Up`, `UI-PlusButton-Up`, `UI-MinusButton-Up`, `ReadyCheck-Ready`, `UI-GroupLoot-Pass-Up`).
- README updated with screenshots of the vertical boss rail and the 2-column loot view (default and with Loot Filter enabled).

---

## [3.4.5] - 2026-12-18

### Fixed
- **World Map showed quests whose quest giver won't talk to you** (`API/Player.lua`, `Data/Quests*335.lua`). Quest givers of a reputation faction refuse to talk at Unfriendly or worse, and the addon did not check that. Example: a level 69 Horde character saw *The Totem of Kar'dash* (Mag'har Captive) and *He Called Himself Altruis...* (Matron Celestine) on the Nagrand map for Auchenai Crypts, but the Mag'har start at Unfriendly for the Horde until the Hellfire Peninsula chain. The giver's faction now comes from AzerothCore (`creature_template` → `FactionTemplate.dbc` → `Faction.dbc`) for 683 quests, and the quest is available only at Neutral or better.
- All quests were checked against AzerothCore for every availability condition, not only prerequisites (list in `ARCHITECTURE.md`). Fixed: the Quel'Delar purification quests (by race and class), the Shadowmourne chain (Warrior, Paladin, Death Knight only), *Mor'zul Bloodbringer* (races that can be Warlocks), *Choose Your Path* (Ashen Verdict Friendly, was Honored), *Gaining Acceptance* and *Nexus-Prince Shaffar's Personal Chamber* (only below Honored / Exalted), *The Spectral Chalice* (Mining 230).
- Quests that need an item: the Ashen Verdict ring upgrades need the previous ring; the replacement quests for a lost item (*A Taste of Flame* and others) are skipped while you still have it. 38 quests.

### Added
- **Red `!` on the World Map for quests you can't take yet**: all earlier quests are done, but reputation, the quest giver's faction, a profession, an item, or a level up to 3 above yours still blocks it. The tooltip says what is missing (*Not available yet: Quest giver will not talk to you: Unfriendly with The Mag'har (needs Neutral)*). Setting *Show quests you can't take yet (red !)*, on by default.
- Reputation reasons name the faction and the standing in the addon language (`Data/Factions335.lua`, 48 factions) instead of *Reputation too low*.
- Checks: `audit_quest_availability_345.mjs` (fails on any availability condition that differs from AzerothCore), regression test 24 in `verify_v310_maps.mjs`. Data patch: `patch_v345_availability.mjs` (idempotent).

---

## [3.4.4] - 2026-12-18

### Fixed
- **Quests shown on the map before they can be taken** (`Data/Quests*335.lua`, all instances). Every quest's prerequisites were checked against AzerothCore (`quest_template_addon`: PrevQuestID, NextQuestID, RequiredMinRep, BreadcrumbForQuestId; `conditions` source 19) and Questie. 88 quests had no prerequisite, so the World Map showed a `!` the quest giver would not honour. Examples: the ICC 5-man chain, the Shadowmourne chain (*The Splintered Throne* before *Frost Infusion*), *The Defias Brotherhood*, *The Bearer of Bad News* (after *Kharan's Tale*), *Old Hillsbrad*, and the Halls of Lightning, Gundrak and Steamvault lead-ins.
- 190 earlier chain steps the addon did not have are added with quest giver, zone, coordinates and Russian text, so the `!` sits where a chain really starts. The addon now lists 1,315 quests.
- 7 quests got their reputation requirement (Thorium Brotherhood Friendly/Honored, Ashen Verdict Friendly).
- A quest that needs two earlier quests (*Forging an Alliance*) requires both. A quest with alternative prerequisites (*Against the Legion*: the Aldor or the Scryer *Altruis*) accepts either. An alternative the addon does not list (another class or faction variant) unlocks the follow-up once the server reports it completed.
- *The Codex of Blood* (`10094`): Field Commander Mahfuun offers it only after *Trouble at Auchindoun* (`10177`, Spymistress Mehlisah Highcrown, Terrace of Light, Shattrath). Neither AzerothCore nor Questie has this gate; it was seen on Warmane. `10177` is added as a chain step and `10094` requires it.
- **Identical Normal and Heroic loot in TBC dungeons** (`Data/LootTbc335.lua`): for 28 bosses the extractor put AtlasLoot's *Additional Heroic Loot* into the Normal list, and the Heroic tab fell back to the same list. Normal now shows only Normal drops; Heroic adds Badge of Justice, the heroic gems and the final-boss epics. Affected: Shadow Labyrinth, Sethekk Halls, The Steamvault, The Shattered Halls, The Black Morass, The Mechanar (including Cache of the Legion), The Botanica, The Arcatraz. The blue drops of these level-70 dungeons are the same in both modes, as on 3.3.5a.
- Keli'dan the Breaker (Blood Furnace) and Quagmirran (Slave Pens) showed Normal and Heroic items in one list (their AtlasLoot table has no *Heroic Mode* header); they now have separate lists.
- Avatar of the Martyred (Auchenai Crypts) drops loot only on Heroic (the Normal version has no loot in AzerothCore).
- **Rail thumbnails on first open** (`UI/Window.lua`): the first time an instance was opened, the left column showed two thumbnails until something was clicked. The rail hid its slots before it had a height (`GetHeight()` is 0 until the first layout pass). It now assumes the window height until then, and recomputes scrolling and visible slots on `OnSizeChanged`.

### Added
- **Matching loot per difficulty** (`API/LootFilter.lua`, `UI/Widgets.lua`): with the Loot Filter on, instance cards show one badge per difficulty instead of a single `Loot: N` total, because an item may drop only on Heroic. The difficulty tabs of the boss pane and the card tooltip show the same counts. `LF.ResolveBossLoot()` is the one rule for which list a boss shows on a tab, used by the boss pane and by the counts.
- **Instance names on rail thumbnails** (`UI/Window.lua`, `UI/Views/Attunements.lua`): the square thumbnails on the left of an open instance and of the attunement tabs show the instance name at the bottom over a dark gradient, in the journal's display font (Morpheus in English, the client font in Russian). Long names wrap onto several lines in a smaller size.
- Checks: `audit_heroic_loot_343.mjs` (fails on a boss whose Normal list contains heroic-only items), `audit_quest_prereqs_344.mjs` (fails on any AzerothCore prerequisite, condition or reputation gate missing in DungeonJourney), regression tests 20–23 in `verify_v310_maps.mjs`. Data patches: `patch_v343_heroic_loot.mjs`, `patch_v344_quest_chains.mjs`, `patch_v344_quest_gates.mjs` (all idempotent).

### Changed
- Code comments rewritten in plain language (no behaviour change).
- README screenshots replaced with 13 new ones of the current interface (per-difficulty loot badges, named thumbnails, All Quests, Wishlist, World Map and instance map pins); the old ones are removed. The README notes that they were taken on an HD client with an MPQ patch that adds dungeon maps, and with Mapster.

---

## [3.4.3] - 2026-12-17

### Fixed
- **Russian text in the English interface on a Russian game client** (`QuestTracker.lua`, `Locales/Locale.lua`, `API/Quest.lua`, `API/DungeonMapPins.lua`, `API/Compat335.lua`): with DungeonJourney switched to English on a `ruRU` client, quests in the quest log kept their Russian titles (e.g. *Брат на брата* in the Sethekk Halls quest list, boss tooltip and map pins). Titles from the live quest log, cached item names in objective labels, and the client's own item tooltip are now used only when the addon language matches the client; otherwise the bundled English data is shown. Switching back to Russian restores the live Russian titles.
- **Quest objective matching across languages** (`API/Quest.lua`): leaderboard text is matched against the client-language target name as well, so finished objectives are still hidden and counters shown when the addon and the client use different languages.
- Boss tooltips on dungeon maps show the objective with its counter (`Darkweaver Syth (0/1)`) instead of a bare `0/1`.

### Added
- `verify_locale_leaks_342.mjs`: simulates a `ruRU` client with 400 Russian quest log entries, switches the addon to English, renders every tab, dungeon page, quest, attunement node, Map Viewer page, dungeon/zone map pin and tooltip (about 587,000 strings), and fails on any Cyrillic text.

---

## [3.4.2] - 2026-12-17

### Added
- **Live quest sub-objective progress on dungeon maps** (`API/Quest.lua`, `API/DungeonMapPins.lua`, `UI/Window.lua`, `Core.lua`): the quest log scan now reads every objective line (`GetNumQuestLeaderBoards` / `GetQuestLogLeaderBoard`). Objective pins, boss quest badges, and the Map Viewer `Active Quests` legend show the remaining target with its counter, e.g. `Центурион клана Изувеченной Длани (3/4)`, and hide finished objectives immediately on `QUEST_LOG_UPDATE`.
- **Final boss clears on Heroic, 10H, 25N, and 25H** (`Data/Instances335.lua`, `Data/DataCore335.lua`, `Completion.lua`, `API/Legacy.lua`): `finalBossNpcs` lists every difficulty entry of the final boss for 40 TBC/WotLK instances (plus Ingvar's undead phase in Utgarde Keep), used by `UNIT_DIED` tracking and statistic/achievement clear detection.
- Regression tests in `verify_v310_maps.mjs`: the exact *Pride of the Fel Horde* (`9496`) quest log state from The Shattered Halls, Hellfire Ramparts boss item objectives, Heroic/raid final boss kills, corrected quest endpoints, and the Scarlet Monastery Armory boss.

### Changed
- **Interior quest pins are generated per objective** (`Data/DungeonMaps335.lua`, `Locales/ruRU_Maps.lua`): each leaderboard objective gets up to three spread-out spawns, duplicates are merged only for the same quest, target, and objective, internal trigger creature names (`KC Bunny`, `Invisman`) are replaced with their human-readable objective labels, and boss pins record which objective they satisfy. 3,260 interior quest pins (was 2,371) and 1,011 Russian target labels (was 340).
- Quests picked up inside an instance moved from the pre-dungeon list to the in-dungeon list (84 entries across Uldaman, Blackrock Depths/Spire, Dire Maul, Scholomance, Stratholme, Zul'Gurub, Ahn'Qiraj, Utgarde Keep, Frozen Halls, Ulduar, and Icecrown Citadel).
- *Attunement to the Core*: split cleanly by faction matching AzerothCore `AllowableRaces` (`7848` Alliance, `7487` Horde, both from Lothos Riftwaker and both indexed in Blackrock Depths, Molten Core, and Raid Attunements).

### Fixed
- **Wrong or missing dungeon map pins for multi-objective quests** (reported in The Shattered Halls): *Pride of the Fel Horde* showed four pins for the already finished Legionnaires and none for the Centurions and Champions. The map builder capped pins per quest instead of per objective, deleted a second mob type standing in the same pack, and the pin grouping dropped the second mob name from the tooltip. All three are fixed.
- **Quest endpoints** (`Data/Quests*335.lua`), checked against AzerothCore 3.3.5a spawns:
  - `Professions` used as a zone for six Swamp of Sorrows quests (`1424`, `1429`, `1444`, `8410`, `8424`, `8425`) hid their World Map pins.
  - Hammertoe Grez (`721`–`723`) is inside Uldaman, not in Loch Modan; indoor quest givers in The Oculus, Utgarde Pinnacle, Culling of Stratholme, Halls of Stone, Icecrown Citadel, and the Ruby Sanctum no longer carry outdoor coordinates.
  - 39 quests started inside an instance are now marked as picked up in the dungeon (Dire Maul, Stratholme, The Arcatraz, Utgarde Keep, Ulduar, Forge of Souls, Pit of Saron, Halls of Reflection, Icecrown Citadel).
  - Wrong zones: Prigmon (`12484`) is in Grizzly Hills, Stoma the Ancient (`7635`) and Vartrus the Ancient (`7632`) are in Felwood; Caladis Brightspear and Myralion Sunblaze (`24476`, `24560`) stand at Quel'Delar's Rest.
  - Added 70 missing outdoor coordinates (e.g. Nat Pagle `8227`, Fel'zerul `1445`, Brohann Caskbelly `1475`, Shattered Halls and Mana-Tombs quest givers, Shattrath *Wanted* dailies, Isle of Quel'Danas); Lothos Riftwaker, Bodley, and Franclorn Forgewright are projected onto Searing Gorge / Burning Steppes. Dalaran NPCs keep Dalaran city coordinates.
  - Metadata: `24500` (Alliance, Lady Jaina Proudmoore) and `24802` (Horde, Lady Sylvanas Windrunner) in Halls of Reflection, `8659` (Andorgos), `5728` (Horde, Thrall), `8183` (started by the *Heart of Hakkar* drop).
- **Removed 24 quests that cannot be obtained on 3.3.5a** (1,124 quests remain): `3911`, `8579`, `8869`, and `12515` have no quest giver (`12515` duplicates *Nice Hat...* `12513`); the level-60 Quel'Serrar chain `7507`–`7509` has no giver and its starting item drops nowhere since Onyxia became level 80; the *Timear Foresees...* (`13240`–`13244`) and *Proof of Demise* (`13245`–`13256`, `14199`) dailies were removed in patch 3.3.0 when Archmage Lan'dalock switched to weekly raid quests.
- **Scarlet Monastery Armory boss** (`Data/LootClassic335.lua`): the boss entry was named `Scarlet Monastery` without an NPC ID, so the Armory had no Herod boss pin or portrait. Russian name corrected to `Ирод`.
- **Instance detection fallback** (`API/ZoneMap.lua`): the `GetMapInfo()` name fallback treated a WMA entry table as an ID and never matched.
- **Map Viewer language switch** (`UI/Window.lua`): redraws the map that is actually open instead of the selected dungeon.
- **Localization and item data**: 22 Russian quest item names (`Locales/ruRU_Items.lua`), 36 quest/key items in `Data/ItemMeta335.lua`, and 118 turn-in quests that had only the placeholder "Complete the quest objectives." now list the required items and the NPC to turn in to, in English and Russian.

---

## [3.4.1] - 2026-12-17

### Added
- **Instance level sorting (ascending / descending)** (`Core.lua`, `UI/Views/Overview.lua`, `UI/Views/Dungeons.lua`, `UI/Window.lua`, `UI/Views/Quests.lua`): added a per-character `Lvl` (`Ур.`) toggle button with a native `UI-SortArrow` indicator in the Overview filter bar so players can reverse instance lists to show highest-level dungeons and raids first (`DungeonJourneyCharacterDB.filters.sortOrder`, synced across Overview cards, the left Preparation rail, and the Quests dungeon filter).

### Changed
- **Visual separation of top navigation tabs and filter toolbars** (`UI/Widgets.lua`, `UI/Views/Attunements.lua`, `UI/Window.lua`, `UI/Views/Overview.lua`, `UI/Views/LootSearch.lua`, `UI/Views/Catalog.lua`, `UI/Views/Wishlist.lua`):
  - Styled the 7 primary pages as connected folder tabs (`NavTabButton`) over a continuous bronze tab-rail divider, and separated the right-side global `Loot Filter` action into a distinct utility button (`UtilityFilterButton`) with a spyglass icon and vertical separator.
  - Moved view-level filters, toggles, and sort controls into recessed toolbar bands (`StyleFilterToolbar`) with compact flat filter pills (`FilterPill`) and vertical group dividers.

### Fixed
- **Missing dungeon and raid quests across Classic, TBC, and WotLK** (`Data/Instances335.lua`, `Data/Quests*335.lua`, `Data/DungeonMaps335.lua`, `Locales/ruRU*.lua`):
  - Audited all 3.3.5a quests against AzerothCore spawn/loot tables and Questie-335, fixing two extraction issues (hub-complex `zoneOrSort` values like Hellfire Citadel/Auchindoun/Caverns of Time/Tempest Keep where objectives are trash mobs, and `specialFlags` bit 2 which marks exploration/escort/event quests rather than seasonal holidays).
  - Restored 41 missing dungeon/raid quest assignments (including *Pride of the Fel Horde* `9493`/`9496`, *Fel Embers* `9494`, *Imprisoned in the Citadel* `9524`/`9525` with proper Alliance/Horde faction splits, *Heart of Rage* `9607`/`9608`, *Lost in Action* `9738` shared in Slave Pens + Underbog, *The Soul Devices* `10091`, *The Codex of Blood* `10094`, *Find Spy To'gun* `10178`, *The Opening of the Dark Portal* `10297`, canonical *The Master's Touch* `9836`, *Trial of the Naaru: Tenacity* `10886`, *Ruse of the Ashtongue* `10946`, *The Celestial Planetarium* `13607`/`13816`, *Tempering The Blade* `24476`/`24560`, TBC daily dungeon quests, and Classic quests like *Troll Temper* `3042`) with Russian titles, objectives, NPC names, and rebuilt indoor dungeon map pins (`Data/DungeonMaps335.lua`).
  - Removed 98 open-world false positives that had been pulled in via shared common drops (Ahn'Qiraj War Effort turn-ins, capital cloth donations, *Northern Cooking*, *Rare Earth*, Aldor *Marks of Sargeras*/*Fel Armaments*, Zangarmarsh plant turn-ins, and outdoor Blade's Edge quests), bringing the curated quest database to 1,148 verified quests.

---

## [3.4.0] - 2026-12-17

### Added
- **Item Wishlist & automatic dungeon favourites** (`API/Wishlist.lua`, `UI/Views/Wishlist.lua`):
  - Star toggle on item rows in Loot Search, Boss Loot, and Catalog (works with or without Loot Filter active), saved per character in `DungeonJourneyCharacterDB.wishlist`.
  - Starring a dungeon or raid drop automatically marks its instance in Favourites (`autoFavourites`); removing the last wishlisted item from an auto-starred instance removes that auto-star without affecting manually starred instances.
  - Top `Wishlist` (`Желаемое`) tab and `/dj wishlist` command with source filters (`All`, `Dungeons & Raids`, `Catalog`, `Still Needed`), current faction standing on reputation items, local `Equipped` / `In Bags/Bank` checks, `Remove Obtained`, `Clear All`, instance jump buttons, and direct boss/catalog navigation.
  - Wishlist status line in item tooltips (`API/Compat335.lua`) and starred priority sorting in World Map / Atlas legend boss tooltips (`API/DungeonMapPins.lua`).
- **Favourite toggle inside open instances** (`UI/Views/Preparation.lua`): star button in the top-right instance banner next to the `Map` button.
- **World Map quest marker styles** (`API/MapPins.lua`, `API/DungeonMapPins.lua`, `UI/Settings.lua`, `Media/QuestPin*.tga`):
  - Replaced font `!` / `?` glyphs on map quest pins with rounded 64×64 `.tga` icons (`Purple`, `Blue`, `Gold`).
  - Added a style selector with `!` / `?` preview in Settings (`DungeonJourneyDB.filters.questMarkerStyle`): `Purple ! / ? (No Background)` (default), `Round Medallion (Purple)`, `Purple Square Badge`, `Blue ! / ? (No Background)`, and `Gold ! / ? (No Background)`.

### Fixed
- **Settings panel layout & dropdowns** (`UI/Settings.lua`): placed settings controls inside a `UIPanelScrollFrameTemplate` between the header and footer so controls no longer overlap `RaemasFooter` on shorter panels (e.g. ElvUI), and moved dropdown menus to opaque `TOOLTIP`-strata frames on `UIParent` so buttons and links do not bleed through.
- **Russian item names in map boss tooltips** (`API/DungeonMapPins.lua`): switched World Map boss pin and Atlas legend tooltips from `DJ:Tr(item.name)` to `DJ:ItemName(item.itemID, item.name)`.

---

## [3.3.1] - 2026-12-16

### Fixed
- **Settings footer link overflow** (`Lib/RaemasFooter.lua`, `VERSION = 3`): stacked copyright and attribution URLs onto separate rows anchored `TOPLEFT` + `TOPRIGHT` within the panel so links stay inside narrower ElvUI settings frames.

---

## [3.3.0] - 2026-12-16

### Added
- **Auto-select current instance** (`API/ZoneMap.lua`, `UI/Window.lua`, `UI/Settings.lua`, `Core.lua`): optional setting (`DungeonJourneyDB.filters.autoSelectInstance`, enabled by default) that opens the player's current dungeon or raid and its active difficulty (`Normal`/`Heroic`/`10N`/`10H`/`25N`/`25H`) via `GetInstanceInfo()` and subzone matching for multi-wing Classic dungeons.

---

## [3.2.0] - 2026-12-16

### Added
- **Shadowmourne & Val'anyr BiS variants and non-legendary BiS filter** (`API/LootFilter.lua`, `UI/LootFilterWindow.lua`, `Data/ItemMeta335.lua`):
  - Inline weapon icons and `with SM` / `no SM` and `with Val'anyr` / `no Val'anyr` tags on diverging BiS items without duplicating the 32 specs.
  - `BiS without Shadowmourne & Val'anyr` checkbox (`DungeonJourneyCharacterDB.lootFilter.noLegendaries`) plus non-SM 2H BiS entries (`50730` Glorenzelg for Arms/Unholy DK, `50603` Cryptmaker for Blood DPS DK).
- **Window corner resizer** (`UI/Window.lua`, `UI/LootFilterWindow.lua`, `Core.lua`): bottom-right proportional scale grip (`65%–125%`, `65%–135%` on Map) with per-character saved scale/position and right-click reset.
- **Minimap button toggle & slash commands** (`UI/Settings.lua`, `MinimapButton.lua`, `Core.lua`): checkbox in Settings, `/dj minimap`, `/dj toggle`, `/dj show`, `/dj hide`, and `/dj options`.
- **Maintainer documentation** (`ARCHITECTURE.md`).

### Fixed
- **Russian (`ruRU`) quest coverage** (`Locales/ruRU_Quests.lua`, `Locales/ruRU_World.lua`, `Locales/ruRU.lua`): added 117 missing Russian quest objectives (including 63 Patch 3.1–3.3 WotLK quests), 4 missing titles, fallback text for 147 instant turn-in quests, and translations for all 50 quest-starting items.
- **Settings footer layout** (`Lib/RaemasFooter.lua`, `UI/Settings.lua`): split footer onto two lines and reduced row spacing.

---

## [3.1.0] - 2026-12-16

### Added
- **Dungeon & Raid World Map pins** (`API/DungeonMapPins.lua`, `Data/DungeonMaps335.lua`, `Locales/ruRU_Maps.lua`):
  - 482 boss pins across 74 instance maps on the World Map (`M`) — works out of the box on all 24 WotLK maps and uses `WDM` automatically when present for Classic/TBC maps.
  - Floor-aware interior quest givers (`!`/`?`), mob targets (`•`), and 260+ ground quest objects (`INV_Box_01`), with Settings toggles for boss and quest layers.
- **Map viewer legend** (`UI/Window.lua`): added a scrollable `enUS`/`ruRU` boss and active-quest legend across all 104 bundled `.blp` maps, plus an `Open Interactive Map (M)` button when client map files exist.

### Fixed
- **Fullscreen Blizzard World Map strata** (`API/MapPins.lua`, `API/DungeonMapPins.lua`): pins inherit `WorldMapDetailFrame` strata and close fullscreen `WorldMapFrame` on click.
- **Locale guard on map strings** (`Locales/ruRU_Maps.lua`): skipped Russian map tables on `enUS`/`enGB` clients.

### Removed
- **3D boss model popup**: removed due to 3.3.5a `PlayerModel:SetCreature` limitations on uncached NPCs and `Character\*.m2` textures.

---

## [3.0.2] - 2026-12-15

### Changed
- Restored `24×24` purple/gold World Map dungeon quest pins and enabled them by default alongside `Questie-335`.

---

## [3.0.1] - 2026-12-15

### Changed
- Grouped stacked NPC quest pins on the World Map, added target dungeon names to pin tooltips, and wired left-click to open the dungeon in DungeonJourney.

### Fixed
- Corrected faction tags on 48 Classic/TBC/WotLK quests wrongly marked `Neutral`.
- Unblocked 8 neutral class/profession quests gated behind single-faction breadcrumbs and fixed quest `8423` zone mapping.
- Fixed `Questie-335` load-order detection via `GetAddOnInfo`.

---

## [3.0.0] - 2026-12-15

First SemVer release.

### Added
- **Catalog Class Selector Bar** (`UI/Views/Catalog.lua`): `Auto`, `All`, and 10 class buttons for `Sets & Emblems` and `PvP`, preserving tier/season selection when switching classes.
- **Per-character filter state**: separated per-character filter/favourite state (`DungeonJourneyCharacterDB`) from account-wide UI settings (`DungeonJourneyDB`).
- Added `CHANGELOG.md`.

### Changed
- Bypassed Loot Filter hiding when viewing another class's set in Catalog.
- Dynamic button sizing with UTF-8 truncation for the `Best to farm:` bar in Loot Search.

### Fixed
- Guarded `UI:Refresh()` when `/dj filter` is used before opening `/dj`.
- Fixed `#6-localization` / `#6-локалізація` badge links in README files.

---

## [2.9.5-335a] - 2026-12-14

Initial standalone WotLK 3.3.5a port.

### Added
- 81 dungeons and raids (Classic, TBC, WotLK), 572 bosses, 9,282 drops, 104 `.blp` floor maps, and achievement/statistic + `UNIT_DIED` clear tracking.
- Standalone Catalog (6 categories, 187 entries, 463 pages, 10,497 items, 303 spells/enchants).
- 32-spec Loot Filter, level brackets, and 227 Warmane Lordaeron Heroic BiS items.
- 16,719 offline item tooltips and throttled manual server-query queue (`>= 0.35s`) for Warmane.
- 1,240 3.3.5a quests with prerequisite chains, 19 dungeon keys, and 7 raid attunements.
- `enUS`/`enGB` and `ruRU` localization with live switching.

[Unreleased]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.4.1...HEAD
[3.4.1]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.4.0...v3.4.1
[3.4.0]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.3.1...v3.4.0
[3.3.1]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.3.0...v3.3.1
[3.3.0]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.2.0...v3.3.0
[3.2.0]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.1.0...v3.2.0
[3.1.0]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.0.2...v3.1.0
[3.0.2]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.0.1...v3.0.2
[3.0.1]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.0.0...v3.0.1
[3.0.0]: https://github.com/modcraft-lab/DungeonJourney-335a/releases/tag/v3.0.0
