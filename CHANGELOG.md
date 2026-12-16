# Changelog

All notable changes to **DungeonJourney (3.3.5a)** are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html) (`MAJOR.MINOR.PATCH`):
- **MAJOR** — major milestones or breaking SavedVariables/layout changes
- **MINOR** — new features, content expansions, or UX improvements
- **PATCH** — bug fixes, data corrections, and performance tweaks

---

## [Unreleased]

---

## [3.3.1] - 2026-12-16

### Fixed
- **Stacked Settings panel footer links onto separate lines (`Lib/RaemasFooter.lua`, `VERSION = 3`)**:
  - Placed each attribution URL on its own row anchored strictly inside the panel width (`TOPLEFT` + `TOPRIGHT`, with cursor reset on show/resize), preventing the second link from poking past the right border in narrower skinned Interface Options panels (such as ElvUI).

---

## [3.3.0] - 2026-12-16

### Added
- **Auto-select current dungeon or raid (`API/ZoneMap.lua`, `UI/Window.lua`, `UI/Settings.lua`, `Core.lua`)**:
  - Added an **Auto-select current dungeon or raid** option in Settings (enabled by default, stored in `DungeonJourneyDB.filters.autoSelectInstance`). When opening DungeonJourney while inside any of the 81 dungeons or raids, it jumps directly to that instance and automatically selects its live difficulty (`Normal`, `Heroic`, `10N`, `10H`, `25N`, `25H`) via 3.3.5a `GetInstanceInfo()`.
  - Covers all official 3.3.5a `Map.dbc` English and Russian instance names, distinguishes `Trial of the Champion` vs `Trial of the Crusader`, resolves all 4 multi-wing Classic dungeons (`Scarlet Monastery`, `Dire Maul`, `Blackrock Spire`, `Stratholme`) by subzone (`GetSubZoneText()`), and never overrides explicit navigation (`<- Back`, tab clicks, WorldMap pins, or `/dj filter`).

---

## [3.2.0] - 2026-12-16

