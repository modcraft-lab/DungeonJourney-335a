# DungeonJourney (3.3.5a) — Architecture, Engineering Rules & Handoff Guide

This document is the technical reference and maintenance contract for **DungeonJourney (3.3.5a)**. Every rule here reflects real World of Warcraft 3.3.5a (`Interface 30300`) engine constraints, Warmane server behavior, or bugs already encountered and fixed during development.

Read this before modifying Lua code, data tables, localization files, or release artifacts.

---

## 1. Core Principles

1. **Zero external dependencies**: `DungeonJourney.toc` must never add `Dependencies` or `OptionalDeps`. Everything (maps, icons, loot, quests, offline tooltips, BiS masks, locales) ships standalone or uses verified stock 3.3.5a MPQ assets.
2. **Stock 3.3.5a first, enhanced automatically**: Every feature must work cleanly on a stock vanilla 3.3.5a client (`Blizzard WorldMapFrame`, no `Mapster`, no `WDM`, no `Atlas`, no `AtlasLoot`, no `Questie-335`). Optional client patches like `WDM` (Classic/TBC world maps) are detected automatically at runtime, never assumed.
3. **Warmane anti-disconnect safety**: Never introduce automatic server item queries on uncached items.
4. **Dual-locale parity (`enUS`/`enGB` + `ruRU`)**: Every visible string, quest, tooltip, map legend, and setting must work in both languages and switch live without `/reload`.

---

## 2. WoW 3.3.5a (`Interface 30300`) & Lua 5.1 Constraints

### Strict Lua 5.1 Compatibility
- **No Lua 5.2+ syntax**: no `goto`, no bitwise operators (`&`, `|`, `~`, `<<`, `>>`), no `table.unpack` (use `unpack`), no `utf8` library.
- **No Retail / Classic Era APIs**: `C_Timer`, `C_Map`, `C_QuestLog`, `C_Item`, `frame:SetShown()`, and `button:SetEnabled()` do **not** exist in 3.3.5a.
  - Use `DJ.Timer.After` / `DJ.Timer.NewTicker` (`API/Compat335.lua`).
  - Use `DJ.Compat.SetShown(frame, bool)` / `DJ.Compat.SetEnabled(btn, bool)`.
- **Signed 32-bit `bit` overflow trap**: WoW 3.3.5a's `bit` library operates on signed 32-bit integers, so bit 31 (`2^31 = 2147483648`, used by `DRUID_RESTO`) overflows to negative. All 32-spec bitmasks (`specMask`, `flexMask`, `bisMask`) in `API/LootFilter.lua` **must** use IEEE-754 double math (`POW2[0..35]`, `math.floor(mask / bitVal) % 2 == 1`).
- **Lua 5.1 constant-pool limit (`2^18 = 262,144` constants per chunk)**: Large generated tables (`Data/ItemMeta335.lua`, `Data/ItemTooltips335.lua`, `Locales/ruRU_Items.lua`, `Locales/ruRU_Quests.lua`) must be chunked into separate IIFEs `;(function() ... end)()` so no single function body exceeds the constant limit.
- **UTF-8 Cyrillic case-folding**: Lua 5.1 `string.lower()` only converts ASCII `A-Z`. Always use `DJ:Lower(s)` (`Locales/Locale.lua`), which folds Cyrillic uppercase bytes via a zero-closure lookup table.

### 32-bit Client Memory Budget
- Target memory footprint: **~14.5 MB** on `enUS`/`enGB`, **~18.5 MB** on `ruRU`.
- **Locale load guards**: Every Russian file (`Locales/ruRU*.lua`) **must** begin with:
  ```lua
  if GetLocale and GetLocale() ~= "ruRU" then return end
  ```
  so English clients never allocate Cyrillic lookup tables.
- **Packed tooltips**: `Data/ItemTooltips335.lua` stores 16,719 tooltips as compact strings parsed lazily on hover rather than 16,719 nested Lua tables. Do not expand it into pre-parsed subtables.

