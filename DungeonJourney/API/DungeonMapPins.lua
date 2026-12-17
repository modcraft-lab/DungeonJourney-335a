local _, DJ = ...
-- WotLK 3.3.5a Interior Dungeon/Raid WorldMap Pins (Bosses + Interior Quest Givers & Objectives).
-- Works natively on all 24 WotLK instances/raids AND automatically on all 57 Classic + TBC instances
-- when WDM (patch-ruru-m.mpq / DungeonMap.dbc) is installed — directly over Mapster / ElvUI / Blizzard WorldMap.

DJ.DungeonMapPins = { bossPins = {}, questPins = {} }
local DM = DJ.DungeonMapPins

local GOLD   = {0.86, 0.70, 0.30}
local PURPLE = {0.64, 0.21, 0.93}
local GREEN  = {0.22, 0.80, 0.42}
local TEAL   = {0.20, 0.72, 0.88}
local AMBER  = {0.92, 0.62, 0.14}
local SILVER = {0.62, 0.64, 0.68}

local QUALITY_HEX = {
    [0] = "9d9d9d", [1] = "ffffff", [2] = "1eff00",
    [3] = "0070dd", [4] = "a335ee", [5] = "ff8000",
}

local function currentWmaAndFloor()
    local wmaMap = DJ.Data and DJ.Data.dungeonWma
    if not wmaMap then return nil, nil end
    local rawID = GetCurrentMapAreaID and GetCurrentMapAreaID()
    local mapName = GetMapInfo and GetMapInfo()
    local mapLower = type(mapName) == "string" and mapName:lower() or nil
    local wma = nil
    if rawID then
        -- WoW 3.3.5a GetCurrentMapAreaID() returns WorldMapArea.dbc ID + 1 (SetMapByID uses ID).
        local cand = wmaMap[rawID - 1]
        if cand and (not mapLower or not cand.areaName or cand.areaName:lower() == mapLower) then
            wma = cand
        end
        if not wma then
            cand = wmaMap[rawID]
            if cand and (not mapLower or not cand.areaName or cand.areaName:lower() == mapLower) then
                wma = cand
            end
        end
    end
    if not wma and mapName and DJ.Data.dungeonWmaByName then
        wma = DJ.Data.dungeonWmaByName[mapName]
    end
    if not wma then return nil, nil end
    local floor = (GetCurrentMapDungeonLevel and GetCurrentMapDungeonLevel()) or 0
    if DungeonUsesTerrainMap and DungeonUsesTerrainMap() then
        floor = floor - 1
    end
    local floorData = wma.floors and wma.floors[floor]
    if not floorData and floor == 0 and wma.floors and wma.floors[1] and not wma.usesTerrain then
        floor = 1
        floorData = wma.floors[1]
    end
    return wma, floorData, floor
end

-- v3.4.2: live per-objective state from the 3.3.5a quest-log leaderboards (DJ.Tracker.log[qid].objectives).
-- Returns the matched leaderboard ({text, type, done, progress}) or nil when the slot cannot be resolved.
local function objectiveFor(qid, oi, kind, nameEn, itemID, altNameEn)
    if not oi or oi == 0 then return nil end
    local QA = DJ.API and DJ.API.Quest
    if not (QA and QA.FindObjective) then return nil end
    return QA:FindObjective(qid, oi, kind, nameEn, itemID, altNameEn)
end
DM.ObjectiveFor = objectiveFor

-- Localized "<target> (3/4)" label for an objective pin / legend entry.
local function objectiveLabel(name, kind, objName, itemID, obj)
    local label = (name and name ~= "") and DJ:Tr(name) or ""
    if kind == "i" and (objName or itemID) then
        -- Always pass an English fallback: a bare GetItemInfo() name is in the client's language
        local iName = itemID and DJ:ItemName(itemID, objName or name) or DJ:Tr(objName)
        if iName and iName ~= "" and iName ~= label then
            label = (label ~= "" and (label .. " - ") or "") .. iName
        end
    elseif objName and objName ~= "" and objName ~= name and label == "" then
        label = DJ:Tr(objName)
    end
    if obj and obj.progress and not obj.done then
        label = label .. " (" .. obj.progress .. ")"
    end
    return label
end
DM.ObjectiveLabel = objectiveLabel

-- qo[questID] = { oi, kind, objectiveNameEn[, itemID] } (Data/DungeonMaps335.lua boss pins)
local function bossObjective(qo, qid, bossName)
    local o = qo and qo[qid]
    if not o then return nil, nil end
    return objectiveFor(qid, o[1], o[2], o[3], o[4], bossName), o
end

