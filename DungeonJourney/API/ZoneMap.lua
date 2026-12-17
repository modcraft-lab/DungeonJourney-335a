local _, DJ = ...
-- WotLK 3.3.5a World Map Zone Resolver:
-- GetMapInfo() in 3.3.5a returns the internal English map texture directory name
-- (e.g. "Westfall", "Stormwind", "Dragonblight", "IcecrownGlacier") regardless of
-- whether the client locale is enUS or ruRU.

DJ.ZoneMap = {}
local Z = DJ.ZoneMap

Z.zoneToMapFile = {
    -- Classic Eastern Kingdoms
    ["Elwynn Forest"] = "Elwynn",
    ["Westfall"] = "Westfall",
    ["Redridge Mountains"] = "Redridge",
    ["Duskwood"] = "Duskwood",
    ["Stranglethorn Vale"] = "Stranglethorn",
    ["Swamp of Sorrows"] = "SwampOfSorrows",
    ["Blasted Lands"] = "BlastedLands",
    ["Dun Morogh"] = "DunMorogh",
    ["Loch Modan"] = "LochModan",
    ["Wetlands"] = "Wetlands",
    ["Badlands"] = "Badlands",
    ["Searing Gorge"] = "SearingGorge",
    ["Burning Steppes"] = "BurningSteppes",
    ["Arathi Highlands"] = "Arathi",
    ["Hillsbrad Foothills"] = "Hilsbrad",
    ["Alterac Mountains"] = "Alterac",
    ["The Hinterlands"] = "Hinterlands",
    ["Tirisfal Glades"] = "Tirisfal",
    ["Silverpine Forest"] = "Silverpine",
    ["Western Plaguelands"] = "WesternPlaguelands",
    ["Eastern Plaguelands"] = "EasternPlaguelands",
    ["Deadwind Pass"] = "DeadwindPass",
    ["Stormwind"] = "Stormwind",
    ["Stormwind City"] = "Stormwind",
    ["Ironforge"] = "Ironforge",
    ["Undercity"] = "Undercity",
    ["Eversong Woods"] = "EversongWoods",
    ["Ghostlands"] = "Ghostlands",
    ["Silvermoon City"] = "SilvermoonCity",
    ["Isle of Quel'Danas"] = "Sunwell",
    -- Classic Kalimdor
    ["Durotar"] = "Durotar",
    ["Mulgore"] = "Mulgore",
    ["The Barrens"] = "Barrens",
    ["Stonetalon Mountains"] = "StonetalonMountains",
    ["Ashenvale"] = "Ashenvale",
    ["Thousand Needles"] = "ThousandNeedles",
    ["Desolace"] = "Desolace",
    ["Dustwallow Marsh"] = "Dustwallow",
    ["Feralas"] = "Feralas",
    ["Tanaris"] = "Tanaris",
    ["Un'Goro Crater"] = "UngoroCrater",
    ["Silithus"] = "Silithus",
    ["Azshara"] = "Aszhara",
    ["Felwood"] = "Felwood",
    ["Winterspring"] = "Winterspring",
    ["Moonglade"] = "Moonglade",
    ["Teldrassil"] = "Teldrassil",
    ["Darkshore"] = "Darkshore",
    ["Azuremyst Isle"] = "AzuremystIsle",
    ["Bloodmyst Isle"] = "BloodmystIsle",
    ["Orgrimmar"] = "Ogrimmar",
    ["Thunder Bluff"] = "ThunderBluff",
    ["Darnassus"] = "Darnassis",
    ["The Exodar"] = "TheExodar",
    -- Outland (TBC)
    ["Hellfire Peninsula"] = "Hellfire",
    ["Zangarmarsh"] = "Zangarmarsh",
    ["Terokkar Forest"] = "TerokkarForest",
    ["Nagrand"] = "Nagrand",
    ["Blade's Edge Mountains"] = "BladesEdgeMountains",
    ["Netherstorm"] = "Netherstorm",
    ["Shadowmoon Valley"] = "ShadowmoonValley",
    ["Shattrath City"] = "ShattrathCity",
    -- Northrend (WotLK)
    ["Borean Tundra"] = "BoreanTundra",
    ["Howling Fjord"] = "HowlingFjord",
    ["Dragonblight"] = "Dragonblight",
    ["Grizzly Hills"] = "GrizzlyHills",
    ["Zul'Drak"] = "ZulDrak",
    ["Sholazar Basin"] = "SholazarBasin",
    ["Crystalsong Forest"] = "CrystalsongForest",
    ["The Storm Peaks"] = "TheStormPeaks",
    ["Icecrown"] = "IcecrownGlacier",
    ["Wintergrasp"] = "LakeWintergrasp",
    ["Dalaran"] = "Dalaran",
}