### World Map & Dungeon Map Engine Quirks
- **`GetCurrentMapAreaID()` `+1` offset**: In WoW 3.3.5a, `GetCurrentMapAreaID()` returns `WorldMapArea.dbc ID + 1` (e.g. `681` for Ragefire Chasm `680`), whereas `SetMapByID(id)` expects the raw `WorldMapArea.dbc ID`.
  - `API/DungeonMapPins.lua` resolves the active map by checking `wmaMap[rawID - 1]` **cross-checked against `GetMapInfo()`** (`areaName`). Never match raw ID alone or you will collide with adjacent maps.
- **Stock vs WDM map detection**:
  - Stock 3.3.5a clients ship World Map textures only for WotLK instances (`wmaID <= 609`). Classic/TBC World Maps (`wmaID > 609`) exist only when `WDM` is installed.
  - `UI/Window.lua` probes `Interface\WorldMap\<areaName>\<areaName>1_1` with a hidden texture before showing the **Open Interactive Map (M)** button. Built-in Atlas `.blp` maps (`Media/Maps/`, 104 floors) plus the clickable Boss & Active Quest legend work on every client regardless of WDM.
- **Fullscreen Blizzard WorldMap strata**: Stock fullscreen `WorldMapFrame` renders at `FULLSCREEN` strata (while `Mapster` uses `HIGH`). Both `API/MapPins.lua` and `API/DungeonMapPins.lua` must inherit `WorldMapDetailFrame`'s frame strata and close a fullscreen `WorldMapFrame` when a pin is clicked so DungeonJourney opens in front.
- **`DungeonUsesTerrainMap` hybrid instances**: Ulduar, Black Temple, Culling of Stratholme, and Sunwell Plateau mix outdoor terrain maps with indoor dungeon floors (`usesTerrain = true` in `Data/DungeonMaps335.lua`). Keep floor projection logic aware of floor `0` vs `1+`.

### Quest & Font Engine Quirks
- **`QUEST_ACCEPTED` signature**: In 3.3.5a, `QUEST_ACCEPTED` passes only `(questLogIndex)`. Always read `questID` from return `#9` of `GetQuestLogTitle(questLogIndex)`.
- **Cyrillic font safety**: `Fonts\MORPHEUS.TTF` and `Fonts\SKURRI.TTF` do not include Cyrillic glyphs on some clients. Always pass custom font paths through `DJ:Font(path)` (`Locales/Locale.lua`), which returns `STANDARD_TEXT_FONT` (`Fonts\FRIZQT__.TTF`) for non-latin locales.
- **No 3D `PlayerModel` boss previews**: WoW 3.3.5a lacks `SetDisplayInfo()` (4.0.1+). `SetCreature()` fails silently for uncached creatures and renders `Character\*.m2` humanoid bosses (e.g., Deathbringer Saurfang, Grand Magus Telestra) as untextured white silhouettes. Use MPQ-verified portraits/icons only — do not reintroduce 3D boss models.
- **Verified texture paths only**: Every `Interface\Icons\...`, `Interface\LFGFrame\...`, `Interface\Glues\LoadingScreens\...`, and `Media\...` path must be physically verified against 3.3.5a MPQ archives (`ItemDisplayInfo.dbc` / listfile) or `Media/`. Never guess icon names.

---

## 3. Warmane Anti-Disconnect Rules

Warmane kicks clients immediately if an addon floods uncached `GameTooltip:SetHyperlink("item:<id>")` requests.

