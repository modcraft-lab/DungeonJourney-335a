# Changelog

Notable changes to **DungeonJourney (3.3.5a)**. Follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [Unreleased]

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

[Unreleased]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.4.0...HEAD
[3.4.0]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.3.1...v3.4.0
[3.3.1]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.3.0...v3.3.1
[3.3.0]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.2.0...v3.3.0
[3.2.0]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.1.0...v3.2.0
[3.1.0]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.0.2...v3.1.0
[3.0.2]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.0.1...v3.0.2
[3.0.1]: https://github.com/modcraft-lab/DungeonJourney-335a/compare/v3.0.0...v3.0.1
[3.0.0]: https://github.com/modcraft-lab/DungeonJourney-335a/releases/tag/v3.0.0
