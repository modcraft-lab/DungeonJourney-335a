local _, DJ = ...
-- WotLK 3.3.5a World Map Dungeon Quest Pins (parented to WorldMapDetailFrame).
-- Enabled by default so dungeon quests & pre-quests stand out in vivid purple/gold on the World Map;
-- can be toggled off anytime in Settings. Groups stacked NPCs, shows dungeon names in tooltips,
-- and opens the dungeon directly in DungeonJourney on click.

DJ.MapPins = {pins = {}}
local M = DJ.MapPins

local MEDIA = "Interface\\AddOns\\DungeonJourney\\Media\\"

local PURPLE = {0.64, 0.21, 0.93}
local VIOLET = {0.58, 0.30, 0.80}
local GOLD   = {0.79, 0.64, 0.29}
local SIZE   = 24

M.STYLES = {
    {key = "purple_icon",  label = "Purple ! / ? (No Background)"},
    {key = "round",        label = "Round Medallion (Purple)"},
    {key = "square",       label = "Purple Square Badge"},
    {key = "blue_icon",    label = "Blue ! / ? (No Background)"},
    {key = "classic_icon", label = "Gold ! / ? (No Background)"},
}

M.STYLE_BY_KEY = {}
for _, st in ipairs(M.STYLES) do M.STYLE_BY_KEY[st.key] = st end

function M:StyleKey()
    local key = DJ.global and DJ.global.filters and DJ.global.filters.questMarkerStyle
    if key and M.STYLE_BY_KEY[key] then return key end
    return "purple_icon"
end

function M:QuestIconTexture(styleKey, isFinish)
    styleKey = (styleKey and M.STYLE_BY_KEY[styleKey]) and styleKey or self:StyleKey()
    if styleKey == "blue_icon" then
        return MEDIA .. (isFinish and "QuestPinTurnInBlue" or "QuestPinAvailBlue")
    elseif styleKey == "classic_icon" or styleKey == "square" or styleKey == "round" then
        return MEDIA .. (isFinish and "QuestPinTurnInGold" or "QuestPinAvailGold")
    end
    return MEDIA .. (isFinish and "QuestPinTurnInPurple" or "QuestPinAvailPurple")
end

function M:EnsurePinVisuals(f, size)
    size = size or SIZE
    if f._djPinVisuals then return end
    f._djPinVisuals = true
    f._djPinSize = size

    f.border = f:CreateTexture(nil, "BACKGROUND")
    f.border:SetTexture("Interface\\Buttons\\WHITE8X8")
    f.border:SetVertexColor(GOLD[1], GOLD[2], GOLD[3], 1)
    f.border:SetSize(size, size)
    f.border:SetPoint("CENTER")

    f.fill = f:CreateTexture(nil, "ARTWORK")
    f.fill:SetTexture("Interface\\Buttons\\WHITE8X8")
    f.fill:SetSize(size - 4, size - 4)
    f.fill:SetPoint("CENTER")

    f.disc = f:CreateTexture(nil, "BACKGROUND")
    f.disc:SetTexture("Interface\\CHARACTERFRAME\\TempPortraitAlphaMask")
    f.disc:SetSize(size - 3, size - 3)
    f.disc:SetPoint("CENTER")

    f.ring = f:CreateTexture(nil, "ARTWORK")
    f.ring:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    f.ring:SetTexCoord(0, 0.574, 0, 0.574)
    f.ring:SetSize(math.floor(size * 1.36 + 0.5), math.floor(size * 1.36 + 0.5))
    f.ring:SetPoint("CENTER")

    -- Rounded ! and ? quest icon in the Questie style (drawn on OVERLAY above other frames)
    f.icon = f:CreateTexture(nil, "OVERLAY")
    f.icon:SetSize(size, size)
    f.icon:SetPoint("CENTER")
end

function M:ApplyPinStyle(f, styleKey, isFinish)
    self:EnsurePinVisuals(f)
    local size = f._djPinSize or SIZE
    styleKey = (styleKey and M.STYLE_BY_KEY[styleKey]) and styleKey or self:StyleKey()
    f.border:Hide()
    f.fill:Hide()
    f.disc:Hide()
    f.ring:Hide()
    f.icon:Hide()

    f.icon:SetTexture(self:QuestIconTexture(styleKey, isFinish))
    f.icon:SetVertexColor(1, 1, 1, 1)

    if styleKey == "round" then
        local c = isFinish and {0.44, 0.24, 0.78} or {0.54, 0.17, 0.84}
        f.disc:SetVertexColor(c[1], c[2], c[3], 0.96)
        f.disc:Show()
        f.ring:SetVertexColor(1, 1, 1, 1)
        f.ring:Show()
        f.icon:SetSize(math.max(14, size - 6), math.max(14, size - 6))
        f.icon:Show()
    elseif styleKey == "square" then
        local color = isFinish and VIOLET or PURPLE
        f.border:SetVertexColor(GOLD[1], GOLD[2], GOLD[3], 1)
        f.border:Show()
        f.fill:SetVertexColor(color[1], color[2], color[3], 1)
        f.fill:Show()
        f.icon:SetSize(math.max(16, size - 4), math.max(16, size - 4))
        f.icon:Show()
    else
        -- Rounded ! / ? without background (purple_icon, blue_icon, classic_icon)
        f.icon:SetSize(size, size)
        f.icon:Show()
    end