1. **Zero automatic uncached item queries**: Never call `SetHyperlink("item:...")` unless `GetItemInfo(id)` already returned non-nil, OR the user explicitly triggered a query.
2. **Offline tooltips first**: When `GetItemInfo(id)` is `nil`, `API/Compat335.lua` renders the full offline tooltip from `Data/ItemTooltips335.lua` + `Locales/*_ItemTips.lua` (armor, damage/speed/DPS, primary stats, green ratings, sockets, gem stats/socket bonuses, `Spell.dbc` procs, BiS line, drop chance).
3. **Single global rate limiter**: Every manual query path (Right-click item, `Query Server` hover mode, Right-click dungeon warmer, Shift-click uncached item) **must** pass through `Compat`'s shared queue (`>= 0.35s` spacing, ~3 items/sec) and respect the session negative-cache (`failedQueries`) so IDs absent from the realm are never re-queried.
4. **Safe chat linking & dressing room**: `Shift+Click` must check `GetItemInfo(id)` first (queueing a query instead of inserting a broken link); `Ctrl+Click` Dressing Room only fires on cached items.
5. **Local spells**: Pure enchants/recipes (`spell:<id>`) resolve locally via client `Spell.dbc` and require no server query.

---

## 4. Performance & UI Invariants

1. **Zero idle `OnUpdate` frames**: `API/Compat335.lua`'s `timerFrame` hides itself whenever `#timers == 0`, and the bottom-right corner resizer in `UI/Window.lua` attaches `OnUpdate` ONLY while the mouse button is held down (`OnMouseDown`) and clears it (`SetScript("OnUpdate", nil)`) immediately on `OnMouseUp`, `OnHide`, or `not IsMouseButtonDown("LeftButton")`. Do not add always-on `OnUpdate` handlers.
2. **Proportional corner scaling (not freeform `SetSize` reflow)**: All standalone windows (`DungeonJourneyWindow` `1040×656`, `DungeonJourneyLootFilterWindow` `510×670`, `DungeonJourneyMapWindow` `828×578`) use the shared `UI:AttachCornerResizer()` helper (`Interface\ChatFrame\UI-ChatIM-SizeGrabber-Up`) that scales proportionally via `SetScale` (`0.65..1.25`, `0.65..1.35` on Map) while pinning `TOPLEFT` in UIParent coordinates and persisting independent per-character scale/position (`scale`/`position`, `lootFilterScale`/`lootFilterPos`, `mapScale`/`mapPos`, with companion windows inheriting main scale unless overridden). Do not replace this with freeform `StartSizing` width/height reflow unless all 7 views are redesigned for responsive breakpoints.
3. **Zero raid-combat stutter**:
   - `COMBAT_LOG_EVENT_UNFILTERED` in `Core.lua` must return immediately unless `subEvent == "UNIT_DIED"`.
   - Never register `CRITERIA_UPDATE` (fires constantly in raids).
   - `BAG_UPDATE`, `QUEST_LOG_UPDATE`, and `UNIT_QUEST_LOG_CHANGED` only set `DJ.Tracker.dirty = true` while the window is hidden and debounce redraws (`0.10–0.25s`) when shown.
4. **Flat 2-texture list rows**: Never use 9-slice `SetBackdrop` on repeated list items (`UI/Widgets.lua`, `UI/Views/LootSearch.lua`, `UI/Views/Catalog.lua`). Use two `WHITE8X8` textures (`edge` + `fill`).
5. **Virtualized pools with static scripts**: `LootSearch` and `Catalog` reuse fixed frame pools and bind `OnClick`/`OnEnter`/`OnLeave` once at frame creation (storing row payloads on fields like `row._djResult`). Never call `SetScript` inside scroll updates.
6. **Cache-signature discipline**: Any new Loot Filter field **must** be added to:
   - `LF:Settings()` (default initialization),
   - `LF:Reset()`,
   - `LF:FilterSignature()` (invalidates Loot Search cache), and
   - `LF:ItemCoreSignature()` (invalidates Dungeon Match Counts cache).
7. **Interface Options panel bounds**: Skinned 3.3.5a Interface Options panels (e.g. ElvUI) can be as narrow as ~`390×485 px`. Keep checkbox rows compact (`26px`), stack footer links on separate rows (`Lib/RaemasFooter.lua`, `VERSION = 3`, anchored `TOPLEFT`+`TOPRIGHT` inside the footer), and guard `InterfaceOptionsFrame_OpenToCategory` with `InCombatLockdown()`.

---

## 5. Module Map & `.toc` Load Order

