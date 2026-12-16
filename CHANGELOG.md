# Changelog

All notable changes to **DungeonJourney (3.3.5a)** are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html) (`MAJOR.MINOR.PATCH`):
- **MAJOR** — major milestones or breaking SavedVariables/layout changes
- **MINOR** — new features, content expansions, or UX improvements
- **PATCH** — bug fixes, data corrections, and performance tweaks

---

## [Unreleased]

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

[Unreleased]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.1.0...HEAD
[3.1.0]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.0.2...v3.1.0
[3.0.2]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.0.1...v3.0.2
[3.0.1]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.0.0...v3.0.1
[3.0.0]: https://github.com/modcraft-lab/DungeonJourney-335a/releases/tag/v3.0.0
