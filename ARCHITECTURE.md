# Architecture & Maintenance Notes

Technical reference for **DungeonJourney (3.3.5a)** (`Interface 30300`, build `12340`).

---

## 1. Constraints of WoW 3.3.5a & Lua 5.1

### Lua 5.1 & Frame API
- **Lua 5.1 only**: no `goto`, bitwise operators (`&`, `|`, `~`, `<<`, `>>`), `table.unpack` (use `unpack`), or `utf8` library.
- **Missing modern WoW APIs**: `C_Timer`, `C_Map`, `C_QuestLog`, `C_Item`, `frame:SetShown()`, and `button:SetEnabled()` do not exist in 3.3.5a.
  - Timers: `DJ.Timer.After` / `DJ.Timer.NewTicker` (`API/Compat335.lua`).
  - Visibility / state: `DJ.Compat.SetShown(frame, bool)` / `DJ.Compat.SetEnabled(btn, bool)`.
- **32-bit signed `bit` library**: `bit.band` / `bit.lshift` operate on signed 32-bit integers, so bit 31 (`2^31`, used by `DRUID_RESTO`) turns negative. Spec bitmasks (`specMask`, `flexMask`, `bisMask`) in `API/LootFilter.lua` use IEEE-754 doubles (`POW2[0..35]`, `math.floor(mask / bitVal) % 2 == 1`).
- **Constant-pool limit (`2^18 = 262,144` per function)**: large generated files (`Data/ItemMeta335.lua`, `Data/ItemTooltips335.lua`, `Locales/ruRU_Items.lua`, `Locales/ruRU_Quests.lua`) are split into `;(function() ... end)()` chunks.
- **Cyrillic case-folding**: Lua 5.1 `string.lower()` only lowers ASCII. Use `DJ:Lower(s)` (`Locales/Locale.lua`) for search and comparisons.

### Memory Footprint (32-bit Client)
- Typical usage: ~14.5 MB on `enUS`/`enGB`, ~18.5 MB on `ruRU`.
- Every `Locales/ruRU*.lua` file starts with:
  ```lua
  if GetLocale and GetLocale() ~= "ruRU" then return end
  ```
  so English clients skip Cyrillic tables at load time.
- `Data/ItemTooltips335.lua` keeps 16,719 tooltips as packed strings parsed on hover. Do not unpack them into per-item Lua tables at startup.
- `API/Wishlist.lua` resolves sources only for item IDs present in `DungeonJourneyCharacterDB.wishlist` rather than indexing all 19k items in memory.