`DungeonJourney.toc` loads **62 Lua files** in strict layer order:

| Layer | Files | Responsibility |
| :--- | :--- | :--- |
| **1. Localization Core & Tables** | `Locales\Locale.lua`, `ruRU.lua`, `ruRU_World.lua`, `ruRU_Quests.lua`, `ruRU_Items.lua`, `ruRU_Catalog.lua` | `DJ.L`, `DJ:F`, `DJ:Tr`, `DJ:Lower`, `DJ:QuestTitle`, `DJ:QuestObjective`, `DJ:ItemName`, `DJ:SpellName`, `DJ:CatalogText`, live language switching |
| **2. 3.3.5a Compat & Core** | `API\Compat335.lua`, `Core.lua`, `Features.lua`, `API\Client.lua`, `ClientDebug.lua`, `Player.lua`, `Quest.lua`, `Encounter.lua` | Timer scheduler, offline tooltips, Warmane query throttle, SavedVariables init, slash commands (`/dj`, `/dj toggle`, `/dj minimap`, `/dj filter`, `/dj options`, `/dj lang`), event dispatcher |
| **3. Static 3.3.5a Data** | `Data\DataCore335.lua`, `Instances335.lua`, `ArtOverrides335.lua`, `QuestsClassic/Tbc/Wotlk335.lua`, `LootClassic/Tbc/Wotlk335.lua`, `DungeonMaps335.lua`, `Locales\ruRU_Maps.lua`, `CatalogRepPvp/Sets/Craft335.lua`, `ItemMeta335.lua`, `ItemTooltips335.lua`, `Locales\ruRU/enUS_ItemTips.lua`, `Data\Finalize335.lua`, `Attunements335.lua` | 81 instances, 572 bosses, 9,282 drops, 1,240 quests, 74 WMA pin tables + 104 Atlas legends, 10,497 catalog items + 303 spells, 16,719 offline tooltips, 26 keys/attunements |
| **4. Map, Filter & Logic Engines** | `API\Legacy.lua`, `BossArt.lua`, `ZoneMap.lua`, `QuestLocationRecorder.lua`, `MapPins.lua`, `DungeonMapPins.lua`, `Lib\RaemasFooter.lua`, `API\LootFilter.lua`, `ClassFilter.lua`, `QuestTracker.lua`, `JourneyEngine.lua`, `Completion.lua`, `Attunement.lua`, `Demo.lua`, `Discovery.lua`, `MinimapButton.lua` | Outdoor & interior WorldMap pins, 32-spec LootFilter + Warmane BiS & Legendary variants, quest state machine, boss/instance completion tracking, minimap icon |
| **5. UI Shell & Views** | `UI\Widgets.lua`, `LootFilterWindow.lua`, `BossPortrait.lua`, `Settings.lua`, `Window.lua`, `UI\Views\Overview.lua`, `Preparation.lua`, `Dungeons.lua`, `Quests.lua`, `Attunements.lua`, `LootSearch.lua`, `Catalog.lua` | Main window, built-in 104-floor Atlas map viewer with legend, Loot Filter modal, Settings panel, and all 6 primary tabs |

> **Load-order invariants**:
> - `Locales\ruRU_Maps.lua` must load **after** `Data\DungeonMaps335.lua` (attaches `DJ.Data.atlasLegendsRu` and appends interior mob/object strings to `DJ.locales.ruRU.strings`).
> - `Data\Finalize335.lua` must load **after** all `Quests*`, `Loot*`, and `Item*` files.

---

## 6. SavedVariables Schema

Never mix account-wide preferences with per-character gameplay state:

- **`DungeonJourneyDB` (`DJ.global`, `schema = 3`, Account-wide)**:
  - `language`: `"auto" | "enUS" | "ruRU"`
  - `minimap`: `{ angle = 225, hide = false }`
  - `filters`: global display toggles (`showBossPortraits`, `showBossSlain`, `showQuestMarkers`, `showQuestMarkersUserSet`, `showDungeonMapBosses`, `showDungeonMapQuests`, `autoSelectInstance`, `autoQueryServer`)
  - `locationOverrides`: recorded NPC coordinates (`/dj setloc`)
  - `learnedStats`: cached live `GetItemStats` masks
  - `characters[characterKey][dataset]`: per-character completion ledger (`dungeonCompletion`, `observedTurnIns`, `legacyCleared`, `legacyOverride`)
