local _, DJ = ...
-- WotLK 3.3.5a World Map Dungeon Quest Pins (parented to WorldMapDetailFrame).
-- Enabled by default so dungeon quests & pre-quests stand out in vivid purple/gold on the World Map;
-- can be toggled off anytime in Settings. Groups stacked NPCs, shows dungeon names in tooltips,
-- and opens the dungeon directly in DungeonJourney on click.

DJ.MapPins = {pins = {}}
local M = DJ.MapPins

local PURPLE = {0.64, 0.21, 0.93}
local VIOLET = {0.58, 0.30, 0.80}
local GOLD   = {0.79, 0.64, 0.29}
local SIZE   = 24

local function onPinEnter(self)
    local group = self.group
    if not group or #group.items == 0 then return end
    local L = DJ.L
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    for idx, item in ipairs(group.items) do
        local prefix = item.finish and "|cff58f078?|r " or "|cffffd100!|r "
        if idx == 1 then
            GameTooltip:SetText(prefix .. item.questName, 1, 0.88, 0.42)
        else
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine(prefix .. item.questName, 1, 0.88, 0.42)
        end
        if item.dungeonName and item.dungeonName ~= "" then
            GameTooltip:AddLine(item.dungeonName, 0.68, 0.82, 1.0)
        end
        GameTooltip:AddLine(item.npcName, 0.94, 0.92, 0.86)
    end
    GameTooltip:AddLine(string.format("%.1f, %.1f", group.x, group.y), 0.65, 0.65, 0.65)
    if group.items[1] and group.items[1].dungeonKey then
        GameTooltip:AddLine(L["Click: Open dungeon in DungeonJourney"], 0.62, 0.92, 0.66)
    end
    GameTooltip:Show()
end

local function onPinLeave()
    GameTooltip:Hide()
end

local function closeFullscreenWorldMap()
    if WorldMapFrame and WorldMapFrame:IsShown() and WorldMapFrame.GetFrameStrata and WorldMapFrame:GetFrameStrata() == "FULLSCREEN" then
        if ToggleFrame then ToggleFrame(WorldMapFrame) else WorldMapFrame:Hide() end
    end
end

local function onPinClick(self)
    local group = self.group
    local first = group and group.items and group.items[1]
    if first and first.dungeonKey and DJ.UI and DJ.UI.Prepare then
        closeFullscreenWorldMap()
        DJ.UI:Prepare(first.dungeonKey)
    end
end

local function CreatePin(canvas)
    local f = CreateFrame("Button", nil, canvas)
    f:SetSize(SIZE, SIZE)
    f:SetFrameStrata("HIGH")
    f:SetFrameLevel((canvas:GetFrameLevel() or 0) + 20)

    f.border = f:CreateTexture(nil, "BACKGROUND")
    f.border:SetTexture("Interface\\Buttons\\WHITE8X8")
    f.border:SetVertexColor(GOLD[1], GOLD[2], GOLD[3], 1)
    f.border:SetSize(SIZE, SIZE)
    f.border:SetPoint("CENTER")

    f.fill = f:CreateTexture(nil, "ARTWORK")
    f.fill:SetTexture("Interface\\Buttons\\WHITE8X8")
    f.fill:SetSize(SIZE - 4, SIZE - 4)
    f.fill:SetPoint("CENTER")

    f.glyph = f:CreateFontString(nil, "OVERLAY")
    f.glyph:SetFont(DJ:Font("Fonts\\FRIZQT__.TTF"), math.floor(SIZE * 0.65), "OUTLINE")
    f.glyph:SetPoint("CENTER", 0, 0)
    f.glyph:SetTextColor(1, 0.82, 0)

    f:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    f:SetScript("OnEnter", onPinEnter)
    f:SetScript("OnLeave", onPinLeave)
    f:SetScript("OnClick", onPinClick)
    return f
end

