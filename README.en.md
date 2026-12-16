# DungeonJourney (3.3.5a)

[![Version](https://img.shields.io/badge/Version-3.3.1-D49B35.svg?style=for-the-badge)](CHANGELOG.md)
[![WoW](https://img.shields.io/badge/WoW-3.3.5a_(12340)-1E6FA8.svg?style=for-the-badge)](https://www.warmane.com/)
[![Interface](https://img.shields.io/badge/Interface-30300-2D8A4E.svg?style=for-the-badge)](#installation)
[![Locales](https://img.shields.io/badge/Locales-enUS_%7C_enGB_%7C_ruRU-C4932E.svg?style=for-the-badge)](#6-localization)
[![Dependencies](https://img.shields.io/badge/Dependencies-None_(Standalone)-6F42C1.svg?style=for-the-badge)](#architecture--performance)
[![BiS](https://img.shields.io/badge/BiS-Warmane_Lordaeron_3.3.5a-B83B2A.svg?style=for-the-badge)](#warmane-lordaeron-bis-list)
[![License](https://img.shields.io/badge/License-MIT-555555.svg?style=for-the-badge)](LICENSE)

> [Українська версія (README.md)](README.md) · [Changelog (CHANGELOG.md)](CHANGELOG.md) · [Architecture & Maintainer Guide (ARCHITECTURE.md)](ARCHITECTURE.md)

Standalone dungeon, raid, loot, quest, attunement, and reward-catalog journal for **World of Warcraft: Wrath of the Lich King 3.3.5a (build 12340)**, tuned for **Warmane (Lordaeron / Icecrown)** with zero external dependencies (does not require `Atlas`, `AtlasLoot`, or `Questie-335`).

Covers the full 3.3.5a content pool: **81 dungeons and raids** (Classic, TBC, WotLK), **572 bosses**, **9,282 boss drops**, a **standalone non-dungeon Catalog** (6 sections, 187 entries, 463 pages: Reputations, PvP, Tier 1–10 & Emblem Sets, all 11 Professions + raid patterns/books, Collections, **7 World Bosses**, and seasonal holiday bosses — **10,497 items** and **303 pure spells/enchants**), **16,719 offline item tooltips** (including all Jewelcrafting gems), **1,240 active 3.3.5a quests** with prerequisite chains, **26 dungeon keys and raid attunements**, **104 bundled floor maps**, a **32-spec** loot filter, and the endgame Heroic **Warmane Lordaeron BiS list**.

---

## Origin & Inspiration

I was strongly inspired by two addons from **WoW Forever** (level 60 client) — **[DungeonJourney](https://www.curseforge.com/wow/addons/dungeonjourney)** and **[ForeverDungeonJournal](https://www.curseforge.com/wow/addons/dungeonjournal)** — and wanted that same cohesive, modern Dungeon Journal experience on **WotLK 3.3.5a** without juggling a stack of separate mods. For the 3.3.5a data layer (quests, floor maps, boss drops, and non-dungeon rewards), the project builds on the foundations of **Questie-335**, **Atlas**, and **AtlasLoot Enhanced**:

| Reference / Project | Original Authors | Links | What Was Used |
| :--- | :--- | :--- | :--- |
| **DungeonJourney** *(Forever: Dungeon Quest Journey)* | **Raemas** (`theraemasway.eu`) | [CurseForge](https://www.curseforge.com/wow/addons/dungeonjourney) | Instance preparation workflow: quest & pre-quest chains, character quest log/history tracking, dedicated Dungeon Keys and Raid Attunements tabs, optional world map pins |
| **ForeverDungeonJournal** *(DungeonJournal)* | **Exehn / ExehnTV** | [CurseForge](https://www.curseforge.com/wow/addons/dungeonjournal) | Encounter-Journal presentation: illustrated dungeon cards, boss portraits, header search, favourites, in-header language picker, and class/spec/stat loot filtering |
| **AtlasLoot Enhanced** *(v5.11.04)* | **Hegarol**, **Daviesh**, **Lag**, **Cellelach**, **Asurn**, **Pernicus** & AtlasLoot contributors | [CurseForge](https://www.curseforge.com/wow/addons/atlasloot-enhanced) | Boss loot table structure, World Bosses, Reputations, PvP, Tier 1–10 sets, Professions, Collections, Holiday events, and the manual server-query button concept |
| **Atlas** *(v1.17.0)* | **Dan Gilbert**, **Lothaer** & Atlas contributors | [CurseForge](https://www.curseforge.com/wow/addons/atlas) | Instance floor maps (104 `.blp` maps bundled locally under `Media/Maps/`) and bilingual (`enUS`/`ruRU`) boss/point map legends |
| **Questie / Questie-335** *(v9.5.1)* | **Questie Team** (Aero, Logon, Muehe, BreakBB, Drejjmit, Dyaxler, Schaka, Zoey & contributors) | [CurseForge](https://www.curseforge.com/wow/addons/questie) · [GitHub (3.3.5a)](https://github.com/Aldori15/Questie) | WotLK 3.3.5a quest database, prerequisite chains, NPCs, coordinates, `wotlkQuestFixes`, removed-quest blacklist, and Russian quest localization |
| **ClassLoot** & **Warmane Lordaeron BiS** | 3.3.5a / Warmane community | [BiS Spreadsheet (Google Sheets)](https://docs.google.com/spreadsheets/d/1HZK0H8YdVcQEXj8Lbne3n6nGqKMvmcb4_3ogM4erQrI/edit?gid=1718093767#gid=1718093767) | Class loot curation references and the recommended endgame Heroic BiS spreadsheet across all 32 specs |

Everything was ported to `Interface 30300` (Lua 5.1) and precompiled/verified against 3.3.5a `item_template`, `quest_template_locale` (AzerothCore), and client `DBC` tables (`Spell.dbc`, `GemProperties.dbc`, `SpellItemEnchantment.dbc`, `Faction.dbc`), so none of the reference addons are required at runtime.

---

## Screenshots

| Dungeons & Raids Overview | Inside an Instance: Quests, Pre-quests & Boss Loot |
| :---: | :---: |
| ![Overview](screenshots/overview.jpg) | ![Preparation](screenshots/preparation.jpg) |

| All Quests with NPC Coordinates & Statuses | Dungeon Keys & Raid Attunements |
| :---: | :---: |
| ![All Quests](screenshots/quests.jpg) | ![Dungeon Keys](screenshots/keys.jpg) |

| Global Loot Search by Spec, Level & Warmane BiS | Catalog (Reputations, PvP, Sets, Emblems, Professions) |
| :---: | :---: |
| ![Loot Search](screenshots/loot-search.jpg) | ![Catalog](screenshots/catalog.jpg) |

<p align="center">
  <strong>Loot Filter Window (Classes, 32 Specs, BiS, Equip Level Brackets, 18 Stats)</strong><br/><br/>
  <img src="screenshots/loot-filter.jpg" alt="Loot Filter" width="520" />
</p>

---

## Features

### 1. Complete Dungeon & Raid Coverage (Classic + TBC + WotLK)
| Expansion | 5-Player Dungeons | Raids (10 / 25 / 20 / 40) | Difficulties |
| :--- | :---: | :---: | :--- |
| **Classic** | 26 | 5 | Normal |
| **The Burning Crusade** | 16 | 9 | Normal / Heroic |
| **Wrath of the Lich King** | 16 | 9 | Normal / Heroic / 10N / 10H / 25N / 25H |
| **Total** | **58** | **23** | **81 instances, 572 bosses** |

- **Illustrated cards & boss portraits** with filters by expansion, type (`All Types / 5-Player Dungeons / Raids`), level range, favourites, hide completed, and **`With Loot`** (show only instances dropping items matching your active Loot Filter).
- **Corner window resizer** (WIM-style bottom-right grip) on the **Main Journal** (`65%–125%`), **Loot Filter** (`65%–125%`), and **Dungeon Map** (`65%–135%`) windows — smooth proportional scaling with zero layout glitches; each window remembers its own scale and position (right-click any corner grip to reset, `/dj position` resets all windows).
- **Auto-select current dungeon or raid** (Atlas-style, toggleable in Settings): opening DungeonJourney inside an instance jumps directly to that dungeon or raid and selects its active difficulty (`Normal`/`Heroic`/`10N`/`10H`/`25N`/`25H`), including multi-wing subzone detection (Scarlet Monastery, Dire Maul, Blackrock Spire, Stratholme).
- **Automatic clear tracking** via 3.3.5a achievements/boss-kill statistics (`GetAchievementCriteriaInfo`, `GetStatistic`) and live `UNIT_DIED` detection.
- **104 bundled `.blp` instance maps with Boss & Quest Legend** (`Media/Maps/`): works on **any** stock 3.3.5a client with zero external dependencies (no `Atlas`, `Mapster`, or HD client needed) — click **Map** inside any dungeon or raid to browse multi-floor maps alongside a clickable bilingual (`enUS`/`ruRU`) boss/point legend with inline `[•]`/`[?]`/`[!]` quest badges, filtered `[BiS]` loot tooltips, and an **Active Quests** summary showing bosses, mobs, and `[Item]` ground quest objects inside the instance.
- **Interactive Boss, Quest & Ground-Item Pins on World Map (`M`)**: works natively with **no map addons required** — on both the stock fullscreen Blizzard World Map and `Mapster` / `ElvUI`. On a stock 3.3.5a client, all **24 WotLK instances & raids** are supported out of the box; if `WDM` is present, all **50 Classic + TBC** maps are auto-detected (482 boss pins, `!`/`?` quest NPCs, `•` kill objectives, and dedicated chest icons for ground quest objects/items). Both boss and quest layers can be toggled in Settings.

### 2. Spec Loot Filter, Leveling Gear Finder & Warmane Lordaeron BiS List
- **All 10 WotLK classes & 32 specs**: filters usable armor, weapons, and role-relevant stats automatically, or combine Armor, Slot, Weapon, **18 stats** (`ANY` / `ALL`), and minimum `iLvl` manually.
- **Equipment level brackets (`1–19`, `20–29`, …, `71–79`, `80`, `My Level`)** + **`Best to farm:`** quick bar listing the top 5 dungeons with the most matching drops for your spec and level bracket.
- **Copy Spec to Checkboxes** button to turn any spec preset into an editable manual filter.
- **Per-character filters & favourites**: Loot Filter rules, expansion/type toggles, hide-completed state, and starred favourites are stored per character in `DungeonJourneyCharacterDB`, so alts never overwrite each other.

#### Warmane Lordaeron BiS List
Toggle **`BiS items only (WotLK)`** in the Loot Filter window, or read gold **`[BiS]`** spec tags directly in dungeon drops, the Catalog, global Loot Search (`+ Catalog`), and tooltips:
- Includes **227 endgame Heroic BiS items** from the recommended [Warmane Lordaeron BiS spreadsheet (Google Sheets)](https://docs.google.com/spreadsheets/d/1HZK0H8YdVcQEXj8Lbne3n6nGqKMvmcb4_3ogM4erQrI/edit?gid=1718093767#gid=1718093767) (applicable to Icecrown as well) across all **32 specs**:
  - **ICC 25 Heroic** (`277` / `284`, with accurate class-matched `52028` / `52029` / `52030` Heroic T10 tokens),
  - **Ruby Sanctum 25 Heroic** (`284`),
  - **ToGC 25 Heroic** (`258`, full Tribute 50/50 chest with all 10 `272` cloaks, `258` weapons, and T9.5 Regalia tokens),
  - **Non-boss BiS slots** (in the Catalog tab and in Loot Search when `+ Catalog` is enabled): per-spec **Sanctified Tier 10 (`277`)** (including Shadow T10 offpieces for Discipline Priest), **Ashen Verdict Exalted rings** (`277`), **Emblem of Frost** relics/cloaks/trinkets (`264`), and **Crafted ICC BoEs** (`264`).
- Handles **off-tier BiS** properly (e.g., Leather pieces for Fury Warrior / Ret Paladin / DK, or Cloth pieces for Balance Druid / Elemental / Resto Shaman pass the spec BiS check even with strict armor enabled).
- **Shadowmourne & Val'anyr build variants without spec bloat**: keeps the clean **32 WoW specs** while annotating diverging items directly in `[BiS]` badges and tooltips with inline legendary weapon icons (`with SM` / `no SM` for Fury/Arms Warrior, Ret Paladin, Unholy/Blood DPS DK; `with Val'anyr` / `no Val'anyr` for Holy Priest and Resto Druid). A dedicated **`BiS without Shadowmourne & Val'anyr`** toggle in the Loot Filter hides legendaries and legendary-only off-pieces (e.g., Fury SM boots/wrists) while keeping non-legendary BiS picks (*Glorenzelg*, *Cryptmaker*, *Oathbinder*, *Returning Footfalls*, *Royal Scepter*).

### 3. Standalone Catalog (Reputations, PvP, Sets & Emblems, Professions, Collections, World Events)
A dedicated **Catalog** tab brings non-dungeon `AtlasLoot` browsing into DungeonJourney with zero dependency on `AtlasLoot`:
- **Reputations (42 Classic / TBC / WotLK entries)**: reads live character standing via `GetFactionInfoByID` and displays a color-coded badge (`Friendly` → `Exalted`) in the sidebar and header (including Ashen Verdict rings/patterns and Shattrath Flasks).
- **PvP (41 entries)**: WotLK Arena Sets S5–S8, Wrathful Weapons, Lv 80 Non-Set Epics & Accessories, Wintergrasp, Venture Bay, TBC Arena S1–S4, Lv 70 accessories & Outland World PvP, Classic Rank Sets, and Battlegrounds (AB, WSG, AV).
- **Sets & Emblems (58 entries)**: all Emblem/Badge vendors (Frost, Triumph, Conquest, Valor, Heroism, Badge of Justice) plus all **Tier 1–10** and **Dungeon 1–3** class sets with `iLvl`-labeled sections (Tier 10 `251 / 264 / 277`).
- **Quick Class Selector Bar** (in `Sets & Emblems` and `PvP`): **`Auto`** mode (follows active Loot Filter or your character's class, trimming the WotLK Sets sidebar from 36 rows down to 9), **`All`**, and **10 class crest buttons** with 1-click tier continuity (`Tier 10: Mage → Tier 10: Paladin`).
- **Professions (17 entries)**: all 11 professions (Alchemy, Blacksmithing, Enchanting, Engineering, Jewelcrafting, Leatherworking, Tailoring, Inscription + Major/Minor Glyphs by class, Mining, Cooking, First Aid), Crafted Sets, Crafted Epic Weapons, Profession Dailies, plus **Raid Patterns, Enchants & Books** (Ulduar, ToC, BT, Sunwell, MC, AQ, ZG, Dire Maul). Pure spells and enchants (303 entries) open 100% locally via `spell:<id>` from `Spell.dbc` with zero server queries.
- **Collections (7 entries)**: Mounts, Vanity Pets, Heirlooms, Legendary Items, Tabards, BoE World Epics, and TCG Card Game items.
- **World Events & World Bosses (22 entries)**: **7 World Bosses** (Doom Lord Kazzak, Doomwalker, Azuregos, and the 4 Dragons of Nightmare), Argent Tournament, Darkmoon Faire, all seasonal holidays including **event bosses** (Coren Direbrew, Brew of the Month, Headless Horseman, Lord Ahune), Fishing Extravaganza, Gurubashi Arena, Skettis, Abyssal Council, Ethereum Prison, and Scourge/Elemental Invasions.
- Fully wired into the **Loot Filter** (`hide` or `dim` non-matching gear), debounced catalog search, and global **Loot Search** (`+ Catalog` toggle with one-click **`Open Catalog`** jump).

### 4. Offline Item Tooltips & Warmane Anti-Disconnect Safety
On Warmane, calling `GameTooltip:SetHyperlink` automatically on uncached items triggers anti-spam disconnects. `DungeonJourney` avoids this by design:
- **16,719 full offline item tooltips** ([Data/ItemTooltips335.lua](DungeonJourney/Data/ItemTooltips335.lua) + [Locales/enUS_ItemTips.lua](DungeonJourney/Locales/enUS_ItemTips.lua) + [Locales/ruRU_ItemTips.lua](DungeonJourney/Locales/ruRU_ItemTips.lua)): armor, weapon damage/speed/DPS, primary stats, green ratings, colored sockets, **634 socket bonuses & Jewelcrafting gem stats** (`GemProperties.dbc` + `SpellItemEnchantment.dbc`), and **2,786 `Equip` / `Use` / `Chance on hit` descriptions** extracted directly from 3.3.5a `Spell.dbc` (both English and Russian).
- **Single global query throttle**: zero automatic uncached queries; all manual queries (Right-click, hover query mode, dungeon cache warmer) share one `>=0.35s` rate limiter with a session negative-cache so items absent from the realm are never re-queried.
- **Manual & throttled `Query Server` button** (AtlasLoot-style):
  - `Left-click`: toggle safe hover caching (~3 items/sec).
  - `Right-click` on the dungeon `Query Server` button: safely cache all uncached items in the current instance one by one.
  - `Right-click` any item icon or catalog row: query that single item from the server.
  - `Shift+Left-click`: link cached item or enchant spell in chat (if uncached, safely queries it instead of sending a malformed link); `Ctrl+Left-click`: preview cached items in Dressing Room.

### 5. Quests, Pre-Quests, Keys & Raid Attunements
- **1,240 active 3.3.5a dungeon and raid quests** sourced from `Questie-335` (cleaned of removed Classic Naxxramas 60 and blacklisted quests; includes Shadowmourne Infusions, Val'anyr, and ICC weeklies) with prerequisite chains, quest log/history status evaluation, next-step hints, NPC coordinates, and high-contrast purple `!`/`?` world map pins (enabled by default, grouped by NPC, click to open dungeon; can be toggled off in Settings).
- **19 dungeon keys & 7 raid attunements** across Classic, TBC, and WotLK with bag/bank key detection (including separate Alliance/Horde keys and reputations for Hellfire Citadel Heroic), full Frozen Halls unlock chains, Algalon 10/25, and Karazhan.

### 6. Localization
- Built-in **English (`enUS` / `enGB`)** and **Russian (`ruRU`)** covering UI, instances, bosses, quests, item names, and offline `Spell.dbc` tooltips.
- **`Auto`** mode activates **English** automatically on `enUS`/`enGB` clients and **Russian** on `ruRU` clients (and safely falls back to English if `ruRU` SavedVariables are copied to an English client lacking Cyrillic glyphs).
- Top-right header language dropdown (**`English v` / `Русский v`**) switches the entire UI and tooltips **live without `/reload`**.

---

## Architecture & Performance

- **Zero external dependencies**: no `Dependencies` or `OptionalDeps` in `DungeonJourney.toc`.
- **Low 32-bit Lua 5.1 memory footprint**: **14.5 MB** on `enUS`/`enGB` clients (all `ruRU*.lua` files skip immediately at load time) and **18.5 MB** on `ruRU` clients thanks to string-packed `ItemTooltips335.lua` (~0.15s load time across 62 Lua files).
- **No idle `OnUpdate` frames and minimal raid overhead**: the internal timer frame hides itself when empty; bag/quest events only mark a `dirty` flag while the window is closed; `COMBAT_LOG_EVENT_UNFILTERED` exits on line 1 unless `subEvent == "UNIT_DIED"`; no `CRITERIA_UPDATE` handler.
- **Virtualized scrolling**: `LootSearch` and the dual-pane `Catalog` view reuse fixed pools of flat-texture frames with static script handlers (`0` `SetScript` calls while scrolling), debounced search boxes, and viewport culling on instance/boss views.
- **Small SavedVariables**: a few KB on disk (up to ~70 KB with cached item stats); `.blp`/`.tga` maps and banners in `Media/` are loaded on demand by the WoW texture manager only when opened.

---

## Installation

1. Copy the [`DungeonJourney/`](DungeonJourney/) folder into your WoW 3.3.5a addons directory:
   ```text
   <WoW 3.3.5a Directory>\Interface\AddOns\DungeonJourney
   ```
   *(Verify that `DungeonJourney.toc` sits directly inside `Interface\AddOns\DungeonJourney\`.)*
2. Enable **DungeonJourney (3.3.5a)** on the character select screen under **AddOns**.
3. Log in and click the Journal tome icon (`INV_Misc_Book_07`) on your minimap, or type `/dj`.

---

## Slash Commands

| Command | Description |
| :--- | :--- |
| `/dj` (or `/dj toggle`, `/dj show`, `/dj hide`) | Toggle, show, or hide main journal window (macro-friendly) |
| `/dj minimap` | Show or hide the minimap button |
| `/dj options` (or `/dj settings`) | Open addon settings panel |
| `/dj filter` or `/dj loot` | Toggle Loot Filter window |
| `/dj lang [auto \| enUS \| ruRU]` | Show or switch interface language live |
| `/dj position` | Reset position and scale of all windows |
| `/dj legacy [copy]` | Print or copy clear status across all 81 instances |
| `/dj legacy set <key> cleared\|open\|auto` | Manually override instance clear status |
| `/dj status <questID>` | Inspect quest status resolution |
| `/dj compat` / `/dj debug` | Client and database diagnostics |

---

## Credits & License

Huge thanks to the original addon authors whose ideas and years of work made this 3.3.5a adaptation possible:

- **[DungeonJourney](https://www.curseforge.com/wow/addons/dungeonjourney)** *(Classic / WoW Forever)* — **Raemas** ([CurseForge](https://www.curseforge.com/members/raemas/projects), [theraemasway.eu](https://theraemasway.eu/)).
- **[ForeverDungeonJournal](https://www.curseforge.com/wow/addons/dungeonjournal)** *(WoW Forever)* — **Exehn / ExehnTV** ([CurseForge](https://www.curseforge.com/wow/addons/dungeonjournal)).
- **[AtlasLoot Enhanced](https://www.curseforge.com/wow/addons/atlasloot-enhanced)** — **Hegarol**, **Daviesh**, **Lag**, **Cellelach**, **Asurn**, **Pernicus** & AtlasLoot contributors.
- **[Atlas](https://www.curseforge.com/wow/addons/atlas)** — **Dan Gilbert**, **Lothaer** & Atlas contributors.
- **[Questie](https://www.curseforge.com/wow/addons/questie)** & **[Questie-335](https://github.com/Aldori15/Questie)** — **Questie Team** (Aero, Logon, Muehe, BreakBB, Drejjmit, Dyaxler, Schaka, Zoey & 3.3.5a backport contributors).
- **ClassLoot** & the recommended [Warmane Lordaeron BiS spreadsheet](https://docs.google.com/spreadsheets/d/1HZK0H8YdVcQEXj8Lbne3n6nGqKMvmcb4_3ogM4erQrI/edit?gid=1718093767#gid=1718093767) — WotLK 3.3.5a / Warmane community.

Released under the [MIT License](LICENSE) with full attribution to all original projects.