function Z:CurrentMapFile()
    if type(GetMapInfo) ~= "function" then return nil end
    local mapFile = GetMapInfo()
    return (type(mapFile) == "string" and mapFile ~= "") and mapFile or nil
end

function Z:MapIDForZone(zoneString)
    if not zoneString or zoneString == "" then return nil end
    if self.zoneToMapFile[zoneString] then return self.zoneToMapFile[zoneString] end
    local head = zoneString:match("^(.-)%s*/%s*.+$")
    if head and self.zoneToMapFile[head] then return self.zoneToMapFile[head] end
    return nil
end

-- Official 3.3.5a Map.dbc instance names (enUS + ruRU) where GetInstanceInfo() differs from Instances335.lua
local INSTANCE_NAME_ALIASES = {
    -- English Map.dbc names
    ["stormwind stockade"] = "stockade",
    ["sunken temple"] = "sunken_temple",
    ["temple of atal'hakkar"] = "sunken_temple",
    ["ahn'qiraj"] = "temple_of_ahn_qiraj",
    ["ahn'qiraj temple"] = "temple_of_ahn_qiraj",
    ["hellfire citadel: ramparts"] = "hellfire_ramparts",
    ["hellfire citadel: the blood furnace"] = "blood_furnace",
    ["hellfire citadel: the shattered halls"] = "shattered_halls",
    ["coilfang: the slave pens"] = "slave_pens",
    ["coilfang: the underbog"] = "underbog",
    ["coilfang: the steamvault"] = "steamvault",
    ["coilfang: serpentshrine cavern"] = "serpentshrine_cavern",
    ["auchindoun: mana-tombs"] = "mana_tombs",
    ["auchindoun: auchenai crypts"] = "auchenai_crypts",
    ["auchindoun: sethekk halls"] = "sethekk_halls",
    ["auchindoun: shadow labyrinth"] = "shadow_labyrinth",
    ["the escape from durnholde"] = "old_hillsbrad",
    ["opening of the dark portal"] = "black_morass",
    ["tempest keep: the mechanar"] = "mechanar",
    ["tempest keep: the botanica"] = "botanica",
    ["tempest keep: the arcatraz"] = "arcatraz",
    ["tempest keep"] = "tempest_keep_eye",
    ["the battle for mount hyjal"] = "hyjal_summit",
    ["the sunwell"] = "sunwell_plateau",
    ["the culling of stratholme"] = "culling_of_stratholme",
    ["ahn'kahet: the old kingdom"] = "ahn_kahet",
    -- Russian Map.dbc names (verified from 3.3.5a patch-ruRU-3.MPQ)
    ["тюрьма штормграда"] = "stockade",
    ["затонувший храм"] = "sunken_temple",
    ["храм ан'киража"] = "temple_of_ahn_qiraj",
    ["цитадель адского пламени: бастионы"] = "hellfire_ramparts",
    ["цитадель адского пламени: кузня крови"] = "blood_furnace",
    ["цитадель адского пламени: разрушенные залы"] = "shattered_halls",
    ["кривой клык: узилище"] = "slave_pens",
    ["кривой клык: нижетопь"] = "underbog",
    ["кривой клык: паровое подземелье"] = "steamvault",
    ["кривой клык: змеиное святилище"] = "serpentshrine_cavern",
    ["аукиндон: гробницы маны"] = "mana_tombs",
    ["аукиндон: аукенайские гробницы"] = "auchenai_crypts",
    ["аукиндон: сетеккские залы"] = "sethekk_halls",
    ["аукиндон: темный лабиринт"] = "shadow_labyrinth",
    ["побег из дарнхольда"] = "old_hillsbrad",
    ["открытие темного портала"] = "black_morass",
    ["крепость бурь – механар"] = "mechanar",
    ["крепость бурь: механар"] = "mechanar",
    ["крепость бурь: ботаника"] = "botanica",
    ["крепость бурь: аркатрац"] = "arcatraz",
    ["крепость бурь"] = "tempest_keep_eye",
    ["битва за гору хиджал"] = "hyjal_summit",
    ["солнечный колодец"] = "sunwell_plateau",
}