- **`DungeonJourneyCharacterDB` (`DJ.db`, `schema = 4`, Per-character)**:
  - Window layout: `position`, `scale`, `lootFilterPos`, `lootFilterScale`, `mapPos`, `mapScale`
  - `filters`: per-alt Overview/Quest filters (`expansion`, `instanceKind`, `onlyFavourites`, `hideCompleted`, `hideOutOfLevelRange`, `classFilter`)
  - `lootFilter`: per-alt Loot Filter state (`enabled`, `mode`, `classKey`, `specKey`, `strictArmor`, `bisOnly`, `noLegendaries`, `hideRecipes`, `matchAllStats`, `minIlvl`, `minReqLevel`, `maxReqLevel`, `onlyMatchingDungeons`, `includeCatalog`, `armorTypes`, `slots`, `weaponTypes`, `stats`)
  - `favourites`: `{ [dungeonKey] = true }`, `catalogClass` (`"AUTO"` / class / `"ALL"`), `lootMode` (per-instance last selected difficulty), `observedTurnIns`, `demo`
- **`DungeonJourneyDiscoveryDB` (Per-character)**: diagnostic quest/event log.

Always default newly added fields safely in `Core.lua:Initialize()` or `LF:Settings()` so existing players upgrading from older versions never hit `nil` errors.

---

## 7. Localization Contract (`enUS` + `ruRU`)

1. **Canonical English keys in code**: All `L["..."]`, `DJ:F("...", ...)`, and `DJ:Tr(...)` keys in source code are English.
2. **Never freeze translations at load time**: Fetch `DJ.L[...]` and `DJ:Tr(...)` inside `Refresh()` / `Render*()` so the header language dropdown switches live without `/reload`.
3. **Russian file ownership**:
   - `Locales/ruRU.lua`: all UI labels, tooltips, settings, filter names, slash messages.
   - `Locales/ruRU_World.lua`: zones, instances, bosses, quest NPCs, and all 50 quest-starting items (`Battered Hilt`, `Sealed Chest`, `Archivum Data Disc`, etc.).
   - `Locales/ruRU_Quests.lua`: `Q[questID] = {ruTitle, ruObjective}` for all 1,240 quests (official 3.3.5a Blizzard text). Must contain **0** raw WoW control tokens (`$B`, `$b`, `$N`, `$g`, `|3-`) and **0** non-breaking spaces (`U+00A0`).
   - `Locales/ruRU_Maps.lua`: writes interior mob/object strings into `DJ.locales.ruRU.strings` (NOT `DJ.locales.ruRU`) and populates `DJ.Data.atlasLegendsRu` for all 104 Atlas maps.
   - `Locales/ruRU_Items.lua`, `ruRU_Catalog.lua`, `ruRU_ItemTips.lua`, `enUS_ItemTips.lua`: item names, catalog headers/notes, and `Spell.dbc` / `SpellItemEnchantment.dbc` tooltip descriptions.
4. **Zero untranslated UI keys**: After any UI edit, verify all `L[...]`, `F(...)`, and `Tr(...)` literals exist in `Locales/ruRU.lua` (target: `0` missing keys).

---

## 8. Warmane BiS & Legendary Variants Model