local function relevantBossQuests(qList, qo, bossName)
    if not qList or #qList == 0 then return nil end
    local out
    for _, qid in ipairs(qList) do
        if DJ.Data:GetQuest(qid) and DJ.Client:IsQuestAvailable(qid) then
            local st = DJ.Engine:Status(qid)
            if st == "accepted" or st == "objective_complete" or st == "available" then
                local obj, def = nil, nil
                if st == "accepted" then obj, def = bossObjective(qo, qid, bossName) end
                -- A finished sub-objective (e.g. boss item already looted) hides this boss's quest badge
                if not (obj and obj.done) then
                    out = out or {}
                    out[#out + 1] = { id = qid, status = st, obj = obj, def = def }
                end
            end
        end
    end
    return out
end

local function onBossEnter(self)
    local bp = self.bossPin
    if not bp then return end
    local L = DJ.L
    local d = DJ.Data:GetDungeon(bp.k)
    local comp = DJ.Data.companion and DJ.Data.companion[bp.k]
    local boss = comp and comp.bosses and comp.bosses[bp.bi]
    if not boss then return end

    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    local title = DJ:Tr(boss.name)
    if boss.level and boss.level ~= "" then
        title = title .. " |cffb8b0a0(" .. L["Level"] .. " " .. tostring(boss.level) .. ")|r"
    end
    GameTooltip:SetText(title, 1, 0.84, 0.28)
    if d then
        GameTooltip:AddLine(DJ:Tr(d.name), 0.68, 0.82, 1.0)
    end

    -- Linked active / available quests on this boss
    local bq = relevantBossQuests(bp.q, bp.qo, boss.name)
    if bq and #bq > 0 then
        GameTooltip:AddLine(" ")
        for _, entry in ipairs(bq) do
            local tag
            if entry.status == "objective_complete" then
                tag = "|cff58f078?|r "
            elseif entry.status == "accepted" then
                tag = "|cff38c8ff•|r "
            else
                tag = "|cffffd100!|r "
            end
            GameTooltip:AddLine(tag .. DJ.Tracker:Title(entry.id) .. " |cff9a9488(" .. (DJ.Engine.labels[entry.status] or entry.status) .. ")|r", 0.95, 0.92, 0.82)
            if entry.def and entry.def[2] == "i" then
                GameTooltip:AddLine("   " .. objectiveLabel(nil, "i", entry.def[3], entry.def[4], entry.obj), 0.72, 0.70, 0.64)
            elseif entry.obj and entry.obj.progress then
                -- "Darkweaver Syth (0/1)" instead of a bare "0/1"
                GameTooltip:AddLine("   " .. objectiveLabel((entry.def and entry.def[3]) or boss.name, "m", nil, nil, entry.obj), 0.72, 0.70, 0.64)
            end
        end
    end

    -- Spec-filtered loot preview (+ Wishlist priority & [BiS] highlight)
    local mode = (DJ.UI and DJ.UI.ActiveLootMode and DJ.UI:ActiveLootMode(bp.k)) or (d and d.modes and d.modes[1]) or "normal"
    local lootList = (boss.lootByMode and boss.lootByMode[mode]) or boss.loot or {}
    local filterOn = DJ.LootFilter and DJ.LootFilter:Settings().enabled
    local wishedLines, normalLines = {}, {}
    local totalMatching = 0
    for _, item in ipairs(lootList) do
        local isWished = (item.itemID and DJ.Wishlist and DJ.Wishlist:Has(item.itemID)) or false
        local keep = isWished or true
        if not isWished and filterOn and DJ.LootFilter and DJ.LootFilter.Matches then
            keep = DJ.LootFilter:Matches(item.itemID, item)
        end
        if keep then
            totalMatching = totalMatching + 1
            local qHex = QUALITY_HEX[item.quality or 3] or "ffffff"
            local wishTag = isWished and "|TInterface\\AddOns\\DungeonJourney\\Media\\FavouriteStar:11:11:0:0|t " or ""
            local bisTag = ""
            if DJ.LootFilter and DJ.LootFilter.BiSBadgeText then
                local b = DJ.LootFilter:BiSBadgeText(item.itemID, true)
                if b then bisTag = b .. " " end
            end
            local iName = DJ:ItemName(item.itemID, item.name)
            local rate = item.dropRate and (" |cff8c887e(" .. item.dropRate .. ")|r") or ""
            local line = wishTag .. bisTag .. "|cff" .. qHex .. iName .. "|r" .. rate
            if isWished then
                wishedLines[#wishedLines + 1] = line
            elseif #normalLines < 6 then
                normalLines[#normalLines + 1] = line
            end
        end
    end
    local previewLines = {}
    for _, ln in ipairs(wishedLines) do
        if #previewLines < 6 then previewLines[#previewLines + 1] = ln end
    end
    for _, ln in ipairs(normalLines) do
        if #previewLines < 6 then previewLines[#previewLines + 1] = ln end
    end
    local shown = #previewLines
    if #previewLines > 0 then
        GameTooltip:AddLine(" ")
        for _, line in ipairs(previewLines) do
            GameTooltip:AddLine(line, 1, 1, 1)
        end
        if totalMatching > shown then
            GameTooltip:AddLine(DJ:F("...and {1} more items", totalMatching - shown), 0.72, 0.70, 0.64)
        end
    elseif #lootList > 0 and filterOn then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(L["No loot matches current filter"], 0.65, 0.62, 0.56)
    end

    GameTooltip:AddLine(" ")
    GameTooltip:AddLine(L["Left-click: Open boss loot in DungeonJourney"], 0.62, 0.92, 0.66)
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

local function onBossClick(self)
    local bp = self.bossPin
    if not bp then return end
    closeFullscreenWorldMap()
    if DJ.UI and DJ.UI.PrepareBoss then
        DJ.UI:PrepareBoss(bp.k, bp.bi)
    elseif DJ.UI and DJ.UI.Prepare then
        DJ.UI:Prepare(bp.k)
    end
end

local function CreateBossPin(canvas)
    local f = CreateFrame("Button", nil, canvas)
    f:SetSize(26, 26)
    f:SetFrameStrata("HIGH")
    f:RegisterForClicks("LeftButtonUp")

    f.border = f:CreateTexture(nil, "BACKGROUND")
    f.border:SetTexture("Interface\\Buttons\\WHITE8X8")
    f.border:SetVertexColor(GOLD[1], GOLD[2], GOLD[3], 1)
    f.border:SetAllPoints()

    f.bg = f:CreateTexture(nil, "BORDER")
    f.bg:SetTexture("Interface\\Buttons\\WHITE8X8")
    f.bg:SetVertexColor(0.08, 0.07, 0.06, 0.95)
    f.bg:SetPoint("TOPLEFT", 2, -2)
    f.bg:SetPoint("BOTTOMRIGHT", -2, 2)

    f.icon = f:CreateTexture(nil, "ARTWORK")
    f.icon:SetPoint("TOPLEFT", 2, -2)
    f.icon:SetPoint("BOTTOMRIGHT", -2, 2)

    -- Mini quest indicator badge in top-right when a quest targets this boss
    f.qBadge = f:CreateTexture(nil, "OVERLAY")
    f.qBadge:SetTexture("Interface\\Buttons\\WHITE8X8")
    f.qBadge:SetSize(14, 14)
    f.qBadge:SetPoint("TOPRIGHT", 4, 4)
    f.qBadge:Hide()

    f.qGlyph = f:CreateFontString(nil, "OVERLAY")
    f.qGlyph:SetFont(DJ:Font("Fonts\\FRIZQT__.TTF"), 11, "OUTLINE")
    f.qGlyph:SetPoint("CENTER", f.qBadge, "CENTER", 0, 0)
    f.qGlyph:Hide()

    f:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    f:SetScript("OnEnter", onBossEnter)
    f:SetScript("OnLeave", onPinLeave)
    f:SetScript("OnClick", onBossClick)
    return f
end

local function onQuestEnter(self)
    local grp = self.group
    if not grp or #grp.items == 0 then return end
    local L = DJ.L
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    for idx, item in ipairs(grp.items) do
        local prefix
        if item.kind == "E_DONE" then
            prefix = "|cff58f078?|r "
        elseif item.kind == "E_PROG" then
            prefix = "|cffaaaaaa?|r "
        elseif item.kind == "S" then
            prefix = "|cffffd100!|r "
        elseif item.kind == "I" then
            prefix = "|cffffc850[•]|r "
        else
            prefix = "|cff38c8ff•|r "
        end
        local title = prefix .. DJ.Tracker:Title(item.q)
        if idx == 1 then
            GameTooltip:SetText(title, 1, 0.88, 0.42)
        else
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine(title, 1, 0.88, 0.42)
        end
        local roleText
        if item.kind == "S" then
            roleText = L["Quest Giver (Inside Dungeon)"]
        elseif item.kind == "E_DONE" then
            roleText = L["Quest Turn-in (Ready)"]
        elseif item.kind == "E_PROG" then
            roleText = L["Quest Turn-in (In Progress)"]
        elseif item.kind == "I" then
            roleText = L["Quest Object / Item"]
        else
            roleText = L["Quest Objective"]
        end
        GameTooltip:AddLine(roleText, 0.68, 0.82, 1.0)
        local label = objectiveLabel(item.n, item.ok, item.on, item.oid, item.obj)
        if label ~= "" then
            GameTooltip:AddLine(label, 0.94, 0.92, 0.86)
        end
    end
    GameTooltip:AddLine(" ")
    GameTooltip:AddLine(L["Click: Open quest in DungeonJourney"], 0.62, 0.92, 0.66)
    GameTooltip:Show()
end

local function onQuestClick(self)
    local grp = self.group
    local first = grp and grp.items and grp.items[1]
    if first and first.q and DJ.UI and DJ.UI.Quest then
        closeFullscreenWorldMap()
        DJ.UI:Quest(first.q)
    end
end

local function CreateQuestPin(canvas)
    local f = CreateFrame("Button", nil, canvas)
    f:SetSize(20, 20)
    f:SetFrameStrata("HIGH")

    f.border = f:CreateTexture(nil, "BACKGROUND")
    f.border:SetTexture("Interface\\Buttons\\WHITE8X8")
    f.border:SetVertexColor(GOLD[1], GOLD[2], GOLD[3], 1)
    f.border:SetAllPoints()

    f.fill = f:CreateTexture(nil, "ARTWORK")
    f.fill:SetTexture("Interface\\Buttons\\WHITE8X8")
    f.fill:SetPoint("TOPLEFT", 2, -2)
    f.fill:SetPoint("BOTTOMRIGHT", -2, 2)

    f.itemIcon = f:CreateTexture(nil, "OVERLAY")
    f.itemIcon:SetTexture("Interface\\Icons\\INV_Box_01")
    f.itemIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    f.itemIcon:SetPoint("TOPLEFT", 2, -2)
    f.itemIcon:SetPoint("BOTTOMRIGHT", -2, 2)
    f.itemIcon:Hide()

    f.questIcon = f:CreateTexture(nil, "OVERLAY")
    f.questIcon:SetSize(22, 22)
    f.questIcon:SetPoint("CENTER")
    f.questIcon:Hide()

    f.glyph = f:CreateFontString(nil, "OVERLAY")
    f.glyph:SetFont(DJ:Font("Fonts\\FRIZQT__.TTF"), 13, "OUTLINE")
    f.glyph:SetPoint("CENTER", 0, 0)

    f:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    f:SetScript("OnEnter", onQuestEnter)
    f:SetScript("OnLeave", onPinLeave)
    f:SetScript("OnClick", onQuestClick)
    return f
end

function DM:AcquireBossPin(canvas)
    for _, pin in ipairs(self.bossPins) do
        if not pin.inUse then
            pin.inUse = true
            return pin
        end
    end
    local pin = CreateBossPin(canvas)
    pin.inUse = true
    self.bossPins[#self.bossPins + 1] = pin
    return pin
end

function DM:AcquireQuestPin(canvas)
    for _, pin in ipairs(self.questPins) do
        if not pin.inUse then
            pin.inUse = true
            return pin
        end
    end
    local pin = CreateQuestPin(canvas)
    pin.inUse = true
    self.questPins[#self.questPins + 1] = pin
    return pin
end

function DM:ReleaseAll()
    for _, pin in ipairs(self.bossPins) do
        pin.inUse = false
        pin.bossPin = nil
        pin:Hide()
        pin:ClearAllPoints()
    end
    for _, pin in ipairs(self.questPins) do
        pin.inUse = false
        pin.group = nil
        pin:Hide()
        pin:ClearAllPoints()
    end
end

local PRIORITY = { E_DONE = 5, S = 4, I = 3, O = 2, E_PROG = 1 }

local function groupQuestPins(items)
    local groups = {}
    for _, it in ipairs(items) do
        local target
        for _, g in ipairs(groups) do
            if math.abs(g.x - it.x) <= 0.022 and math.abs(g.y - it.y) <= 0.022 then
                target = g
                break
            end
        end
        if not target then
            target = { x = it.x, y = it.y, topKind = it.kind, items = { it }, seen = { [it.q .. ":" .. it.kind .. ":" .. tostring(it.n or "") .. ":" .. tostring(it.oi or 0)] = true } }
            groups[#groups + 1] = target
        else
            -- Different targets of the same quest (Legionnaire + Centurion in one pack) stay separate lines
            local sk = it.q .. ":" .. it.kind .. ":" .. tostring(it.n or "") .. ":" .. tostring(it.oi or 0)
            if not target.seen[sk] then
                target.seen[sk] = true
                target.items[#target.items + 1] = it
                if (PRIORITY[it.kind] or 0) > (PRIORITY[target.topKind] or 0) then
                    target.topKind = it.kind
                end
            end
        end
    end
    return groups
end

function DM:Refresh()
    local f = DJ.global and DJ.global.filters
    local showBosses = f and (f.showDungeonMapBosses ~= false)
    local showQuests = f and (f.showDungeonMapQuests ~= false)
    if not showBosses and not showQuests then
        self:ReleaseAll()
        return
    end
    local canvas = WorldMapDetailFrame
    if not (WorldMapFrame and WorldMapFrame:IsShown() and canvas and canvas:IsVisible()) then
        self:ReleaseAll()
        return
    end
    self:ReleaseAll()

    local wma, floorData = currentWmaAndFloor()
    if not (wma and floorData) then return end

    local w, h = canvas:GetWidth(), canvas:GetHeight()
    if not w or w == 0 or not h or h == 0 then return end
    local strata = (canvas.GetFrameStrata and canvas:GetFrameStrata()) or "HIGH"
    local baseLevel = math.max((canvas:GetFrameLevel() or 0) + 35, (WORLDMAP_POI_FRAMELEVEL or 0) + 20)
    if DJ.Tracker and DJ.Tracker.EnsureFresh then DJ.Tracker:EnsureFresh() end

    -- 1. Render Boss Pins
    if showBosses and floorData.bosses then
        for idx, bp in ipairs(floorData.bosses) do
            local comp = DJ.Data.companion and DJ.Data.companion[bp.k]
            local boss = comp and comp.bosses and comp.bosses[bp.bi]
            if boss then
                local pin = self:AcquireBossPin(canvas)
                pin.bossPin = bp
                pin:SetParent(canvas)
                pin:SetFrameStrata(strata)
                pin:SetFrameLevel(baseLevel + idx)

                local tex, isRound = DJ.BossArt and DJ.BossArt:IconForBoss(boss)
                if isRound then
                    pin:SetSize(28, 28)
                    pin.border:Hide()
                    pin.bg:Hide()
                    pin.icon:ClearAllPoints()
                    pin.icon:SetAllPoints(pin)
                    pin.icon:SetTexCoord(0, 1, 0, 1)
                else
                    pin:SetSize(24, 24)
                    pin.border:Show()
                    pin.bg:Show()
                    pin.icon:ClearAllPoints()
                    pin.icon:SetPoint("TOPLEFT", 2, -2)
                    pin.icon:SetPoint("BOTTOMRIGHT", -2, 2)
                    pin.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
                end
                pin.icon:SetTexture(tex or "Interface\\TargetingFrame\\UI-TargetingFrame-Skull")

                local bq = showQuests and relevantBossQuests(bp.q, bp.qo, boss and boss.name)
                if bq and #bq > 0 then
                    local hasAccepted, hasComplete = false, false
                    for _, qe in ipairs(bq) do
                        if qe.status == "objective_complete" then hasComplete = true
                        elseif qe.status == "accepted" then hasAccepted = true end
                    end
                    if hasComplete then
                        pin.qBadge:SetVertexColor(GREEN[1], GREEN[2], GREEN[3], 1)
                        pin.qGlyph:SetText("?")
                        pin.qGlyph:SetTextColor(1, 1, 1)
                    elseif hasAccepted then
                        pin.qBadge:SetVertexColor(TEAL[1], TEAL[2], TEAL[3], 1)
                        pin.qGlyph:SetText("!")
                        pin.qGlyph:SetTextColor(1, 0.92, 0.30)
                    else
                        pin.qBadge:SetVertexColor(PURPLE[1], PURPLE[2], PURPLE[3], 1)
                        pin.qGlyph:SetText("!")
                        pin.qGlyph:SetTextColor(1, 0.85, 0.15)
                    end
                    pin.qBadge:Show()
                    pin.qGlyph:Show()
                else
                    pin.qBadge:Hide()
                    pin.qGlyph:Hide()
                end

                pin:ClearAllPoints()
                pin:SetPoint("CENTER", canvas, "TOPLEFT", bp.x * w, -bp.y * h)
                pin:Show()
            end
        end
    end

    -- 2. Render Interior Quest Pins (starters, turn-ins, and active quest objectives)
    if showQuests and floorData.quests then
        local activeItems = {}
        for _, qp in ipairs(floorData.quests) do
            if DJ.Data:GetQuest(qp.q) and DJ.Client:IsQuestAvailable(qp.q) then
                local st = DJ.Engine:Status(qp.q)
                local kind = nil
                if qp.t == "S" and st == "available" then
                    kind = "S"
                elseif qp.t == "E" and st == "objective_complete" then
                    kind = "E_DONE"
                elseif qp.t == "E" and st == "accepted" then
                    kind = "E_PROG"
                elseif qp.t == "I" and st == "accepted" then
                    kind = "I"
                elseif qp.t == "O" and st == "accepted" then
                    kind = "O"
                end
                local obj = nil
                if (kind == "O" or kind == "I") and qp.oi then
                    obj = objectiveFor(qp.q, qp.oi, qp.ok or "m", qp.on or qp.n, qp.oid, qp.n)
                    -- Finished sub-objective (e.g. 8/8 Legionnaires while 3/4 Centurions remain): hide its pins
                    if obj and obj.done then kind = nil end
                end
                if kind then
                    activeItems[#activeItems + 1] = { q = qp.q, kind = kind, x = qp.x, y = qp.y, n = qp.n,
                        oi = qp.oi, ok = qp.ok or (qp.oi and "m") or nil, on = qp.on, oid = qp.oid, obj = obj }
                end
            end
        end

        local groups = groupQuestPins(activeItems)
        for idx, grp in ipairs(groups) do
            local pin = self:AcquireQuestPin(canvas)
            pin.group = grp
            pin:SetParent(canvas)
            pin:SetFrameStrata(strata)
            pin:SetFrameLevel(baseLevel + 40 + idx)

            local styleKey = DJ.MapPins and DJ.MapPins.StyleKey and DJ.MapPins:StyleKey() or "purple_icon"
            if grp.topKind == "E_DONE" then
                pin:SetSize(22, 22)
                pin.itemIcon:Hide()
                pin.glyph:Hide()
                if styleKey == "square" then
                    pin.border:SetVertexColor(GOLD[1], GOLD[2], GOLD[3], 1)
                    pin.fill:SetVertexColor(GREEN[1], GREEN[2], GREEN[3], 1)
                    pin.border:Show()
                    pin.fill:Show()
                    pin.questIcon:SetSize(18, 18)
                else
                    pin.border:Hide()
                    pin.fill:Hide()
                    pin.questIcon:SetSize(22, 22)
                end
                local qTex = (DJ.MapPins and DJ.MapPins.QuestIconTexture)
                    and DJ.MapPins:QuestIconTexture(styleKey == "round" and "purple_icon" or styleKey, true)
                    or "Interface\\AddOns\\DungeonJourney\\Media\\QuestPinTurnInPurple"
                pin.questIcon:SetTexture(qTex)
                pin.questIcon:Show()
            elseif grp.topKind == "S" then
                pin:SetSize(22, 22)
                pin.itemIcon:Hide()
                pin.glyph:Hide()
                if styleKey == "square" then
                    pin.border:SetVertexColor(GOLD[1], GOLD[2], GOLD[3], 1)
                    pin.fill:SetVertexColor(PURPLE[1], PURPLE[2], PURPLE[3], 1)
                    pin.border:Show()
                    pin.fill:Show()
                    pin.questIcon:SetSize(18, 18)
                else
                    pin.border:Hide()
                    pin.fill:Hide()
                    pin.questIcon:SetSize(22, 22)
                end
                local qTex = (DJ.MapPins and DJ.MapPins.QuestIconTexture)
                    and DJ.MapPins:QuestIconTexture(styleKey == "round" and "purple_icon" or styleKey, false)
                    or "Interface\\AddOns\\DungeonJourney\\Media\\QuestPinAvailPurple"
                pin.questIcon:SetTexture(qTex)
                pin.questIcon:Show()
            elseif grp.topKind == "I" then
                pin:SetSize(20, 20)
                pin.border:SetVertexColor(GOLD[1], GOLD[2], GOLD[3], 1)
                pin.fill:SetVertexColor(AMBER[1], AMBER[2], AMBER[3], 1)
                pin.border:Show()
                pin.fill:Show()
                pin.glyph:Hide()
                pin.questIcon:Hide()
                pin.itemIcon:Show()
            elseif grp.topKind == "O" then
                pin:SetSize(19, 19)
                pin.border:SetVertexColor(GOLD[1], GOLD[2], GOLD[3], 1)
                pin.fill:SetVertexColor(TEAL[1], TEAL[2], TEAL[3], 1)
                pin.border:Show()
                pin.fill:Show()
                pin.itemIcon:Hide()
                pin.questIcon:Hide()
                pin.glyph:Show()
                pin.glyph:SetFont(DJ:Font("Fonts\\FRIZQT__.TTF"), 17, "OUTLINE")
                pin.glyph:SetText("•")
                pin.glyph:SetTextColor(1, 0.95, 0.45)
            else -- E_PROG
                pin:SetSize(18, 18)
                pin.border:SetVertexColor(SILVER[1], SILVER[2], SILVER[3], 1)
                pin.fill:SetVertexColor(0.24, 0.24, 0.28, 0.95)
                pin.border:Show()
                pin.fill:Show()
                pin.itemIcon:Hide()
                pin.questIcon:Hide()
                pin.glyph:Show()
                pin.glyph:SetFont(DJ:Font("Fonts\\FRIZQT__.TTF"), 13, "OUTLINE")
                pin.glyph:SetText("?")
                pin.glyph:SetTextColor(0.82, 0.82, 0.86)
            end

            pin:ClearAllPoints()
            pin:SetPoint("CENTER", canvas, "TOPLEFT", grp.x * w, -grp.y * h)
            pin:Show()
        end
    end
end

-- Build quest/target index for a dungeon (works on ALL clients including stock vanilla 3.3.5a without WDM)
function DM:DungeonQuestIndex(dungeonKey)
    local byNpc = {}
    local activeMap = {}
    local activeList = {}
    if not (dungeonKey and DJ.Data and DJ.Data.dungeonWma) then
        return { byNpc = byNpc, activeList = activeList }
    end
    if DJ.Tracker and DJ.Tracker.EnsureFresh then DJ.Tracker:EnsureFresh() end

    local function addNpcQuest(npcID, qid, st)
        if not (npcID and npcID > 0) then return end
        byNpc[npcID] = byNpc[npcID] or {}
        for _, ex in ipairs(byNpc[npcID]) do
            if ex.id == qid then return end
        end
        byNpc[npcID][#byNpc[npcID] + 1] = { id = qid, status = st }
    end

    local function ensureActive(qid, st)
        local rec = activeMap[qid]
        if not rec then
            rec = { id = qid, status = st, targets = {}, seenT = {} }
            activeMap[qid] = rec
            activeList[#activeList + 1] = rec
        end
        return rec
    end

    local function addTarget(rec, name, isItem, isTurnIn, label)
        if not name or name == "" then return end
        local k = (isItem and "I:" or (isTurnIn and "E:" or "O:")) .. name
        if rec.seenT[k] then return end
        rec.seenT[k] = true
        rec.targets[#rec.targets + 1] = { name = name, isItem = isItem, isTurnIn = isTurnIn, label = label }
    end

    local d = DJ.Data:GetDungeon(dungeonKey)
    local comp = DJ.Data.companion and DJ.Data.companion[dungeonKey]
    local qSet = {}
    if d then
        for _, qid in ipairs(d.targets or {}) do qSet[qid] = true end
        for _, qid in ipairs(d.during or {}) do qSet[qid] = true end
    end

    -- Collect active/ready quests belonging to this dungeon
    for qid in pairs(qSet) do
        if DJ.Data:GetQuest(qid) and DJ.Client:IsQuestAvailable(qid) then
            local st = DJ.Engine:Status(qid)
            if st == "accepted" or st == "objective_complete" then
                ensureActive(qid, st)
            end
        end
    end

    -- Scan DungeonMaps335 entry for this dungeon (bosses + interior NPCs + ground quest objects)
    for _, wma in pairs(DJ.Data.dungeonWma) do
        local matches = false
        for _, k in ipairs(wma.keys or {}) do
            if k == dungeonKey then matches = true; break end
        end
        if matches then
            for _, fl in pairs(wma.floors or {}) do
                for _, bp in ipairs(fl.bosses or {}) do
                    if bp.k == dungeonKey and bp.q then
                        local boss = comp and comp.bosses and comp.bosses[bp.bi]
                        local npcID = boss and boss.npcID
                        for _, qid in ipairs(bp.q) do
                            if DJ.Data:GetQuest(qid) and DJ.Client:IsQuestAvailable(qid) then
                                local st = DJ.Engine:Status(qid)
                                local obj, def = nil, nil
                                if st == "accepted" then obj, def = bossObjective(bp.qo, qid, boss and boss.name) end
                                if (st == "accepted" or st == "objective_complete" or st == "available") and not (obj and obj.done) then
                                    addNpcQuest(npcID, qid, st)
                                    if (st == "accepted" or st == "objective_complete") and boss then
                                        local rec = ensureActive(qid, st)
                                        local label
                                        if def and def[2] == "i" then
                                            label = objectiveLabel(boss.name, "i", def[3], def[4], obj)
                                        elseif obj and obj.progress then
                                            label = DJ:Tr(boss.name) .. " (" .. obj.progress .. ")"
                                        end
                                        addTarget(rec, boss.name, false, false, label)
                                    end
                                end
                            end
                        end
                    end
                end
                for _, qp in ipairs(fl.quests or {}) do
                    if qSet[qp.q] and DJ.Data:GetQuest(qp.q) and DJ.Client:IsQuestAvailable(qp.q) then
                        local st = DJ.Engine:Status(qp.q)
                        local obj = nil
                        if st == "accepted" and qp.oi and (qp.t == "O" or qp.t == "I") then
                            obj = objectiveFor(qp.q, qp.oi, qp.ok or "m", qp.on or qp.n, qp.oid, qp.n)
                        end
                        local objDone = obj and obj.done
                        if qp.id and qp.id > 0 then
                            if (qp.t == "S" and st == "available") or (qp.t == "E" and (st == "objective_complete" or st == "accepted")) or (qp.t == "O" and st == "accepted" and not objDone) then
                                addNpcQuest(qp.id, qp.q, st)
                            end
                        end
                        if st == "accepted" and (qp.t == "O" or qp.t == "I") and not objDone then
                            local rec = ensureActive(qp.q, st)
                            addTarget(rec, qp.n, qp.t == "I", false, objectiveLabel(qp.n, qp.ok or "m", qp.on, qp.oid, obj))
                        elseif (st == "objective_complete" or st == "accepted") and qp.t == "E" then
                            local rec = ensureActive(qp.q, st)
                            addTarget(rec, qp.n, false, true)
                        end
                    end
                end
            end
        end
    end

    table.sort(activeList, function(a, b)
        if a.status ~= b.status then return a.status == "objective_complete" end
        return a.id < b.id
    end)
    return { byNpc = byNpc, activeList = activeList }
end

function DM:PopulateLegendTooltip(owner, dungeonKey, bossIdx, titleText, quests)
    local L = DJ.L
    GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
    local comp = DJ.Data.companion and DJ.Data.companion[dungeonKey]
    local boss = bossIdx and comp and comp.bosses and comp.bosses[bossIdx]
    if boss then
        local title = DJ:Tr(boss.name)
        if boss.level and boss.level ~= "" then
            title = title .. " |cffb8b0a0(" .. L["Level"] .. " " .. tostring(boss.level) .. ")|r"
        end
        GameTooltip:SetText(title, 1, 0.84, 0.28)
    else
        GameTooltip:SetText(titleText or "", 1, 0.84, 0.28)
    end
    if quests and #quests > 0 then
        GameTooltip:AddLine(" ")
        for _, qe in ipairs(quests) do
            local tag = qe.status == "objective_complete" and "|cff58f078?|r "
                or (qe.status == "accepted" and "|cff38c8ff•|r " or "|cffffd100!|r ")
            GameTooltip:AddLine(tag .. DJ.Tracker:Title(qe.id) .. " |cff9a9488(" .. (DJ.Engine.labels[qe.status] or qe.status) .. ")|r", 0.95, 0.92, 0.82)
        end
    end
    if boss then
        local d = DJ.Data:GetDungeon(dungeonKey)
        local mode = (DJ.UI and DJ.UI.ActiveLootMode and DJ.UI:ActiveLootMode(dungeonKey)) or (d and d.modes and d.modes[1]) or "normal"
        local lootList = (boss.lootByMode and boss.lootByMode[mode]) or boss.loot or {}
        local filterOn = DJ.LootFilter and DJ.LootFilter:Settings().enabled
        local wishedLines, normalLines = {}, {}
        local totalMatching = 0
        for _, item in ipairs(lootList) do
            local isWished = (item.itemID and DJ.Wishlist and DJ.Wishlist:Has(item.itemID)) or false
            local keep = isWished or true
            if not isWished and filterOn and DJ.LootFilter and DJ.LootFilter.Matches then
                keep = DJ.LootFilter:Matches(item.itemID, item)
            end
            if keep then
                totalMatching = totalMatching + 1
                local qHex = QUALITY_HEX[item.quality or 3] or "ffffff"
                local wishTag = isWished and "|TInterface\\AddOns\\DungeonJourney\\Media\\FavouriteStar:11:11:0:0|t " or ""
                local bisTag = ""
                if DJ.LootFilter and DJ.LootFilter.BiSBadgeText then
                    local b = DJ.LootFilter:BiSBadgeText(item.itemID, true)
                    if b then bisTag = b .. " " end
                end
                local line = wishTag .. bisTag .. "|cff" .. qHex .. DJ:ItemName(item.itemID, item.name) .. "|r"
                if isWished then
                    wishedLines[#wishedLines + 1] = line
                elseif #normalLines < 5 then
                    normalLines[#normalLines + 1] = line
                end
            end
        end
        local previewLines = {}
        for _, ln in ipairs(wishedLines) do
            if #previewLines < 5 then previewLines[#previewLines + 1] = ln end
        end
        for _, ln in ipairs(normalLines) do
            if #previewLines < 5 then previewLines[#previewLines + 1] = ln end
        end
        local shown = #previewLines
        if #previewLines > 0 then
            GameTooltip:AddLine(" ")
            for _, line in ipairs(previewLines) do GameTooltip:AddLine(line, 1, 1, 1) end
            if totalMatching > shown then
                GameTooltip:AddLine(DJ:F("...and {1} more items", totalMatching - shown), 0.72, 0.70, 0.64)
            end
        end
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(L["Click to jump straight to this boss in DungeonJourney."], 0.62, 0.92, 0.66)
    elseif quests and #quests > 0 then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(L["Click: Open quest in DungeonJourney"], 0.62, 0.92, 0.66)
    end
    GameTooltip:Show()
end

function DM:Setup()
    if self.hooked then return end
    if not WorldMapFrame then return end
    self.hooked = true
    WorldMapFrame:HookScript("OnShow", function() DJ.DungeonMapPins:Refresh() end)
    WorldMapFrame:HookScript("OnHide", function() DJ.DungeonMapPins:ReleaseAll() end)
    if WorldMapDetailFrame and WorldMapDetailFrame.HookScript then
        WorldMapDetailFrame:HookScript("OnSizeChanged", function()
            if WorldMapFrame and WorldMapFrame:IsShown() then
                DJ.DungeonMapPins:Refresh()
            end
        end)
    end
    if hooksecurefunc and SetDungeonMapLevel then
        hooksecurefunc("SetDungeonMapLevel", function()
            if WorldMapFrame and WorldMapFrame:IsShown() then
                DJ.DungeonMapPins:Refresh()
            end
        end)
    end
    local ev = CreateFrame("Frame")
    ev:RegisterEvent("WORLD_MAP_UPDATE")
    ev:RegisterEvent("QUEST_LOG_UPDATE")
    ev:SetScript("OnEvent", function(_, event)
        -- Mark the quest-log snapshot stale first, so leaderboard progress (3/4 -> 4/4) is re-read even if
        -- this frame receives QUEST_LOG_UPDATE before Core.lua's handler does.
        if event == "QUEST_LOG_UPDATE" and DJ.Tracker then DJ.Tracker.dirty = true end
        if WorldMapFrame and WorldMapFrame:IsShown() then
            DJ.DungeonMapPins:Refresh()
        end
    end)
end
