# DungeonJourney (3.3.5a)

[![Version](https://img.shields.io/badge/Version-3.5.0-D49B35.svg?style=for-the-badge)](CHANGELOG.md)
[![WoW](https://img.shields.io/badge/WoW-3.3.5a_(12340)-1E6FA8.svg?style=for-the-badge)](https://www.warmane.com/)
[![Interface](https://img.shields.io/badge/Interface-30300-2D8A4E.svg?style=for-the-badge)](#installation)
[![Locales](https://img.shields.io/badge/Locales-enUS_%7C_enGB_%7C_ruRU-C4932E.svg?style=for-the-badge)](#6-localization)
[![Dependencies](https://img.shields.io/badge/Dependencies-None_(Standalone)-6F42C1.svg?style=for-the-badge)](#architecture--performance)
[![BiS](https://img.shields.io/badge/BiS-Warmane_Lordaeron_3.3.5a-B83B2A.svg?style=for-the-badge)](#warmane-lordaeron-bis-list)
[![License](https://img.shields.io/badge/License-MIT-555555.svg?style=for-the-badge)](LICENSE)

> [Українська версія (README.md)](README.md) · [Changelog (CHANGELOG.md)](CHANGELOG.md) · [Architecture & Maintenance (ARCHITECTURE.md)](ARCHITECTURE.md)

Standalone dungeon, raid, loot, quest, attunement, and reward-catalog journal for **WoW: Wrath of the Lich King 3.3.5a (build 12340)**. Built for **Warmane (Lordaeron / Icecrown)** and runs without `Atlas`, `AtlasLoot`, or `Questie-335` installed.

Includes 81 dungeons and raids (572 bosses, 9,282 drops), a non-dungeon reward Catalog (reputations, PvP, emblems, Tier 1–10 sets, professions, collections, world bosses, and seasonal events — 10,497 items and 303 enchants/spells), 16,719 offline item tooltips, 1,315 quests with prerequisite chains, 26 keys and raid attunements, 104 floor maps, a 32-spec loot filter, and the Warmane Lordaeron Heroic BiS list.

---

## Origin & Sources

Inspired by two level-60 **WoW Forever** addons — **[DungeonJourney](https://www.curseforge.com/wow/addons/dungeonjourney)** and **[ForeverDungeonJournal](https://www.curseforge.com/wow/addons/dungeonjournal)** — and adapted to **WotLK 3.3.5a** on top of data from **Questie-335**, **Atlas**, and **AtlasLoot Enhanced**:

| Project | Authors | Links | Used For |
| :--- | :--- | :--- | :--- |
| **DungeonJourney** *(Forever: Dungeon Quest Journey)* | Raemas (`theraemasway.eu`) | [CurseForge](https://www.curseforge.com/wow/addons/dungeonjourney) | Instance preparation flow: quest & pre-quest trees, character quest tracking, Dungeon Keys and Raid Attunements tabs, world map pins |
| **ForeverDungeonJournal** *(DungeonJournal)* | Exehn / ExehnTV | [CurseForge](https://www.curseforge.com/wow/addons/dungeonjournal) | Encounter-Journal layout: dungeon cards, boss portraits, header search, favourites, language switcher, class/spec loot filtering |
| **AtlasLoot Enhanced** *(v5.11.04)* | Hegarol, Daviesh, Lag, Cellelach, Asurn, Pernicus & contributors | [CurseForge](https://www.curseforge.com/wow/addons/atlasloot-enhanced) | Boss loot tables, World Bosses, Reputations, PvP, Tier 1–10 sets, Professions, Collections, Holiday events, and manual server query button |
| **Atlas** *(v1.17.0)* | Dan Gilbert, Lothaer & contributors | [CurseForge](https://www.curseforge.com/wow/addons/atlas) | 104 floor maps (`.blp` in `Media/Maps/`) and `enUS`/`ruRU` map legends |
| **Questie / Questie-335** *(v9.5.1)* | Questie Team (Aero, Logon, Muehe, BreakBB, Drejjmit, Dyaxler, Schaka, Zoey & contributors) | [CurseForge](https://www.curseforge.com/wow/addons/questie) · [GitHub (3.3.5a)](https://github.com/Aldori15/Questie) | 3.3.5a quest database, prerequisites, NPCs, coordinates, `wotlkQuestFixes`, removed-quest blacklist, Russian quest titles |
| **ClassLoot** & **Warmane Lordaeron BiS** | 3.3.5a / Warmane community | [BiS Spreadsheet (Google Sheets)](https://docs.google.com/spreadsheets/d/1HZK0H8YdVcQEXj8Lbne3n6nGqKMvmcb4_3ogM4erQrI/edit?gid=1718093767#gid=1718093767) | Class loot mapping and Heroic BiS selections across 32 specs |

Ported to `Interface 30300` (Lua 5.1) and cross-checked against AzerothCore 3.3.5a (`item_template`, `quest_template_locale`) and client DBC files (`Spell.dbc`, `GemProperties.dbc`, `SpellItemEnchantment.dbc`, `Faction.dbc`).

---

## Screenshots

> Screenshots were taken on an HD 3.3.5a client with an MPQ patch that adds dungeon maps, and with [Mapster](https://www.curseforge.com/wow/addons/mapster) for the World Map. On a stock client without that patch, pins inside Classic and TBC instances are not shown (see the World Map section below); the rest of the interface looks the same.

| TBC Overview: matching loot per difficulty (Loot Filter on) | Inside an Instance: quests, vertical boss rail and pinned difficulty tabs |
| :---: | :---: |
| ![Overview with loot badges](screenshots/overview-loot-badges.jpg) | ![Inside an instance](screenshots/instance-preparation.jpg) |

| Wide 2-column loot view: boss list and 2-column drop grid | Wide 2-column loot view with Loot Filter: matches per boss |
| :---: | :---: |
| ![Wide 2-column loot view](screenshots/wide-loot-mode.jpg) | ![Wide 2-column loot view filtered](screenshots/wide-loot-filtered.jpg) |

| All Quests with statuses | Dungeon Keys |
| :---: | :---: |
| ![All Quests](screenshots/all-quests.jpg) | ![Dungeon keys](screenshots/dungeon-keys.jpg) |

| Loot Search: spec BiS from level-80 raids | Loot Search: WotLK dungeons and Best to farm |
| :---: | :---: |
| ![Loot Search BiS](screenshots/loot-search-bis.jpg) | ![Loot Search dungeons](screenshots/loot-search-dungeons.jpg) |

| Catalog: sets and emblems with class bar | Catalog: reputations with current standing |
| :---: | :---: |
| ![Catalog sets](screenshots/catalog-sets.jpg) | ![Catalog reputations](screenshots/catalog-reputations.jpg) |

| World Map: a purple `!` can be taken now | A red `!`: the tooltip says what is missing |
| :---: | :---: |
| ![World Map quest pins](screenshots/worldmap-quest-available.jpg) | ![Quest that can't be taken yet](screenshots/worldmap-quest-locked.jpg) |

<p align="center">
  <strong>Quest objective pins on an instance map</strong><br/><br/>
  <img src="screenshots/dungeon-map-pins.jpg" alt="Instance map pins" width="640" />
</p>

| WotLK Dungeons Overview | Wishlist |
| :---: | :---: |
| ![WotLK overview](screenshots/overview-wotlk.jpg) | ![Wishlist](screenshots/wishlist.jpg) |

<p align="center">
  <strong>Loot Filter Window (Classes, 32 Specs, BiS, Equip Level Brackets, 18 Stats)</strong><br/><br/>
  <img src="screenshots/loot-filter.jpg" alt="Loot Filter" width="520" />
</p>

---

## Features

### 1. Dungeons, Raids & Maps (Classic + TBC + WotLK)
| Expansion | 5-Player Dungeons | Raids (10 / 25 / 20 / 40) | Difficulties |
| :--- | :---: | :---: | :--- |
| Classic | 26 | 5 | Normal |
| The Burning Crusade | 16 | 9 | Normal / Heroic |
| Wrath of the Lich King | 16 | 9 | Normal / Heroic / 10N / 10H / 25N / 25H |
| **Total** | **58** | **23** | **81 instances, 572 bosses** |

- **Overview, filters & sorting**: filter by expansion, type (`All Types / 5-Player Dungeons / Raids`), level range, favourites (`★`), completed state, and `With Loot` (instances dropping items that match the active Loot Filter), plus a level/difficulty sort toggle (ascending or descending). Instances can be starred either from Overview cards or inside the open instance banner.
- **Matching loot per difficulty**: with the Loot Filter on, each instance card shows one badge per difficulty (`Normal 0` / `Heroic 3`, raids `10N` / `25N` / `10H` / `25H`). The same counts appear on the difficulty tabs of the boss pane and in the card tooltip.
- **Vertical boss rail, pinned difficulty tabs and 2-column loot view**: a vertical column of boss portraits sits along the left edge of the Bosses & Loot pane (scrollable in raids with 15+ bosses) for 1-click selection. Difficulty tabs, filters and `Collapse All` / `Expand All` stay pinned above the drop list, and `2 Columns` expands loot to full width: boss list with drop/BiS/wishlist counts on the left, 2-column item grid on the right (saved per character).
- **Named rail thumbnails**: the square thumbnails on the left of an open instance and of the attunement tabs show the instance name at the bottom in the journal's display font; long names wrap onto several lines in a smaller size.
- **Resizable windows**: bottom-right corner grip scales the Main Journal (`65%–125%`), Loot Filter (`65%–125%`), and Dungeon Map (`65%–135%`) proportionally and saves scale/position per character (right-click grip to reset, `/dj position` to reset all).
- **Auto-select current instance** (Settings option): opening the journal inside a dungeon or raid opens that instance and its active difficulty, including subzone wing detection for Scarlet Monastery, Dire Maul, Blackrock Spire, and Stratholme.
- **Clear tracking**: reads 3.3.5a achievements and boss-kill statistics (`GetAchievementCriteriaInfo`, `GetStatistic`) plus `UNIT_DIED` on final bosses.
- **104 bundled `.blp` floor maps** (`Media/Maps/`): available via the `Map` button inside each instance, paired with an Active Quests summary (bosses, mobs, ground items) and a clickable `enUS`/`ruRU` legend with loot tooltips.
- **World Map (`M`) pins inside instances**: boss pins, `!`/`?` quest NPCs, `•` kill targets, and ground quest objects on the Blizzard World Map or `Mapster` / `ElvUI`. Works natively on all 24 WotLK maps, and on 50 Classic/TBC maps when `WDM` is installed.

### 2. Loot Filter, Wishlist & BiS List
- **10 classes & 32 specs**: filter automatically by spec (armor, weapons, role stats) or combine Armor, Slot, Weapon, 18 stats (`ANY` / `ALL`), and minimum `iLvl` manually (`Copy Spec to Checkboxes` populates manual checkboxes from a spec preset).
- **Leveling brackets (`1–19` … `71–79`, `80`, `My Level`)**: filters by equip level and lists the top 5 dungeons with matching drops in the `Best to farm:` bar.
- **Wishlist (`★ Wishlist`)**: star any item in Loot Search, Boss Loot, or Catalog. Starring a dungeon or raid drop automatically marks its instance in Favourites (removing the last wishlisted item from an auto-starred instance clears that auto-star while leaving manually starred instances untouched). The `★ Wishlist` tab lists saved items with current reputation standing, local `[Equipped]` / `[In Bags/Bank]` status, `Remove Obtained`, and direct jumps to the boss or Catalog page.
- **Per-character state**: filters, wishlist, and favourites are stored per character in `DungeonJourneyCharacterDB`.

#### Warmane Lordaeron BiS List
Enable `BiS items only (WotLK)` in the Loot Filter or view `[BiS]` tags on boss drops, Catalog items, Loot Search (`+ Catalog`), and tooltips:
- Covers 227 Heroic BiS items from the [Warmane Lordaeron BiS spreadsheet (Google Sheets)](https://docs.google.com/spreadsheets/d/1HZK0H8YdVcQEXj8Lbne3n6nGqKMvmcb4_3ogM4erQrI/edit?gid=1718093767#gid=1718093767) (also applicable to Icecrown) across all 32 specs: ICC 25H (`277`/`284` including class tokens), Ruby Sanctum 25H (`284`), ToGC 25H (`258` and `272` Tribute 50/50 cloaks), plus Catalog BiS items — Sanctified Tier 10 (`277`), Ashen Verdict rings (`277`), Emblem of Frost items (`264`), and crafted ICC BoEs (`264`).
- Preserves off-tier BiS items (e.g. Leather/Cloth pieces for Plate/Mail specs) even when strict armor filtering is on.
- **Shadowmourne & Val'anyr variants**: keeps 32 specs and labels diverging items with `with SM` / `no SM` or `with Val'anyr` / `no Val'anyr`. The `BiS without Shadowmourne & Val'anyr` checkbox excludes legendaries and legendary-dependent off-pieces while keeping non-legendary BiS items.

### 3. Reward Catalog
The `Catalog` tab covers 6 sections (187 entries, 463 pages) without requiring `AtlasLoot`:
- **Reputations (42 Classic / TBC / WotLK factions)** with character standing read via `GetFactionInfoByID`.
- **PvP (41 entries)**: Arena S1–S8, non-set epics, Wintergrasp, Venture Bay, Outland World PvP, Classic ranks, and Battlegrounds.
- **Sets & Emblems (58 entries)**: Emblem/Badge vendors, Tier 1–10 (T10 split into `251 / 264 / 277`), and Dungeon 1–3 sets, with a class bar (`Auto`, `All`, and 10 class icons) for Sets and PvP.
- **Professions (17 entries)**: all 11 professions, class glyphs, crafted sets/weapons, dailies, and raid patterns. Pure enchants/spells (303 entries) use local `spell:<id>` tooltips from `Spell.dbc`.
- **Collections (7 entries)**: mounts, pets, heirlooms, legendaries, tabards, BoE world epics, TCG items.
- **World Events & Bosses (22 entries)**: 7 World Bosses, Argent Tournament, Darkmoon Faire, seasonal holiday bosses, Fishing Extravaganza, Gurubashi Arena, Skettis, invasions.

### 4. Offline Item Tooltips & Warmane Query Throttle
Automatic `GameTooltip:SetHyperlink` calls on uncached item IDs cause disconnects on Warmane. To avoid that:
- 16,719 items ship with offline tooltips ([Data/ItemTooltips335.lua](DungeonJourney/Data/ItemTooltips335.lua), [Locales/enUS_ItemTips.lua](DungeonJourney/Locales/enUS_ItemTips.lua), [Locales/ruRU_ItemTips.lua](DungeonJourney/Locales/ruRU_ItemTips.lua)) covering armor, weapon damage/speed/DPS, stats, ratings, sockets, 634 socket bonuses/gem stats, and 2,786 `Spell.dbc` `Equip`/`Use`/`Chance on hit` lines.
- Uncached items are never queried automatically. Manual queries share a single `>= 0.35s` queue with a session negative-cache for missing IDs.
- `Query Server` button: `Left-click` toggles hover caching (~3 items/sec), `Right-click` on the dungeon button caches the open instance sequentially, `Right-click` on an item queries that ID, `Shift+Left-click` links cached items in chat, and `Ctrl+Left-click` opens Dressing Room for cached items.

### 5. Quests, Keys & Raid Attunements
- **1,315 3.3.5a dungeon and raid quests** from `Questie-335` and AzerothCore (excluding removed Classic Naxxramas 60 quests and unrelated open-world turn-ins) with prerequisite chains, log/history status checks, next-step hints, and NPC coordinates. Every availability condition is checked against AzerothCore: side, race, class, level, previous quests, reputation, profession, required items, and whether the quest giver will talk to you at all (Unfriendly faction NPCs won't).
- **World Map `!` / `?` quest pins**: grouped by NPC, with dungeon names in tooltips and click-to-open. A quest whose earlier steps are done but that still needs reputation, a profession, an item or a few more levels gets a red `!`, and the tooltip says what is missing (can be turned off in Settings). Settings include 5 icon styles with preview (Purple/Blue/Gold without background, Round Medallion, Purple Square) or an off toggle.
- **19 dungeon keys & 7 raid attunements** with bag/bank key checks (including Alliance/Horde Hellfire Citadel Heroic keys, Frozen Halls chains, Algalon 10/25, and Karazhan).

### 6. Localization
- Built-in **English (`enUS` / `enGB`)** and **Russian (`ruRU`)** across UI, instances, bosses, all 1,315 quests, item names, and offline tooltips.
- `Auto` selects the client locale (falling back to English if Cyrillic glyphs are unavailable).
- The header language dropdown switches UI and tooltips live without `/reload`.

---

## Architecture & Performance

- **No external dependencies**: no `Dependencies` or `OptionalDeps` in `DungeonJourney.toc`.
- **32-bit memory usage**: ~14.5 MB on `enUS`/`enGB` (`ruRU*.lua` files return early on non-Russian clients) and ~18.5 MB on `ruRU` via string-packed tooltips across 65 Lua files.
- **No idle `OnUpdate`**: timer frame hides when empty; corner resizer runs `OnUpdate` only during drag; `COMBAT_LOG_EVENT_UNFILTERED` checks only `UNIT_DIED`; bag/quest events defer redraws while the window is closed.
- **Virtualized lists**: `LootSearch`, `Catalog`, and `Wishlist` reuse fixed pools of flat-texture rows without `SetBackdrop`, and dungeon/boss views cull off-screen items.

See [ARCHITECTURE.md](ARCHITECTURE.md) for engine details and maintenance rules.

---

## Installation

1. Copy [`DungeonJourney/`](DungeonJourney/) into your WoW 3.3.5a addons folder:
   ```text
   <WoW 3.3.5a Directory>\Interface\AddOns\DungeonJourney
   ```
   *(`DungeonJourney.toc` must be directly inside `Interface\AddOns\DungeonJourney\`.)*
2. Enable **DungeonJourney (3.3.5a)** under **AddOns** on the character select screen.
3. Click the minimap tome icon or type `/dj` in game.

---

## Slash Commands

| Command | Action |
| :--- | :--- |
| `/dj` (`/dj toggle`, `/dj show`, `/dj hide`) | Toggle, show, or hide the main window |
| `/dj wishlist` (`/dj wish`) | Open the Wishlist tab |
| `/dj filter` (`/dj loot`) | Toggle the Loot Filter window |
| `/dj options` (`/dj settings`) | Open the settings panel |
| `/dj minimap` | Show or hide the minimap button |
| `/dj lang [auto \| enUS \| ruRU]` | Show or switch interface language |
| `/dj position` | Reset position and scale of all windows |
| `/dj legacy [copy]` | Print or copy clear status for all 81 instances |
| `/dj legacy set <key> cleared\|open\|auto` | Override clear status for an instance |
| `/dj status <questID>` | Show quest status breakdown |
| `/dj compat` / `/dj debug` | Client and database diagnostics |

---

## Acknowledgments & License

Thanks to the original addon authors and the 3.3.5a community for the ideas, code, and data this port builds upon:

- **[DungeonJourney](https://www.curseforge.com/wow/addons/dungeonjourney)** *(Classic / WoW Forever)* — Raemas ([CurseForge](https://www.curseforge.com/members/raemas/projects), [theraemasway.eu](https://theraemasway.eu/)).
- **[ForeverDungeonJournal](https://www.curseforge.com/wow/addons/dungeonjournal)** *(WoW Forever)* — Exehn / ExehnTV ([CurseForge](https://www.curseforge.com/wow/addons/dungeonjournal)).
- **[AtlasLoot Enhanced](https://www.curseforge.com/wow/addons/atlasloot-enhanced)** — Hegarol, Daviesh, Lag, Cellelach, Asurn, Pernicus & AtlasLoot contributors.
- **[Atlas](https://www.curseforge.com/wow/addons/atlas)** — Dan Gilbert, Lothaer & Atlas contributors.
- **[Questie](https://www.curseforge.com/wow/addons/questie)** & **[Questie-335](https://github.com/Aldori15/Questie)** — Questie Team (Aero, Logon, Muehe, BreakBB, Drejjmit, Dyaxler, Schaka, Zoey & 3.3.5a port contributors).
- **ClassLoot** & [Warmane Lordaeron BiS spreadsheet](https://docs.google.com/spreadsheets/d/1HZK0H8YdVcQEXj8Lbne3n6nGqKMvmcb4_3ogM4erQrI/edit?gid=1718093767#gid=1718093767) — WotLK 3.3.5a / Warmane community.

Released under the [MIT License](LICENSE) with attribution to the original authors.