### Maps, Quests & Assets
- **`GetCurrentMapAreaID()` offset**: 3.3.5a returns `WorldMapArea.dbc ID + 1` (e.g. `681` for Ragefire Chasm `680`), while `SetMapByID(id)` takes the raw ID. `API/DungeonMapPins.lua` checks `wmaMap[rawID - 1]` and verifies `GetMapInfo()` (`areaName`) to avoid adjacent ID collisions.
- **Stock vs WDM instance maps**: stock 3.3.5a includes World Map files only for WotLK instances (`wmaID <= 609`). Classic/TBC World Maps (`wmaID > 609`) require `WDM`. `UI/Window.lua` probes `Interface\WorldMap\<areaName>\<areaName>1_1` before showing the **Open Interactive Map (M)** button. Built-in `.blp` floor maps (`Media/Maps/`, 104 files) and their legend work without WDM.
- **Fullscreen WorldMap strata**: stock fullscreen `WorldMapFrame` uses `FULLSCREEN` strata (`Mapster` uses `HIGH`). `API/MapPins.lua` and `API/DungeonMapPins.lua` match `WorldMapDetailFrame` strata and close a fullscreen `WorldMapFrame` on pin click so the journal window is not hidden behind it.
- **Hybrid terrain maps**: Ulduar, Black Temple, Culling of Stratholme, and Sunwell Plateau have `usesTerrain = true` in `Data/DungeonMaps335.lua` (`DungeonUsesTerrainMap()` shifts floor indices by 1).
- **Quest sub-objectives (leaderboards)**: `API/Quest.lua:ScanLog()` stores `objectives[i] = {text, type, done, progress}` from `GetNumQuestLeaderBoards(index)` / `GetQuestLogLeaderBoard(i, index)` (`finished` is `1` or `nil`; `progress` is the `"3/4"` part of the text). Leaderboard order on 3.3.5a is `RequiredNpcOrGo1..4` (count > 0), then `RequiredItemId1..6` (count > 0). `Data/DungeonMaps335.lua` stores that 1-based slot as `oi` on interior objective pins (`oi`, `ok` = `"o"`/`"i"`, `on` = objective name when it differs from the pin target, `oid` = item ID) and as `qo[questID] = {oi, kind, nameEn[, itemID]}` on boss pins. `Q:FindObjective()` matches a slot by `oi` plus the localized target/item name (falls back to any leaderboard line containing the name, then to the slot type), so a custom `ObjectiveText` never hides the wrong pin. Pins, boss quest badges and `DungeonQuestIndex` hide a slot once `done`, and show `"Target (x/y)"` while it is open. `QUEST_LOG_UPDATE` marks the tracker dirty and refreshes the World Map pins and an open Map Viewer (debounced `DJ:ScheduleMapRefresh`, no `OnUpdate`).
- **Final boss on every difficulty**: Heroic, 10H, 25N and 25H spawns report their own `creature_template.difficulty_entry_1..3` entry in `UNIT_DIED`. `Data/Instances335.lua` keeps `finalBossNpc` (normal entry, used for art) plus `finalBossNpcs = {normal, heroic/raid entries...}` on 40 TBC/WotLK instances (Utgarde Keep also lists Ingvar's undead phase `23980`/`31674`). `DataCore335.lua` registers all of them in `bossToDungeon`; `Completion:IsFinalBoss()` and `Legacy:IsCleared()` (statistics / achievement criteria) check the whole list.
- **Quest endpoints**: a quest giver or turn-in that spawns only inside an instance has no `startCoords` / `finishCoords`; an indoor starter sets `pickedUpInDungeon = true` and the quest belongs in `during`, not `targets`. Blackrock Mountain hub NPCs (Lothos Riftwaker, Bodley, Franclorn Forgewright) are projected onto Searing Gorge / Burning Steppes because 3.3.5a has no Blackrock Mountain world map. Dalaran NPCs keep Dalaran city coordinates.
- **`QUEST_ACCEPTED` args**: in 3.3.5a, `QUEST_ACCEPTED` passes `(questLogIndex)` only. Read `questID` from return `#9` of `GetQuestLogTitle(questLogIndex)`.
- **Boss loot per difficulty**: `Data/Loot*335.lua` stores `lootByMode[mode]` (`normal`, `heroic`, `10N`, `25N`, `10H`, `25H`); a mode without its own list falls back to `normal`. TBC level-70 heroics share the blue drops with Normal, while Badge of Justice, the heroic gems and final-boss epics drop only on Heroic, so both lists must exist. AtlasLoot marks those items with an `Additional Heroic Loot` (`#j27#`) header; `audit_heroic_loot_343.mjs` must report `0` bosses whose normal list contains them.
- **Quest gates**: `requirements` come from AzerothCore and Questie. In `quest_template_addon`, a quest's own PrevQuestID and every quest whose NextQuestID points to it are alternatives: any one of them opens the quest. In `conditions` (source 19), rows in one ElseGroup must all hold, and separate ElseGroups are alternatives. Questie adds `preQuestSingle` (any) and `preQuestGroup` (all). The lead `id` of every requirement is a quest the addon lists; missing earlier steps are added as `chainStep` quests. An `anyOf` may also name variants the addon does not list, and those are checked against the server's completed-quest history. `minReputation` is in raw points (3000 Friendly, 9000 Honored). `optionalFor` marks a breadcrumb, which is skipped once its target quest is taken. `audit_quest_prereqs_344.mjs` must report 0 missing gates before a release. Warmane can be stricter than both sources (*The Codex of Blood* needs *Trouble at Auchindoun* there); such gates come from in-game reports.
- **Quest availability (mandatory)**: a quest gets a normal `!` only when every condition below holds. Each one is a field on the quest line, generated from AzerothCore and checked by `audit_quest_availability_345.mjs`; a new condition from AzerothCore or from an in-game report goes into this list, the audit and `JourneyEngine:Status` together. Do not fix one quest by hand without checking the same condition for all quests.

  | # | Condition | AzerothCore source | DungeonJourney field | Status when unmet |
  | :--- | :--- | :--- | :--- | :--- |
  | 1 | Side | `AllowableRaces` (Alliance/Horde mask) | `faction` | `faction` (hidden) |
  | 2 | Race | `AllowableRaces` (other masks) | `races` | `faction` (hidden) |
  | 3 | Class | `AllowableClasses` | `class` / `classes` | `faction` (hidden) |
  | 4 | Minimum level | `MinLevel` | `minLevel` | `level` |
  | 5 | Maximum level | `MaxLevel` | `maxLevel` | `skipped` |
  | 6 | Earlier quests | `PrevQuestID`, `NextQuestID`, conditions type 8/9/14/28/47 | `requirements` | `locked`, kind `chain` |
  | 7 | Alternative quest or breadcrumb taken | `ExclusiveGroup`, `BreadcrumbForQuestId` | `exclusiveTo`, `optionalFor` | `skipped` |
  | 8 | Minimum / maximum reputation | `RequiredMinRep*`, `RequiredMaxRep*` | `minReputation`, `maxReputation` | `locked`, kind `condition` |
  | 9 | Quest giver talks to you | giver's `creature_template.faction` → `FactionTemplate.dbc` → `Faction.dbc` with a reputation index; NPCs at Unfriendly or worse refuse to talk | `giverFactions` (any one at Neutral or better is enough) | `locked`, kind `condition` |
  | 10 | Profession | `RequiredSkillID`, `RequiredSkillPoints` | `profession` | `locked`, kind `condition` |
  | 11 | Item owned / not owned | conditions type 2 | `requiresItem`, `forbidsItem` | `locked` / `skipped` |
  | 12 | Holiday | `QuestSortID` of a seasonal event | `holiday` | not in the data |
  | 13 | Raid size / difficulty | conditions type 19 | none: these weeklies are taken outside the raid | always shown |

  The audit fails on any difference in rows 1–12 and lists conditions it cannot map. World Map pins (`API/MapPins.lua`): a normal `!` for `available`; a red `!` with *Not available yet: reason* in the tooltip when all earlier quests are done but row 8–11 blocks the quest, or row 4 with the level at most 3 above the player's (setting *Show quests you can't take yet*, on by default); nothing for `chain` locks, hidden quests or `skipped`. Unknown reputation (`GetFactionInfoByID` returns nothing) never blocks.
