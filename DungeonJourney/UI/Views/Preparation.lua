local _, DJ = ...
local UI = DJ.UI
local L = DJ.L
local Compat = DJ.Compat
local function Tr(text) return DJ:Tr(text) end

local groupOrder = {"not_picked_up", "picked_up", "completed", "handed_in", "picked_up_in_dungeon"}
local groupLabels = {
    not_picked_up = "Not picked up",
    picked_up = "Picked up",
    completed = "Completed",
    handed_in = "Handed in",
    picked_up_in_dungeon = "Picked up in Dungeon",
}

local function add(groups, id)
    if DJ.Engine:IsRelevant(id) then
        local group = DJ.Engine:Group(id)
        groups[group][#groups[group] + 1] = id
    end
end

local function chainBody(id, current)
    local q = DJ.Data:GetQuest(id)
    local state = DJ.Engine:Status(id)
    return (current and (L["Next"] .. " | ") or "") .. DJ.Engine.labels[state] .. " | " .. Tr(q.start) .. " | " .. Tr(q.startZone)
end

function UI:TogglePrerequisites(id)
    local defias = self.selectedDungeon == "deadmines" and (id == 166 or id == 214)
    if defias then id = 166 end
    self.expandedChains = self.expandedChains or {}
    self.expandedChains[id] = not self.expandedChains[id]
    if defias then self.expandedChains[214] = self.expandedChains[166] end
    self:Refresh()
end

function UI:RenderInlineChain(page, id)
    local chain = DJ.Engine:GetPrerequisiteChain(id)
    local nextID = DJ.Engine:FirstStep(id)
    for index, nodeID in ipairs(chain) do
        self:Row(page, nodeID, chainBody(nodeID, nodeID == nextID), function() UI:Quest(nodeID) end, nodeID == nextID, 28)
        if index < #chain then self:Connector(page, 28) end
    end
    local q = DJ.Data:GetQuest(id)
    if #(q.breadcrumbs or {}) > 0 then
        self:Text(page, L["Optional lead-in"], "GameFontHighlightSmall")
        for _, r in ipairs(q.breadcrumbs) do
            self:Row(page, r.id, chainBody(r.id, false), function() UI:Quest(r.id) end, false, 28)
        end
    end
end

local defiasSteps = {65, 132, 135, 141, 142, 155}
local function hasDefiasSteps()
    for _, id in ipairs(defiasSteps) do
        if DJ.Data:GetQuest(id) then return true end
    end
    return false
end

function UI:RenderDefiasBlock(page)
    local presentSteps = {}
    for _, id in ipairs(defiasSteps) do
        if DJ.Data:GetQuest(id) then presentSteps[#presentSteps + 1] = id end
    end
    if #presentSteps == 0 or not DJ.Data:GetQuest(166) or not DJ.Data:GetQuest(214) then
        for _, qid in ipairs({166, 214}) do
            if DJ.Data:GetQuest(qid) then
                self:Row(page, qid, DJ.Engine:QuestLine(qid), function() UI:Quest(qid) end)
            end
        end
        return
    end
    local open = self.expandedChains and self.expandedChains[166]
    local completed, shared = 0, {}
    for _, id in ipairs(presentSteps) do
        shared[id] = true
        if DJ.Engine:Raw(id) == "completed" then completed = completed + 1 end
    end
    self:Text(page, L["The Defias Brotherhood - Shared prerequisites"], "GameFontNormal")
    local blockTop = page.y
    local parentRows = {}
    for _, id in ipairs({166, 214}) do
        local state = DJ.Engine:Status(id)
        local current = state == "available" or state == "accepted" or state == "objective_complete"
        local row = self:Row(page, id, chainBody(id, current), function() UI:TogglePrerequisites(id) end, current)
        parentRows[#parentRows + 1] = row
        row:EnableMouse(false)
        row:UnlockHighlight()
        if state == "accepted" then
            row.icon:SetDesaturated(true)
            row.icon:SetVertexColor(unpack(UI.colors.locked))
        elseif state ~= "objective_complete" and state ~= "completed" and state ~= "failed" then
            row.icon:SetTexture(UI.textures.available)
        end
    end
    self:Text(page, DJ:F("{1}/6 shared Defias pre-quests completed", completed) .. (open and "  v" or "  >"), "GameFontHighlightSmall")
    local block = self:Take(page, "defiasSharedHit", function(parent)
        local button = CreateFrame("Button", nil, parent)
        button:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
        button:SetScript("OnEnter", function(b) b:LockHighlight() end)
        button:SetScript("OnLeave", function(b) b:UnlockHighlight() end)
        button:SetScript("OnHide", function(b) b:UnlockHighlight() end)
        button:SetScript("OnClick", function() UI:TogglePrerequisites(166) end)
        return button
    end)
    block:SetPoint("TOPLEFT", 8, -blockTop)
    block:SetSize(page.width - 20, page.y - blockTop)
    block:SetFrameLevel(math.max(parentRows[1]:GetFrameLevel(), parentRows[2]:GetFrameLevel()) + 1)
    if not open then return end
    local nextID = DJ.Engine:FirstStep(166)
    for index, id in ipairs(presentSteps) do
        self:Row(page, id, chainBody(id, id == nextID), function() UI:Quest(id) end, id == nextID, 28)
        if index < #presentSteps then self:Connector(page, 28) end
    end
    local extras = {}
    for _, id in ipairs(DJ.Engine:GetPrerequisiteChain(214)) do
        if id ~= 214 and not shared[id] then extras[#extras + 1] = id end
    end
    if #extras > 0 then
        self:Text(page, L["Red Silk Bandanas - Additional prerequisites"], "GameFontNormal")
        local nextSilk = DJ.Engine:FirstStep(214)
        for _, id in ipairs(extras) do
            self:Row(page, id, chainBody(id, id == nextSilk), function() UI:Quest(id) end, id == nextSilk, 28)
        end
    end
end

function UI:OpposingQuestFaction(d)
    local playerFaction = DJ.Engine:Faction()
    local other = playerFaction == "Alliance" and "Horde" or playerFaction == "Horde" and "Alliance"
    if not other or not d.questDataAvailable then return end
    local found = false
    for _, list in ipairs({d.targets or {}, d.during or {}}) do
        for _, id in ipairs(list) do
            local q = DJ.Data:GetQuest(id)
            if q and q.countsForDungeon ~= false and DJ.Client:IsQuestAvailable(id) then
                if q.faction ~= other then return end
                found = true
            end
        end
    end
    return found and other or nil
end

function UI:RenderPreparation(page)
    local key = self.selectedDungeon
    local d = DJ.Data:GetDungeon(key)
    if page.questBox and page.questBox.factionMark then page.questBox.factionMark:Hide() end
    if not d or not DJ.Client:IsContentAvailable(d) or d.hidden then
        self:Text(page, L["Content data unavailable"])
        return
    end

    local summary = DJ.Engine:Summary(key)
    local summaryText = DJ.Engine:QuestSummaryText(key, summary)
    local headerLines = {{text = self:FormatLevelLine(d)}}
    if summaryText and summaryText ~= "" then
        headerLines[#headerLines + 1] = {text = summaryText}
    end

    if not page.dungeonHeader then
        page.dungeonHeader = {content = page.frame}
        page.questBox = CreateFrame("Frame", nil, page.frame)
        self:Backdrop(page.questBox, true)
        page.questBox:SetFrameLevel(page.frame:GetFrameLevel())
        local mark = page.questBox:CreateTexture(nil, "BORDER")
        page.questBox.factionMark = mark
        mark:SetPoint("CENTER", page.questBox, "CENTER", 0, 0)
        mark:SetAlpha(0.10)
        mark:Hide()
        page.questBox:HookScript("OnSizeChanged", function(box)
            local size = math.max(1, math.min(box:GetWidth() - 24, box:GetHeight() - 24))
            box.factionMark:SetSize(size, size)
        end)
    end

    local headerPage = page.dungeonHeader
    headerPage.width = page.frame:GetWidth() + 4
    self:Begin(headerPage)
    local header = self:Header(headerPage, Tr(d.name), headerLines, 92)
    if not header.background then
        header.background = header:CreateTexture(nil, "BORDER")
        header.background:SetPoint("TOPLEFT", 4, -4)
        header.background:SetPoint("BOTTOMRIGHT", -4, 4)
        header.shade = header:CreateTexture(nil, "ARTWORK")
        header.shade:SetTexture("Interface\\Buttons\\WHITE8X8")
        header.shade:SetPoint("TOPLEFT", 4, -4)
        header.shade:SetPoint("BOTTOMRIGHT", -4, 4)
        if header.shade.SetGradientAlpha then
            pcall(header.shade.SetGradientAlpha, header.shade, "HORIZONTAL", 0, 0, 0, 0.78, 0, 0, 0, 0.18)
        else
            Compat.SetColorTexture(header.shade, 0, 0, 0, 0.45)
        end
        header:HookScript("OnSizeChanged", function(self) UI:CropDungeonBackground(self) end)
    end
    if not header.favBtn then
        header.favBtn = CreateFrame("Button", nil, header)
        header.favBtn:SetSize(22, 22)
        header.favBtn:SetPoint("TOPRIGHT", -10, -10)
        header.favBtn.tex = header.favBtn:CreateTexture(nil, "OVERLAY")
        header.favBtn.tex:SetAllPoints()
        header.favBtn.tex:SetTexture("Interface\\AddOns\\DungeonJourney\\Media\\FavouriteStar")
        header.favBtn:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    end
    if not header.mapBtn then
        header.mapBtn = UI:JournalButton(header, 92, 22)
    end
    header.mapBtn:ClearAllPoints()
    header.mapBtn:SetPoint("RIGHT", header.favBtn, "LEFT", -6, 0)

    local isFav = self:IsFavourite(key)
    header.favBtn:SetFrameLevel(header:GetFrameLevel() + 6)
    if isFav then
        header.favBtn.tex:SetVertexColor(1.0, 0.85, 0.20, 1.0)
        header.favBtn:SetAlpha(1.0)
    else
        header.favBtn.tex:SetVertexColor(0.85, 0.78, 0.60, 0.42)
        header.favBtn:SetAlpha(0.80)
    end
    local favKey = key
    header.favBtn:SetScript("OnClick", function() UI:ToggleFavourite(favKey) end)
    local favTipTitle, favTipBody = self:FavouriteTooltipInfo(key)
    self:Tooltip(header.favBtn, favTipTitle, favTipBody)

    local hasMap = d.atlasMaps and #d.atlasMaps > 0
    Compat.SetShown(header.mapBtn, hasMap)
    if hasMap then
        header.mapBtn:SetText(L["Dungeon Map"])
        header.mapBtn:SetScript("OnClick", function() UI:ShowMap(key, 1) end)
    end
    local hdrW = header:GetWidth()
    if not hdrW or hdrW < 180 then hdrW = math.max(240, (page.width or 420) - 16) end
    header.title:SetWidth(math.max(120, hdrW - (hasMap and 148 or 50)))

    header.customTexCoord = nil
    header.backgroundAspect = nil
    header.background:Hide()
    header.shade:Hide()
    header.background:SetTexture(nil)
    local artTex = d.homeArt or (d.artwork and d.artwork.texture)
    if DJ.Features.artwork and artTex then
        local ok, loaded = pcall(header.background.SetTexture, header.background, artTex)
        if ok and loaded then
            header.customTexCoord = d.homeTexCoord or (d.artwork and d.artwork.texCoord)
            header.backgroundAspect = (d.artwork and d.artwork.aspect) or (4 / 3)
            self:CropDungeonBackground(header)
            header.background:Show()
            header.shade:Show()
        end
    end

    local questTop = 8 + header:GetHeight() + 10
    page.questBox:ClearAllPoints()
    page.questBox:SetPoint("TOPLEFT", 8, -questTop)
    page.questBox:SetPoint("BOTTOMRIGHT", -8, 0)

    local faction = self:OpposingQuestFaction(d)
    local mark = page.questBox.factionMark
    if faction then
        local size = math.max(1, math.min(page.questBox:GetWidth() - 24, page.questBox:GetHeight() - 24))
        mark:SetSize(size, size)
        mark:SetTexture("Interface\\AddOns\\DungeonJourney\\Media\\" .. faction .. ".tga")
        mark:Show()
    else
        mark:Hide()
    end

    page.scroll:ClearAllPoints()
    page.scroll:SetPoint("TOPLEFT", page.questBox, "TOPLEFT", 0, -8)
    page.scroll:SetPoint("BOTTOMRIGHT", page.questBox, "BOTTOMRIGHT", -28, 8)
    if page.topFade then page.topFade:Hide() end
    if page.bottomFade then page.bottomFade:Hide() end
    if page.dungeonKey ~= key then page.scroll:SetVerticalScroll(0) end
    page.dungeonKey = key

    local shownNoQuests = summary.total == 0
    if d.questDataAvailable then
        local groups = {not_picked_up = {}, picked_up = {}, completed = {}, handed_in = {}, picked_up_in_dungeon = {}}
        local shared = key == "deadmines" and hasDefiasSteps() and DJ.Engine:IsRelevant(166) and DJ.Engine:IsRelevant(214)
        if shared then self:RenderDefiasBlock(page) end
        for _, id in ipairs(d.targets or {}) do
            if not (shared and (id == 166 or id == 214)) then add(groups, id) end
        end
        for _, id in ipairs(d.during or {}) do add(groups, id) end
        local any = shared
        for _, group in ipairs(groupOrder) do
            if #groups[group] > 0 then
                any = true
                self:Text(page, L[groupLabels[group]], "GameFontNormal")
                for _, id in ipairs(groups[group]) do
                    local chained = DJ.Engine:HasPrerequisiteChain(id)
                    local body = DJ.Engine:QuestLine(id) .. (chained and (self.expandedChains and self.expandedChains[id] and "  v" or "  >") or "")
                    self:Row(page, id, body, chained and function() UI:TogglePrerequisites(id) end or function() UI:Quest(id) end)
                    if chained and self.expandedChains and self.expandedChains[id] then
                        self:RenderInlineChain(page, id)
                    end
                end
            end
        end
        if not any and not shownNoQuests then self:Text(page, L["No quests for your faction"]) end
    else
        self:Text(page, L["No quests for your faction"], "GameFontHighlightSmall")
    end
end

function UI:RenderBossPane(page, key)
    local d = key and DJ.Data:GetDungeon(key)
    self:Text(page, L["Bosses & Loot"], "GameFontNormalLarge"):SetFont(DJ:Font("Fonts\\MORPHEUS.TTF"), 19, "OUTLINE")
    if not d or not DJ.Client:IsContentAvailable(d) or d.hidden then
        self:Text(page, L["No dungeon selected"])
        return
    end
    self:RenderBossSection(page, key)
end