-- Multi-wing Classic dungeons sharing a single Map.dbc entry, disambiguated by GetSubZoneText()
local MULTIWING_PARENTS = {
    ["scarlet monastery"] = "SM",
    ["монастырь алого ордена"] = "SM",
    ["dire maul"] = "DM",
    ["забытый город"] = "DM",
    ["blackrock spire"] = "BRS",
    ["пик черной горы"] = "BRS",
    ["stratholme"] = "STRAT",
    ["стратхольм"] = "STRAT",
}

local MULTIWING_DEFAULTS = {
    SM = "scarlet_graveyard",
    DM = "dire_maul_east",
    BRS = "lower_blackrock_spire",
    STRAT = "stratholme_live",
}

local MULTIWING_SUBZONES = {
    SM = {
        ["chamber of atonement"] = "scarlet_graveyard", ["чертог искупления"] = "scarlet_graveyard",
        ["forlorn cloister"] = "scarlet_graveyard",     ["покинутый скит"] = "scarlet_graveyard",
        ["honor's tomb"] = "scarlet_graveyard",         ["гробница доблести"] = "scarlet_graveyard",
        ["huntsman's cloister"] = "scarlet_library",    ["скит охотника"] = "scarlet_library",
        ["gallery of treasures"] = "scarlet_library",   ["сокровищница"] = "scarlet_library",
        ["athenaeum"] = "scarlet_library",              ["читальня"] = "scarlet_library",
        ["training grounds"] = "scarlet_armory",        ["тренировочные площадки"] = "scarlet_armory",
        ["footman's armory"] = "scarlet_armory",        ["оружейная пехоты"] = "scarlet_armory",
        ["crusader's armory"] = "scarlet_armory",       ["оружейная рыцарей"] = "scarlet_armory",
        ["hall of champions"] = "scarlet_armory",       ["чертог защитников"] = "scarlet_armory",
        ["chapel gardens"] = "scarlet_cathedral",       ["церковные сады"] = "scarlet_cathedral",
        ["crusader's chapel"] = "scarlet_cathedral",    ["часовня ордена"] = "scarlet_cathedral",
    },
    DM = {
        ["halls of destruction"] = "dire_maul_north",     ["гибельные залы"] = "dire_maul_north",
        ["gordok's seat"] = "dire_maul_north",            ["трон гордока"] = "dire_maul_north",
        ["warpwood quarter"] = "dire_maul_east",          ["квартал криводревов"] = "dire_maul_east",
        ["the hidden reach"] = "dire_maul_east",          ["потайной проход"] = "dire_maul_east",
        ["the conservatory"] = "dire_maul_east",          ["зимний сад"] = "dire_maul_east",
        ["the shrine of eldretharr"] = "dire_maul_east",  ["святилище элдретарра"] = "dire_maul_east",
        ["capital gardens"] = "dire_maul_west",           ["центральный сад"] = "dire_maul_west",
        ["court of the highborne"] = "dire_maul_west",    ["двор высокорожденных"] = "dire_maul_west",
        ["prison of immol'thar"] = "dire_maul_west",      ["тюрьма бессмер'тера"] = "dire_maul_west",
        ["the athenaeum"] = "dire_maul_west",             ["читальня"] = "dire_maul_west",
    },
    BRS = {
        ["hordemar city"] = "lower_blackrock_spire",      ["ордамар"] = "lower_blackrock_spire",
        ["mok'doom"] = "lower_blackrock_spire",           ["мок'дум"] = "lower_blackrock_spire",
        ["tazz'alaor"] = "lower_blackrock_spire",         ["тазз'алаор"] = "lower_blackrock_spire",
        ["skitterweb tunnels"] = "lower_blackrock_spire", ["паучий лабиринт"] = "lower_blackrock_spire",
        ["halycon's lair"] = "lower_blackrock_spire",     ["логово халикона"] = "lower_blackrock_spire",
        ["the storehouse"] = "lower_blackrock_spire",     ["кладовая"] = "lower_blackrock_spire",
        ["chamber of battle"] = "lower_blackrock_spire",  ["чертог битвы"] = "lower_blackrock_spire",
        ["dragonspire hall"] = "upper_blackrock_spire",   ["зал драконов"] = "upper_blackrock_spire",
        ["hall of binding"] = "upper_blackrock_spire",    ["зал оков"] = "upper_blackrock_spire",
        ["залы оков"] = "upper_blackrock_spire",
        ["the rookery"] = "upper_blackrock_spire",        ["гнездовье"] = "upper_blackrock_spire",
        ["hall of blackhand"] = "upper_blackrock_spire",  ["зал чернорука"] = "upper_blackrock_spire",
        ["blackrock stadium"] = "upper_blackrock_spire",  ["стадион черной горы"] = "upper_blackrock_spire",
        ["the furnace"] = "upper_blackrock_spire",        ["горн"] = "upper_blackrock_spire",
        ["spire throne"] = "upper_blackrock_spire",       ["верховный трон"] = "upper_blackrock_spire",
    },
    STRAT = {
        ["crusaders' square"] = "stratholme_live",        ["площадь рыцарей"] = "stratholme_live",
        ["festival lane"] = "stratholme_live",            ["праздничная улица"] = "stratholme_live",
        ["market row"] = "stratholme_live",               ["торговый ряд"] = "stratholme_live",
        ["king's square"] = "stratholme_live",            ["королевская площадь"] = "stratholme_live",
        ["elders' square"] = "stratholme_live",           ["площадь старейшин"] = "stratholme_live",
        ["the scarlet bastion"] = "stratholme_live",      ["бастион алого ордена"] = "stratholme_live",
        ["часовня алонсия"] = "stratholme_live",          ["зал света"] = "stratholme_live",
        ["арсенал"] = "stratholme_live",                  ["кровавый трон"] = "stratholme_live",
        ["the gauntlet"] = "stratholme_dead",             ["улица испытаний"] = "stratholme_dead",
        ["slaughter square"] = "stratholme_dead",         ["площадь живодерни"] = "stratholme_dead",
        ["the slaughter house"] = "stratholme_dead",      ["живодерня"] = "stratholme_dead",
    },
}