- **Client-language strings**: the addon language can differ from the game client (`ruRU` client with DungeonJourney set to English). Quest log titles, leaderboard text, `GetItemInfo` / `GetSpellInfo` names and the client's own item tooltip are always in the client's language. Show them only when `DJ:ClientMatchesLanguage()` is true, otherwise use the bundled data for the active language (`DJ.Tracker:Title`, `DJ:ItemName`, `DJ:SpellName`, offline item tooltips). To match live client text (leaderboards), translate with `DJ:ClientTr(text)`, not `DJ:Tr(text)`.
- **Cyrillic fonts**: `MORPHEUS.TTF` and `SKURRI.TTF` lack Cyrillic glyphs on some clients. Wrap custom fonts with `DJ:Font(path)`, which falls back to `STANDARD_TEXT_FONT` (`FRIZQT__.TTF`) on non-Latin locales.
- **No `PlayerModel` boss previews**: 3.3.5a has no `SetDisplayInfo()`, and `SetCreature()` renders uncached NPCs blank and `Character\*.m2` bosses untextured white. Use portraits/icons only.
- **Textures**: verify all texture paths against stock 3.3.5a MPQs or `DungeonJourney/Media/`. Note that WoW 3.3.5a indexes newly added `.tga`/`.blp` files only on client startup, not on `/reload`.

---

## 2. Warmane Server Query Rules

Warmane disconnects clients that send rapid uncached `GameTooltip:SetHyperlink("item:<id>")` queries.

1. Do not call `SetHyperlink("item:...")` automatically when `GetItemInfo(id)` returns `nil`.
2. For uncached items, `API/Compat335.lua` renders offline tooltips from `Data/ItemTooltips335.lua` and `Locales/*_ItemTips.lua`.
3. All user-initiated server queries (Right-click on an item, `Query Server` hover mode, Right-click dungeon cache warmer, Shift-click on an uncached item) go through `Compat`'s single queue (`>= 0.35s` interval) and session negative-cache (`failedQueries`).
4. `Shift+Click` links the item only if `GetItemInfo(id)` is cached (otherwise queues a query); `Ctrl+Click` Dressing Room runs only on cached items.
5. Enchant/recipe spells (`spell:<id>`) read from local `Spell.dbc` and do not query the server.
6. Ownership checks in `API/Wishlist.lua` use local `IsEquippedItem` and `GetItemCount(id, true)`.

