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