local function buildInstanceNameIndex()
    if Z._instNameIndex then return Z._instNameIndex end
    local idx = {}
    for k, v in pairs(INSTANCE_NAME_ALIASES) do idx[k] = v end
    local ruStrings = DJ.locales and DJ.locales.ruRU and DJ.locales.ruRU.strings
    for _, key in ipairs(DJ.Data and DJ.Data:GetDungeonOrder() or {}) do
        local d = DJ.Data:GetDungeon(key)
        if d and d.name then
            local lowEn = DJ:Lower(d.name)
            if not idx[lowEn] then idx[lowEn] = key end
            local ru = ruStrings and ruStrings[d.name]
            if ru and ru ~= "" then
                local lowRu = DJ:Lower(ru)
                if not idx[lowRu] then idx[lowRu] = key end
            end
        end
    end
    Z._instNameIndex = idx
    return idx
end

local function resolveMultiWing(parentCode)
    local sub = GetSubZoneText and GetSubZoneText()
    if type(sub) == "string" and sub ~= "" then
        local map = MULTIWING_SUBZONES[parentCode]
        local hit = map and map[DJ:Lower(sub)]
        if hit then return hit end
    end
    -- Keep the player's currently selected wing of the same multi-wing dungeon when in entrance hall
    local cur = DJ.UI and DJ.UI.selectedDungeon
    if cur and MULTIWING_SUBZONES[parentCode] then
        for _, v in pairs(MULTIWING_SUBZONES[parentCode]) do
            if v == cur then return cur end
        end
    end
    return MULTIWING_DEFAULTS[parentCode]
end

local function resolveInstanceMode(dungeonKey, instType, diffIdx)
    local d = DJ.Data and DJ.Data:GetDungeon(dungeonKey)
    local modes = d and d.modes
    if not modes or #modes == 0 then return nil end
    local has = {}
    for _, m in ipairs(modes) do has[m] = true end
    if instType == "party" then
        if diffIdx == 2 and has.heroic then return "heroic" end
        if has.normal then return "normal" end
    elseif instType == "raid" then
        -- WoW 3.3.5a GetInstanceInfo difficultyIndex: 1=10N, 2=25N, 3=10H, 4=25H
        local pref
        if diffIdx == 4 then pref = {"25H", "25N", "normal"}
        elseif diffIdx == 3 then pref = {"10H", "10N", "normal"}
        elseif diffIdx == 2 then pref = {"25N", "normal"}
        elseif diffIdx == 1 then pref = {"10N", "normal"}
        end
        if pref then
            for _, m in ipairs(pref) do
                if has[m] then return m end
            end
        end
    end
    return modes[1]