---

## 3. UI & Runtime Conventions

1. **No idle `OnUpdate`**: `API/Compat335.lua` hides `timerFrame` when `#timers == 0`. `UI:AttachCornerResizer` in `UI/Window.lua` attaches `OnUpdate` on `OnMouseDown` and clears it on `OnMouseUp` / `OnHide`.
2. **Window scaling**: standalone windows (`DungeonJourneyWindow` `1040×656`, `DungeonJourneyLootFilterWindow` `510×670`, `DungeonJourneyMapWindow` `828×578`) scale via `SetScale` (`0.65–1.25`, `0.65–1.35` for Map) with `TOPLEFT` pinned during drag. Do not switch to `StartSizing` width/height reflow without reworking fixed coordinates across views.
3. **Combat & event overhead**:
   - `COMBAT_LOG_EVENT_UNFILTERED` exits immediately unless `subEvent == "UNIT_DIED"`.
   - Do not register `CRITERIA_UPDATE`.
   - `BAG_UPDATE`, `QUEST_LOG_UPDATE`, and `UNIT_QUEST_LOG_CHANGED` mark `DJ.Tracker.dirty = true` when hidden and debounce redraws (`0.10–0.25s`) when shown.
4. **List rows & scroll pools**:
   - Repeated rows in `Widgets.lua`, `LootSearch.lua`, `Catalog.lua`, and `Wishlist.lua` use two flat `WHITE8X8` textures (`edge` + `fill`) instead of `SetBackdrop`.
   - Virtualized lists (`LootSearch`, `Catalog`, `Wishlist`) bind scripts once at row creation and swap data fields (`row._djResult`, etc.) on scroll.
   - `UI:LootIcons` supports 1-column (split `detailPane`, with `bossRail` on the left edge for instances with 2+ bosses and `bossHeaderFrame` pinned above `detailPane.scroll` for title, difficulty tabs, filters and status) and 2-column (`DungeonJourneyWideLootFrame` via `lootCtx.columns = 2`, inline BiS tag in `subText`) layouts using the same pooled flat-texture cards and viewport culling (`UI:CullArea`).
5. **Loot per difficulty, one rule**: `LF.ResolveBossLoot(boss, mode)` decides which list a boss shows on a difficulty tab (own list, fallback to Normal, nothing for heroic-only bosses on Normal). `UI:BossEntry` and `LF:DungeonMatchCounts()` (card badges, tab counts) both use it, so a badge always equals what the tab shows.
6. **Loot Filter cache keys**: any new filter field must be added to `LF:Settings()`, `LF:Reset()`, `LF:FilterSignature()`, and `LF:ItemCoreSignature()`.
7. **Interface Options panel (`UI/Settings.lua`)**:
   - Container size can be as small as ~`390×422 px` under ElvUI skins.
   - Layout uses a fixed header, a `UIPanelScrollFrameTemplate` body (`top -52`, `bottom +64`), and the 3-line stacked `Lib/RaemasFooter.lua` (`VERSION = 3`) at the bottom.
   - Dropdown popups are parented to `UIParent` at `TOOLTIP` strata with opaque backgrounds so lower controls and footer links do not draw over them.
   - Guard `InterfaceOptionsFrame_OpenToCategory` with `InCombatLockdown()`.

---

## 4. Load Order (`DungeonJourney.toc`, 65 files)