- **Keep exactly 32 WoW specializations** (`LF.SPECS`, bit indices `0..31` encoded in `ItemMeta335.lua` tuple `[9]`). Never bloat the spec dropdown with pseudo-specs like *"Fury (No SM)"* or *"Arms (No SM)"*.
- **Legendary vs Non-Legendary splits** live in `LF.BIS_VARIANTS` (`API/LootFilter.lua`) keyed by `[itemID][specKey]` with values `"sm"`, `"no_sm"`, `"val"`, `"no_val"`:
  - **Shadowmourne (`49623`, icon `Interface\Icons\inv_axe_113`)**:
    - `WARRIOR_FURY`: `49623`, `54578` (*Apocalypse's Advance*), `54580` (*Umbrage Armbands*) = `"sm"`; `50603` (*Cryptmaker*), `54577` (*Returning Footfalls*) = `"no_sm"`; `50730` (*Glorenzelg*) is shared BiS in both builds.
    - `WARRIOR_ARMS`: `49623` = `"sm"`; `50730` (*Glorenzelg*) = `"no_sm"`.
    - `PALADIN_RET`: `49623` = `"sm"`; `50735` (*Oathbinder*) = `"no_sm"`.
    - `DK_UNHOLY`: `49623` = `"sm"`; `50730` (*Glorenzelg*) = `"no_sm"`.
    - `DK_BLOOD_DPS`: `49623` = `"sm"`; `50603` (*Cryptmaker*) = `"no_sm"` (per Warmane Lordaeron sheet: keeps *Coldwraith Links*).
  - **Val'anyr (`46017`, icon `Interface\Icons\INV_Mace_99`)**:
    - `PRIEST_HOLY`: `46017` = `"val"`; `50734` (*Royal Scepter of Terenas II*) = `"no_val"`.
    - `DRUID_RESTO`: `46017` = `"val"`; `50734` (*Royal Scepter*), `50685` (*Trauma*), `50699` (*Plague Scientist's Boots*) = `"no_val"`.
- All `[BiS]` badges across Boss cards (`UI/Widgets.lua`), Loot Search (`UI/Views/LootSearch.lua`), Catalog (`UI/Views/Catalog.lua`), and Dungeon Map tooltips (`API/DungeonMapPins.lua`) must go through `LF:BiSBadgeText(itemID, bracketed)` and `LF:TooltipExtras(itemID)` so the **BiS without Shadowmourne & Val'anyr** checkbox (`db.noLegendaries`) behaves identically everywhere.

---

## 9. Testing, Sync & Release Checklist

Before tagging any release:

1. **Version bump in both places**:
   - `DungeonJourney/DungeonJourney.toc` (`## Version: X.Y.Z`)
   - `DungeonJourney/Core.lua` (`DJ.version = "X.Y.Z"`)
   - Update version badge in `README.md` & `README.en.md`, and add an entry in `CHANGELOG.md` following [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and SemVer (`MAJOR.MINOR.PATCH`).
2. **Mandatory automated verification**:
   - Strict Lua 5.1 parse of all 62 `.toc` files.
   - `enUS`, `enGB`, `ruRU`, and live `ruRU -> enUS -> ruRU` switching with zero errors and all `ruRU*.lua` files skipped on `enUS`.
   - `0` missing `ruRU` UI keys, `100%` Cyrillic coverage on all 1,240 quests (titles, objectives, start/finish NPCs & items, zones), `0` raw `$B`/`$N` tokens, and `104/104` Atlas map legends.
   - Exhaustive 3.3.5a runtime simulation across all 81 dungeons/raids, 74 WMAs (`+1` offset), LootFilter + `noLegendaries` + BiS badge tests, and physical MPQ + `Media/` texture checks.
3. **Live-to-repo mirror & parity**:
   - Mirror the live WoW `Interface\AddOns\DungeonJourney` directory into `<repo>\DungeonJourney` (`robocopy /MIR`) and verify **0 MD5 mismatches** and identical file count.
4. **Release archive**:
   - Build `DungeonJourney-vX.Y.Z.zip` containing `DungeonJourney/` as the single top-level folder so users extract directly into `Interface\AddOns\`.
5. **Git hygiene**:
   - Never rewrite or force-push commits/tags that already exist on `origin/main`.
   - Create an annotated tag (`git tag -a vX.Y.Z -m "Release vX.Y.Z"`) and push with `git push --follow-tags`.