### Added
- **Shadowmourne & Val'anyr BiS build variants + `BiS without Shadowmourne & Val'anyr` filter (`API/LootFilter.lua`, `UI/LootFilterWindow.lua`, `UI/Widgets.lua`, `UI/Views/LootSearch.lua`, `UI/Views/Catalog.lua`, `API/DungeonMapPins.lua`, `Data/ItemMeta335.lua`)**:
  - Keeps the clean **32 WoW specializations** without duplicating spec entries, while clearly distinguishing Legendary vs. Non-Legendary BiS picks with official 3.3.5a inline weapon icons (`inv_axe_113` for Shadowmourne, `INV_Mace_99` for Val'anyr) across `[BiS]` badges and item tooltips (`with SM` / `no SM`, `with Val'anyr` / `no Val'anyr`).
  - Added a **`BiS without Shadowmourne & Val'anyr`** checkbox in the Loot Filter window (persisted per-character in `DungeonJourneyCharacterDB.lootFilter.noLegendaries`) that excludes Shadowmourne, Val'anyr, and legendary-only off-pieces (such as *Apocalypse's Advance* and *Umbrage Armbands* for Fury Warrior) while keeping non-legendary BiS builds intact.
  - Added missing non-Shadowmourne BiS 2H weapons so every 2H DPS spec has a complete non-legendary BiS list: *Glorenzelg, High-Blade of the Silver Hand* (`50730`) for **Arms Warrior** and **Unholy DK**, and *Cryptmaker* (`50603`) for **Blood DPS DK** (matching the Warmane Lordaeron spreadsheet note).
- **Proportional corner resizer across all standalone windows (`UI/Window.lua`, `UI/LootFilterWindow.lua`, `Core.lua`, `Locales/ruRU.lua`)**:
  - Added a shared `UI:AttachCornerResizer` bottom-right corner grip (`UI-ChatIM-SizeGrabber-Up`, WIM-style) to the **Main Journal** (`65%–125%`), **Loot Filter** (`65%–125%`), and **Dungeon Map** (`65%–135%`) windows — pinned to the top-left corner while dragging, clamped to screen bounds, with a live `%` indicator and zero layout reflow glitches.
  - Each window saves its own independent scale and position per character (`scale`/`position`, `lootFilterScale`/`lootFilterPos`, `mapScale`/`mapPos`); companion windows automatically inherit the main journal scale until resized individually. Right-click any corner grip (or run `/dj position` to reset all windows) with zero idle `OnUpdate` overhead.
- **Minimap button visibility toggle (`UI/Settings.lua`, `MinimapButton.lua`, `Core.lua`)**:
  - Added a **Show minimap button** checkbox in Interface Options (`DungeonJourney`) and a `/dj minimap` slash command to hide or restore the minimap icon anytime (persisted in `DungeonJourneyDB.minimap.hide`).
- **Explicit macro slash commands (`Core.lua`)**:
  - Added `/dj toggle`, `/dj show`, `/dj hide`, and `/dj options` (aliases: `settings`, `config`) for cleaner macro and keybind support alongside `/dj`.
- **Architecture & Maintainer Handoff Guide (`ARCHITECTURE.md`)**:
  - Documented the project's engineering rules, WoW 3.3.5a (`Interface 30300`) & Lua 5.1 engine constraints, Warmane anti-disconnect guarantees, SavedVariables schema, localization contract, BiS variant model, and release verification checklist.

### Fixed
- **Completed Russian (`ruRU`) quest localization across WotLK, TBC, and Classic (`Locales/ruRU_Quests.lua`, `Locales/ruRU_World.lua`, `Locales/ruRU.lua`)**:
  - Added **117** missing/English official Blizzard 3.3.5a Russian quest objective descriptions (**63** Patch 3.1–3.3 WotLK dungeon & raid quests — Ulduar Algalon/Val'anyr, Trial of the Champion/Crusader, Frozen Halls, Icecrown Citadel Shadowmourne & Weekly Raids, Ruby Sanctum, Onyxia — plus **24** Quel'Delar/TBC, **24** Classic quests such as *Into the Scarlet Monastery* and *Dungeon Set 2*, and **6** chain/attunement entries) and fixed **4** untranslated quest titles (*The Power to Destroy...*, *Foror's Compendium*, *The Forging of Quel'Serrar*).
  - Translated the fallback objective string for **147** instant turn-in / ring-selection quests (ICC Ashen Verdict rings, *Shadow's Edge*, Violet Eye rings), all **50** quest-starting items (*Battered Hilt*, *Sealed Chest*, *Archivum Data Disc*, *Head of Onyxia*, *Reply-Code Alpha*, *Shattered Fragments of Val'anyr*, etc.), `Alcaz Island`, and the dungeon map `Level` tooltip label — bringing `ruRU` coverage to **100%** across all **1,240** dungeon & raid quests.
- **Fixed Settings panel footer overflowing past the right border (`Lib/RaemasFooter.lua`, `UI/Settings.lua`)**:
  - Split the attribution footer into two compact lines (copyright on line 1, copyable links on line 2 with proper EditBox width padding so `projects` is never clipped) and tightened checkbox row spacing (`26px`) so all options, the Language dropdown, and the footer fit cleanly inside WoW 3.3.5a's Interface Options frame.

---

## [3.1.0] - 2026-12-16

### Added
- **Interactive Dungeon & Raid World Map Pins (`API/DungeonMapPins.lua`, `Data/DungeonMaps335.lua`, `Locales/ruRU_Maps.lua`)**:
  - Draws **482 boss portrait pins** across **74 instance maps** directly on the WoW World Map (`M`) — works natively on all **24 WotLK dungeons & raids** on any stock 3.3.5a client (no map addon required), and automatically detects and enables all **50 Classic & TBC** maps when `WDM` is present.
  - Hovering any boss pin displays the boss name, level, linked active/available dungeon quests, and **spec-filtered loot preview** with **`[BiS]`** tags; left-clicking jumps straight to that boss in DungeonJourney (`UI:PrepareBoss`).
  - Draws **interior dungeon quest markers** per floor: available quest givers (`!`), ready/in-progress turn-ins (`?`), mob kill objectives (`•`), and **260+ ground quest objects/items** (books, herbs, chests, relics, tablets, crates — rendered with a dedicated golden chest icon `INV_Box_01`), plus quest badges directly on targeted bosses.
  - Handles WoW 3.3.5a's `GetCurrentMapAreaID() + 1` offset (cross-checked against `GetMapInfo()` to prevent adjacent ID collisions), multi-floor switching (`SetDungeonMapLevel`), `DungeonUsesTerrainMap` hybrid outdoor+indoor maps (Ulduar, Black Temple, Culling of Stratholme, Sunwell Plateau), and adds two Settings toggles (**Show bosses on dungeon maps** / **Show quests inside dungeon maps**).
- **Scrollable Boss & Active Quest Legend in Built-in Map Viewer (`UI/Window.lua`)**:
  - Upgraded the in-addon **Dungeon Map** window (`828×578`) across all **104 bundled `.blp` floor maps** with a clickable bilingual (`enUS`/`ruRU`) **Map Legend & Bosses** panel (zero dependency on `Atlas` or `WDM`).
  - Highlights numbered bosses and interior quest NPCs inline with `[?]` / `[•]` / `[!]` badges, shows quest + filtered `[BiS]` loot tooltips on hover, and displays a top **Active Quests** summary listing bosses, mobs, and `[Item]` ground quest objects for the current dungeon.
  - Adds an **Open Interactive Map (M)** button that auto-detects whether the client has that World Map (always available for WotLK; auto-hidden on vanilla clients without WDM for Classic/TBC).

### Fixed
- **Stock fullscreen Blizzard World Map support (`API/MapPins.lua`, `API/DungeonMapPins.lua`)**: outdoor dungeon quest pins and interior dungeon pins inherit `WorldMapDetailFrame`'s frame strata (`FULLSCREEN` on stock Blizzard World Map, `HIGH` on `Mapster`) and automatically close a fullscreen World Map when clicking a pin so DungeonJourney opens in front.
- **Zero-overhead English client loading (`Locales/ruRU_Maps.lua`)**: skips Russian map/object translations immediately on `enUS`/`enGB` clients and registers all 359 Russian interior mob & object labels cleanly in `DJ.locales.ruRU.strings`.

### Removed
- **Removed the 3D Boss Model Preview popup (`API/BossArt.lua`, `UI/Widgets.lua`, `/dj boss`)**: WoW 3.3.5a lacks `SetDisplayInfo` and cannot render uncached NPCs or humanoid armor textures (`Character\*.m2`) reliably via `SetCreature`. Boss cards and map pins stay clean and consistent with their MPQ-verified portraits and icons.

---

## [3.0.2] - 2026-12-15

### Changed
- **Restored high-contrast purple & gold `24×24` World Map dungeon quest pins** (so dungeon quests immediately stand out from yellow open-world Questie pins), while keeping NPC grouping, dungeon names in tooltips, and left-click to open the dungeon in DungeonJourney.
- **Enabled World Map dungeon quest pins by default** out of the box (including alongside `Questie-335`); toggling them off in Settings is remembered across sessions.

---

## [3.0.1] - 2026-12-15

### Changed
- **Redesigned World Map dungeon quest pins (`API/MapPins.lua`)**:
  - Replaced unrotated `24×24` purple squares (3.3.5a lacks `Texture:SetRotation`) with crisp `18×18` circular gold-obsidian medallions (`Media/BossLevelBadge.tga`) tinted violet-gold (`!`) and emerald-gold (`?`).
  - Stacked quests at the same NPC/location now merge cleanly into a single pin listing every quest in its tooltip.
  - Pin tooltips now show the target **dungeon/raid name**, and **left-clicking a pin** opens that instance directly in DungeonJourney.

### Fixed
- **Fixed 48 faction-locked quests wrongly tagged `Neutral`** across Classic, TBC, and WotLK (e.g., *Idols of the Feralfen*, *Gathering the Reagents*, *The Will of the Warchief*, *Slaying the Beast*, *The Fate of the Kingdom*, *A Most Puzzling Circumstance*, *Arugal Must Die*, *Deathstalkers in Shadowfang*) by cross-checking start/turn-in NPC factions against Questie-335.
- **Unblocked 8 neutral class/profession quests** (*Master of Potions*, *The Infernal Orb*, *Rage of Blood*, *Courser Antlers*, *Sealed Azure Bag*, *Magic Dust*, *Of Coursers We Know*, *Warrior Kinship*) that previously required a single-faction optional breadcrumb, and fixed `8423`'s zone (`Swamp of Sorrows`).
- **Fixed `Questie-335` auto-detection on startup**: `Core.lua` now checks `GetAddOnInfo("Questie-335")` / `GetAddOnInfo("Questie")` (since `DungeonJourney` loads alphabetically before `Questie-335`), disabling world map pins by default when Questie is enabled while always respecting manual user toggles in Settings.

---

## [3.0.0] - 2026-12-15

First versioned public SemVer release (superseding `2.9.x-335a` development builds).

### Added
- **Catalog Class Selector Bar (`Sets & Emblems` and `PvP`)**:
  - Compact row with **`Auto`**, **`All`**, and all **10 class crest icons** (from WoW's `UI-CharacterCreate-Classes` atlas) plus active class readout.
  - Defaults to **`Auto`** (follows the active Loot Filter class, or falls back to your character's class), collapsing the WotLK Sets sidebar from 36 rows down to 9 clean rows (5 Emblems, your class's Tier 10 / Tier 9 / Tier 7–8, and Misc Sets).
  - **1-click Tier / Season continuity**: clicking another class crest while viewing e.g. `Tier 10: Mage` switches straight to `Tier 10: Paladin` without losing your place.
  - Stored per character (`DungeonJourneyCharacterDB.catalogClass`).
- **Per-character filters & favourites**: Loot Filter settings, expansion/type toggles, `Hide Completed`, level-range toggle, and starred favourites (`★`) now save independently per character in `DungeonJourneyCharacterDB` while UI preferences (language, minimap angle, boss portraits, server query toggle, stat cache) stay account-wide in `DungeonJourneyDB`.
- **Standardized release versioning & `CHANGELOG.md`**: adopted SemVer (`3.0.0`) and Keep a Changelog format.

### Changed
- **Smart cross-class set viewing in Catalog**: explicitly clicking another class's tier or PvP set while your Loot Filter targets a different class now displays that full set cleanly instead of an empty filtered screen.
- **Widened Catalog search bar** after replacing the single `My Class` toggle with the dedicated Class Selector Bar.
- **`Best to farm:` strip in Loot Search**: buttons now size dynamically to each instance name so long localized names (e.g. `Цитадель Ледяной Короны (131)`) fit cleanly without clipping; when 5 very long names exceed row width, UTF-8-safe truncation trims only the name while preserving the green `(N)` drop count.

### Fixed
- Guarded `UI:Refresh()` when `/dj filter` is opened and interacted with before opening the main `/dj` window for the first time in a session.
- Fixed broken `#localization` / `#локалізація` badge anchor links in documentation.

---

## [2.9.5-335a] - 2026-12-14

Baseline standalone WotLK 3.3.5a build before SemVer transition.

### Added
- **Complete 3.3.5a instance coverage**: 81 dungeons and raids (Classic, TBC, WotLK), 572 bosses, 9,282 boss drops, 104 bundled `.blp` floor maps, interactive 3D boss preview, and automatic clear detection via achievements/statistics + `UNIT_DIED`.
- **Standalone Catalog (no `AtlasLoot` required)**: 6 categories, 187 entries, 463 pages, 10,497 items, and 303 pure spells/enchants (Reputations with live standing badges, PvP, Tier 1–10 & Emblem Sets, all 11 Professions + raid recipes/books, Collections, 7 World Bosses, and seasonal holiday bosses).
- **Spec Loot Filter & Warmane Lordaeron BiS list**: 10 classes, 32 specs, 18 stats (`ANY`/`ALL`), gear equip-level brackets (`1–80` + `My Level`), and 227 endgame Heroic BiS items across ICC 25H, RS 25H, ToGC 25H, Tier 10 (277), Ashen Verdict rings, Emblem of Frost, and crafted ICC BoEs.
- **Offline tooltips & Warmane anti-disconnect protection**: 16,719 precompiled offline item tooltips (including 497 Jewelcrafting gems and 2,786 `Spell.dbc` proc/equip descriptions) plus a single global `>=0.35s` manual server-query queue with session negative-cache.
- **Quests, Keys & Attunements**: 1,240 active 3.3.5a quests with prerequisite chains and NPC coordinates (from `Questie-335`, purged of removed Classic Naxx60/blacklisted entries), 19 dungeon keys, 7 raid attunements, and optional world map pins.
- **Live EN / RU localization**: instant in-header switching without `/reload`, `Auto` client detection, and zero-overhead `ruRU` file skipping on English clients (14.5 MB RAM on `enUS`, 18.5 MB on `ruRU`).

[Unreleased]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.3.1...HEAD
[3.3.1]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.3.0...v3.3.1
[3.3.0]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.2.0...v3.3.0
[3.2.0]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.1.0...v3.2.0
[3.1.0]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.0.2...v3.1.0
[3.0.2]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.0.1...v3.0.2
[3.0.1]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.0.0...v3.0.1
[3.0.0]: https://github.com/modcraft-lab/DungeonJourney-335a/releases/tag/v3.0.0