| Layer | Files | Purpose |
| :--- | :--- | :--- |
| 1. Localization | `Locales\Locale.lua`, `ruRU.lua`, `ruRU_World.lua`, `ruRU_Quests.lua`, `ruRU_Items.lua`, `ruRU_Catalog.lua` | String tables, `DJ.L`, `DJ:F`, `DJ:Tr`, `DJ:Lower`, quest/item/spell/catalog lookups, live language switch |
| 2. Core & Compat | `API\Compat335.lua`, `Core.lua`, `Features.lua`, `API\Client.lua`, `ClientDebug.lua`, `Player.lua`, `Quest.lua`, `Encounter.lua` | Timers, offline tooltips, query throttle, SavedVariables init, slash commands, events |
| 3. Data | `Data\DataCore335.lua`, `Instances335.lua`, `ArtOverrides335.lua`, `Quests*335.lua`, `Factions335.lua`, `Loot*335.lua`, `DungeonMaps335.lua`, `Locales\ruRU_Maps.lua`, `Catalog*335.lua`, `ItemMeta335.lua`, `ItemTooltips335.lua`, `Locales\*_ItemTips.lua`, `Data\Finalize335.lua`, `Attunements335.lua` | 81 instances, 572 bosses, 9,282 drops, 1,315 quests, 74 WMA tables + 104 map legends, catalog items/spells, item metadata & tooltips, 26 keys/attunements |
| 4. Logic & Map Pins | `API\Legacy.lua`, `BossArt.lua`, `ZoneMap.lua`, `QuestLocationRecorder.lua`, `MapPins.lua`, `DungeonMapPins.lua`, `Lib\RaemasFooter.lua`, `API\LootFilter.lua`, `API\Wishlist.lua`, `ClassFilter.lua`, `QuestTracker.lua`, `JourneyEngine.lua`, `Completion.lua`, `Attunement.lua`, `Demo.lua`, `Discovery.lua`, `MinimapButton.lua` | World & dungeon map pins, 32-spec filter & BiS variants, character wishlist & auto-favourites, quest chain evaluation, clear tracking, minimap button |
| 5. UI | `UI\Widgets.lua`, `LootFilterWindow.lua`, `BossPortrait.lua`, `Settings.lua`, `Window.lua`, `UI\Views\Overview.lua`, `Preparation.lua`, `Dungeons.lua`, `Quests.lua`, `Attunements.lua`, `LootSearch.lua`, `Catalog.lua`, `Wishlist.lua` | Main window, map viewer, filter window, settings panel, and 7 views |

Order dependencies:
- `Locales\ruRU_Maps.lua` loads after `Data\DungeonMaps335.lua` (attaches `DJ.Data.atlasLegendsRu` and adds mob/object names to `DJ.locales.ruRU.strings`).
- `Data\Finalize335.lua` loads after all `Quests*`, `Loot*`, and `Item*` files.

---

## 5. SavedVariables

- **`DungeonJourneyDB` (`DJ.global`, `schema = 3`, account-wide)**:
  - `language`: `"auto" | "enUS" | "ruRU"`
  - `minimap`: `{ angle = 225, hide = false }`
  - `filters`: `showBossPortraits`, `showBossSlain`, `showQuestMarkers`, `showQuestMarkersUserSet`, `showLockedQuestMarkers`, `questMarkerStyle`, `showDungeonMapBosses`, `showDungeonMapQuests`, `autoSelectInstance`, `autoQueryServer`
  - `locationOverrides`, `learnedStats`
  - `characters[characterKey][dataset]`: `dungeonCompletion`, `observedTurnIns`, `legacyCleared`, `legacyOverride`
- **`DungeonJourneyCharacterDB` (`DJ.db`, `schema = 4`, per-character)**:
  - Window state: `position`, `scale`, `lootFilterPos`, `lootFilterScale`, `mapPos`, `mapScale`
  - `filters`: `expansion`, `instanceKind`, `sortOrder`, `wideLoot`, `onlyFavourites`, `hideCompleted`, `hideOutOfLevelRange`, `classFilter`
  - `lootFilter`: `enabled`, `mode`, `classKey`, `specKey`, `strictArmor`, `bisOnly`, `noLegendaries`, `hideRecipes`, `matchAllStats`, `minIlvl`, `minReqLevel`, `maxReqLevel`, `onlyMatchingDungeons`, `includeCatalog`, `armorTypes`, `slots`, `weaponTypes`, `stats`
  - `favourites`: `{ [dungeonKey] = true }`
  - `autoFavourites`: `{ [dungeonKey] = true }` (dungeons starred automatically via Wishlist; cleared when the last wishlisted item for that dungeon is removed)
  - `wishlist`: `{ [itemID] = { addedAt, dungeonKey, mode, bossName, isCatalog, catKey, entryId, pageIdx } }`
  - `catalogClass` (`"AUTO"` / class / `"ALL"`), `lootMode`, `observedTurnIns`, `demo`
- **`DungeonJourneyDiscoveryDB` (per-character)**: event debug log.

Initialize any new field with a fallback in `Core.lua:Initialize()` or `LF:Settings()`.

---

## 6. Localization (`enUS` + `ruRU`)