end

-- Red pin: a quest whose prerequisites are done but that can't be taken yet
function M:TintBlocked(f)
    f.icon:SetVertexColor(1, 0.30, 0.26, 1)
    if f.disc:IsShown() then f.disc:SetVertexColor(0.42, 0.08, 0.06, 0.96) end
    if f.fill:IsShown() then f.fill:SetVertexColor(0.42, 0.08, 0.06, 1) end
end

local function onPinEnter(self)
    local group = self.group
    if not group or #group.items == 0 then return end
    local L = DJ.L
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    for idx, item in ipairs(group.items) do
        local prefix = item.finish and "|cff58f078?|r " or (item.blocked and "|cffff4d40!|r " or "|cffffd100!|r ")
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
        if item.blocked and item.reason then
            GameTooltip:AddLine(DJ:F("Not available yet: {1}", item.reason), 1, 0.38, 0.32, true)
        end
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
    M:EnsurePinVisuals(f, SIZE)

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

local LOCKED_LEVEL_WINDOW = 3
M.LOCKED_LEVEL_WINDOW = LOCKED_LEVEL_WINDOW

function M:Entries(mapFile)
    local out = {}
    if not mapFile then return out end
    local showLocked = DJ.global and DJ.global.filters and DJ.global.filters.showLockedQuestMarkers ~= false
    if DJ.Tracker and DJ.Tracker.EnsureFresh then DJ.Tracker:EnsureFresh() end
    for _, id in ipairs(DJ.Data:GetQuestOrder()) do
        local q = DJ.Data:GetQuest(id)
        if q then
            -- Cheap zone check before Engine:Status(), which is expensive on every WORLD_MAP_UPDATE
            local startMatch = q.startZone and DJ.ZoneMap:MapIDForZone(q.startZone) == mapFile
            local finishMatch = q.finishZone and DJ.ZoneMap:MapIDForZone(q.finishZone) == mapFile
            if (startMatch or finishMatch) and DJ.Client:IsQuestAvailable(id) then
                local status, reason, kind = DJ.Engine:Status(id)
                -- Not yet available (red): all prerequisite quests done, but reputation, the quest giver's faction,
                -- a profession, an item or a level up to LOCKED_LEVEL_WINDOW above the player's still blocks it
                local blocked = false
                if showLocked and (status == "locked" and kind == "condition"
                    or status == "level" and (q.minLevel or 0) - DJ.Engine:Level() <= LOCKED_LEVEL_WINDOW)
                    and DJ.Engine:PrerequisitesMet(id) then
                    blocked = true
                    if status == "level" then
                        -- also name a reputation/quest-giver condition that will still block it at that level
                        local ok, extra = DJ.API.Player:QuestRestrictionState(q)
                        if ok == false and extra then reason = reason .. "; " .. extra end
                    end
                end
                if status == "available" or status == "objective_complete" or blocked then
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
                            blocked = blocked,
                            reason = blocked and reason or nil,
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
            target = { x = e.x, y = e.y, anyFinish = e.finish, allBlocked = e.blocked, items = {e} }
            groups[#groups + 1] = target
        else
            if e.finish then target.anyFinish = true end
            if not e.blocked then target.allBlocked = false end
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
    local styleKey = self:StyleKey()
    local groups = groupEntries(self:Entries(mapFile))
    -- quests that can't be taken yet go under the available ones
    table.sort(groups, function(a, b)
        if (a.allBlocked and 1 or 0) ~= (b.allBlocked and 1 or 0) then return a.allBlocked and true or false end
        return a.items[1].questID < b.items[1].questID
    end)
    for i, group in ipairs(groups) do
        local pin = self:AcquirePin(canvas)
        pin.group = group
        pin:SetParent(canvas)
        pin:SetFrameStrata(strata)
        pin:SetFrameLevel(baseLevel + i)
        self:ApplyPinStyle(pin, styleKey, group.anyFinish)
        if group.allBlocked then self:TintBlocked(pin) end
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