end

-- Detects the dungeon or raid the player is currently inside (returns dungeonKey, modeKey or nil).
-- Works on stock 3.3.5a (no WDM/Atlas required) in both enUS and ruRU, plus locale-independent GetMapInfo fallback.
function Z:DetectCurrentInstance()
    if type(GetInstanceInfo) ~= "function" then return nil, nil end
    local instName, instType, diffIdx = GetInstanceInfo()
    if instType ~= "party" and instType ~= "raid" then return nil, nil end

    local key = nil
    local candidates = {}
    if type(instName) == "string" and instName ~= "" then candidates[#candidates + 1] = instName end
    local rz = GetRealZoneText and GetRealZoneText()
    if type(rz) == "string" and rz ~= "" and rz ~= instName then candidates[#candidates + 1] = rz end

    local nameIndex = buildInstanceNameIndex()
    for _, raw in ipairs(candidates) do
        local low = DJ:Lower(raw)
        local parentCode = MULTIWING_PARENTS[low]
        if parentCode then
            key = resolveMultiWing(parentCode)
            break
        end
        if nameIndex[low] then
            key = nameIndex[low]
            break
        end
    end

    -- Fallback: locale-independent GetMapInfo() via Data/DungeonMaps335.lua (only when WorldMap is closed)
    if not key and DJ.Data and DJ.Data.dungeonWmaByName and not (WorldMapFrame and WorldMapFrame:IsShown()) then
        if SetMapToCurrentZone then pcall(SetMapToCurrentZone) end
        local area = self:CurrentMapFile()
        if area == "TheArgentColiseum" then
            key = (instType == "raid") and "trial_of_the_crusader" or "trial_of_the_champion"
        elseif area then
            -- D.dungeonWmaByName[areaName] stores the WMA entry table itself (not its numeric ID)
            local byName = DJ.Data.dungeonWmaByName[area]
            local info = (type(byName) == "table" and byName)
                or (byName and DJ.Data.dungeonWma and DJ.Data.dungeonWma[byName]) or nil
            if info and info.keys and info.keys[1] then
                if #info.keys > 1 then
                    local areaToParent = {ScarletMonastery = "SM", DireMaul = "DM", BlackrockSpire = "BRS", Stratholme = "STRAT"}
                    local pCode = areaToParent[area]
                    key = pCode and resolveMultiWing(pCode) or info.keys[1]
                else
                    key = info.keys[1]
                end
            end
        end
    end

    if not key or not (DJ.Data and DJ.Data:GetDungeon(key)) then return nil, nil end
    return key, resolveInstanceMode(key, instType, diffIdx)
end

function Z:ProbeLines()
    local lines = {"DungeonJourney 3.3.5a WorldMap Probe"}
    lines[#lines + 1] = "WorldMapFrame: " .. tostring(WorldMapFrame ~= nil)
    lines[#lines + 1] = "WorldMapDetailFrame: " .. tostring(WorldMapDetailFrame ~= nil)
    lines[#lines + 1] = "Current GetMapInfo(): " .. tostring(self:CurrentMapFile())
    if GetCurrentMapAreaID then
        lines[#lines + 1] = "GetCurrentMapAreaID(): " .. tostring(GetCurrentMapAreaID())
    end
    if GetCurrentMapDungeonLevel then
        lines[#lines + 1] = "GetCurrentMapDungeonLevel(): " .. tostring(GetCurrentMapDungeonLevel()) .. " | UsesTerrain: " .. tostring(DungeonUsesTerrainMap and DungeonUsesTerrainMap() or false)
    end
    if DJ.DungeonMapPins then
        local activeB, activeQ = 0, 0
        for _, p in ipairs(DJ.DungeonMapPins.bossPins or {}) do if p.inUse then activeB = activeB + 1 end end
        for _, p in ipairs(DJ.DungeonMapPins.questPins or {}) do if p.inUse then activeQ = activeQ + 1 end end
        lines[#lines + 1] = "DungeonMapPins active: bosses=" .. activeB .. ", quests=" .. activeQ
    end
    if GetPlayerMapPosition then
        local px, py = GetPlayerMapPosition("player")
        lines[#lines + 1] = string.format("Player map pos: %.1f, %.1f", (px or 0) * 100, (py or 0) * 100)
    end
    return lines
end