- Source keys in `L["..."]`, `DJ:F("...", ...)`, and `DJ:Tr(...)` are English.
- Resolve localized strings at render/refresh time rather than caching them at file load, so language switching works without `/reload`.
- File split:
  - `Locales/ruRU.lua` — UI strings, tooltips, settings, slash output.
  - `Locales/ruRU_World.lua` — zones, instances, bosses, NPCs, quest-starting items.
  - `Locales/ruRU_Quests.lua` — `Q[questID] = {title, objective}` for all 1,315 quests (no raw `$B`/`$N`/`$g`/`|3-` tokens or `U+00A0`).
  - `Locales/ruRU_Maps.lua` — interior mob/object strings (`DJ.locales.ruRU.strings`) and `DJ.Data.atlasLegendsRu`.
  - `Locales/ruRU_Items.lua`, `ruRU_Catalog.lua`, `ruRU_ItemTips.lua`, `enUS_ItemTips.lua` — item names (use `DJ:ItemName(id, fallback)`, not `DJ:Tr(item.name)`), catalog labels, and `Spell.dbc` / enchant lines.

---

## 7. BiS & Legendary Variants

- `LF.SPECS` keeps the 32 standard WoW specs (bit indices `0..31` in `ItemMeta335.lua` field `[9]`). Do not add duplicate pseudo-specs for non-legendary builds.
- `LF.BIS_VARIANTS` (`API/LootFilter.lua`) tags `[itemID][specKey]` as `"sm"`, `"no_sm"`, `"val"`, or `"no_val"`:
  - **Shadowmourne (`49623`, `Interface\Icons\inv_axe_113`)**:
    - `WARRIOR_FURY`: `49623`, `54578`, `54580` = `"sm"`; `50603`, `54577` = `"no_sm"`; `50730` is shared.
    - `WARRIOR_ARMS`: `49623` = `"sm"`; `50730` = `"no_sm"`.
    - `PALADIN_RET`: `49623` = `"sm"`; `50735` = `"no_sm"`.
    - `DK_UNHOLY`: `49623` = `"sm"`; `50730` = `"no_sm"`.
    - `DK_BLOOD_DPS`: `49623` = `"sm"`; `50603` = `"no_sm"`.
  - **Val'anyr (`46017`, `Interface\Icons\INV_Mace_99`)**:
    - `PRIEST_HOLY`: `46017` = `"val"`; `50734` = `"no_val"`.
    - `DRUID_RESTO`: `46017` = `"val"`; `50734`, `50685`, `50699` = `"no_val"`.
- Render `[BiS]` tags through `LF:BiSBadgeText(itemID, bracketed)` and `LF:TooltipExtras(itemID)` so `db.noLegendaries` applies consistently across boss rows, Loot Search, Catalog, Wishlist, and map tooltips.

---

## 8. Release Checklist

1. Bump version in `DungeonJourney/DungeonJourney.toc`, `DungeonJourney/Core.lua`, `README.md`, `README.en.md`, and `CHANGELOG.md`.
2. Run the quest audits (`audit_quest_prereqs_344.mjs`, `audit_quest_availability_345.mjs`; both must pass) and the verification scripts: Lua 5.1 parse of all `.toc` files, `enUS`/`enGB`/`ruRU` + live language switch, a `ruRU` client with the addon in English drawing `0` Cyrillic strings (`verify_locale_leaks_342.mjs`), `0` missing `ruRU` keys, quest/map/BiS assertions, and MPQ/`Media/` texture existence checks.
3. Mirror `Interface\AddOns\DungeonJourney` to `<repo>\DungeonJourney` (`robocopy /MIR`) and verify matching file count and MD5 hashes.
4. Package `DungeonJourney-vX.Y.Z.zip` with `DungeonJourney/` at the archive root.
5. Data regeneration order after changing quest data: `patch_v342_data.mjs` (endpoints, removed quests, `finalBossNpcs`) -> `build_dungeon_map_data.mjs` (`DungeonMaps335.lua` + `ruRU_Maps.lua`) -> `deep_audit_342.mjs` (writes `deep_audit_342_lua.json`) -> `patch_v342_locale.mjs` (ruRU items, `ItemMeta335` quest items, turn-in objectives) -> `deep_audit_342.mjs` again (expect `0` in every section).
6. Do not rewrite commits or tags already pushed to `origin/main`. Tag releases with `git tag -a vX.Y.Z -m "Release vX.Y.Z"` and push via `git push --follow-tags`.
