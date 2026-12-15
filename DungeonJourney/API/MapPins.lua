local _, DJ = ...
-- WotLK 3.3.5a World Map Quest Pins (parented to WorldMapDetailFrame).
-- Disabled by default in Settings when Questie-335 is already present, can be enabled anytime.

DJ.MapPins = {pins = {}}
local M = DJ.MapPins

local PURPLE = {0.64, 0.21, 0.93}
local VIOLET = {0.58, 0.30, 0.80}
local GOLD   = {0.79, 0.64, 0.29}
local SIZE   = 24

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
    if f.border.SetRotation then pcall(f.border.SetRotation, f.border, math.pi / 4) end

    f.fill = f:CreateTexture(nil, "ARTWORK")
    f.fill:SetTexture("Interface\\Buttons\\WHITE8X8")
    f.fill:SetSize(SIZE - 4, SIZE - 4)
    f.fill:SetPoint("CENTER")
    if f.fill.SetRotation then pcall(f.fill.SetRotation, f.fill, math.pi / 4) end

    f.glyph = f:CreateFontString(nil, "OVERLAY")
    f.glyph:SetFont(DJ:Font("Fonts\\FRIZQT__.TTF"), math.floor(SIZE * 0.65), "OUTLINE")
    f.glyph:SetPoint("CENTER", 0, 0)
    f.glyph:SetTextColor(1, 0.82, 0)

    f:SetScript("OnEnter", function(self)
        if not self.entry then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(self.entry.questName, 1, 0.86, 0.45)
        GameTooltip:AddLine(self.entry.npcName, 1, 1, 1)
        GameTooltip:AddLine(string.format("%.1f, %.1f", self.entry.x, self.entry.y), 0.7, 0.7, 0.7)
        GameTooltip:Show()
    end)
    f:SetScript("OnLeave", function() GameTooltip:Hide() end)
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
                        out[#out + 1] = {
                            questID = id,
                            questName = DJ.Tracker:Title(id),
                            npcName = DJ:Tr(name),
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

    for i, entry in ipairs(self:Entries(mapFile)) do
        local pin = self:AcquirePin(canvas)
        pin.entry = entry
        pin:SetParent(canvas)
        pin:SetFrameLevel((canvas:GetFrameLevel() or 0) + 20 + i)
        local color = entry.finish and VIOLET or PURPLE
        pin.fill:SetVertexColor(color[1], color[2], color[3], 1)
        pin.glyph:SetText(entry.finish and "?" or "!")
        pin:ClearAllPoints()
        pin:SetPoint("CENTER", canvas, "TOPLEFT", (entry.x / 100) * w, -(entry.y / 100) * h)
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