function M:AcquirePin(canvas)
    for _, pin in ipairs(self.pins) do
        if not pin.inUse then
            pin.inUse = true
            pin:SetFrameLevel((canvas:GetFrameLevel() or 0) + 20)
            return pin
        end
    end
    local pin = CreatePin(canvas)
    pin.inUse = true
    self.pins[#self.pins + 1] = pin
    return pin
end

function M:ReleaseAll()
    for _, pin in ipairs(self.pins) do
        pin.inUse = false
        pin.group = nil
        pin:Hide()
        pin:ClearAllPoints()
    end
end

function M:Entries(mapFile)
    local out = {}
    if not mapFile then return out end
    if DJ.Tracker and DJ.Tracker.EnsureFresh then DJ.Tracker:EnsureFresh() end
    for _, id in ipairs(DJ.Data:GetQuestOrder()) do
        local q = DJ.Data:GetQuest(id)
        if q then
            -- Fast zone pre-filter BEFORE expensive Engine:Status() evaluation (~97% faster on WORLD_MAP_UPDATE!)
            local startMatch = q.startZone and DJ.ZoneMap:MapIDForZone(q.startZone) == mapFile
            local finishMatch = q.finishZone and DJ.ZoneMap:MapIDForZone(q.finishZone) == mapFile
            if (startMatch or finishMatch) and DJ.Client:IsQuestAvailable(id) then
                local status = DJ.Engine:Status(id)
                if status == "available" or status == "objective_complete" then
                    local isFinish = status == "objective_complete"
                    local name = isFinish and q.finish or q.start
                    local zone = isFinish and q.finishZone or q.startZone
                    local coords = isFinish and q.finishCoords or q.startCoords
                    local loc = coords or (DJ.QuestLocations and DJ.QuestLocations:Get(name, zone))
                    if loc and DJ.ZoneMap:MapIDForZone(zone) == mapFile then
                        local dObj = q.dungeon and DJ.Data:GetDungeon(q.dungeon) or nil
                        out[#out + 1] = {
                            questID = id,
                            questName = DJ.Tracker:Title(id),
                            npcName = DJ:Tr(name),
                            dungeonKey = q.dungeon,
                            dungeonName = dObj and DJ:Tr(dObj.name) or "",
                            x = loc.x,
                            y = loc.y,
                            finish = isFinish,
                        }
                    end
                end
            end
        end
    end
    table.sort(out, function(a, b) return a.questID < b.questID end)
    return out
end

-- Merge pins sitting on top of the same NPC/spot so icons never stack into a mess
local function groupEntries(entries)
    local groups = {}
    for _, e in ipairs(entries) do
        local target = nil
        for _, g in ipairs(groups) do
            if math.abs(g.x - e.x) <= 0.45 and math.abs(g.y - e.y) <= 0.45 then
                target = g
                break
            end
        end
        if not target then
            target = { x = e.x, y = e.y, anyFinish = e.finish, items = {e} }
            groups[#groups + 1] = target
        else
            if e.finish then target.anyFinish = true end
            target.items[#target.items + 1] = e
        end
    end
    return groups
end

function M:Refresh()
    if not (DJ.global and DJ.global.filters and DJ.global.filters.showQuestMarkers) then
        self:ReleaseAll()
        return
    end
    local canvas = WorldMapDetailFrame
    if not (WorldMapFrame and WorldMapFrame:IsShown() and canvas and canvas:IsVisible()) then
        self:ReleaseAll()
        return
    end
    local mapFile = DJ.ZoneMap:CurrentMapFile()
    self:ReleaseAll()
    if not mapFile then return end
    local w, h = canvas:GetWidth(), canvas:GetHeight()
    if not w or w == 0 or not h or h == 0 then return end

    local strata = (canvas.GetFrameStrata and canvas:GetFrameStrata()) or "HIGH"
    local baseLevel = math.max((canvas:GetFrameLevel() or 0) + 20, (WORLDMAP_POI_FRAMELEVEL or 0) + 15)
    local groups = groupEntries(self:Entries(mapFile))
    for i, group in ipairs(groups) do
        local pin = self:AcquirePin(canvas)
        pin.group = group
        pin:SetParent(canvas)
        pin:SetFrameStrata(strata)
        pin:SetFrameLevel(baseLevel + i)
        local color = group.anyFinish and VIOLET or PURPLE
        pin.fill:SetVertexColor(color[1], color[2], color[3], 1)
        pin.glyph:SetText(group.anyFinish and "?" or "!")
        pin:ClearAllPoints()
        pin:SetPoint("CENTER", canvas, "TOPLEFT", (group.x / 100) * w, -(group.y / 100) * h)
        pin:Show()
    end
end

function M:Setup()
    if self.hooked then return end
    local function hook()
        if not WorldMapFrame or self.hooked then return end
        self.hooked = true
        WorldMapFrame:HookScript("OnShow", function() DJ.MapPins:Refresh() end)
        WorldMapFrame:HookScript("OnHide", function() DJ.MapPins:ReleaseAll() end)
        local ev = CreateFrame("Frame")
        ev:RegisterEvent("WORLD_MAP_UPDATE")
        ev:SetScript("OnEvent", function()
            if WorldMapFrame and WorldMapFrame:IsShown() then DJ.MapPins:Refresh() end
        end)
    end
    hook()
end
