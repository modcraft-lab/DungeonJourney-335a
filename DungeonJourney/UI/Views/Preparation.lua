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
    self:Text(page, DJ:F("{1}/6 shared Defias pre-quests completed", completed) .. "  " .. (open and UI.icons.minus or UI.icons.plus), "GameFontHighlightSmall")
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
    headerPage.width = (page.frameWidth or page.frame:GetWidth()) + 4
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
                    local body = DJ.Engine:QuestLine(id) .. (chained and ("  " .. (self.expandedChains and self.expandedChains[id] and UI.icons.minus or UI.icons.plus)) or "")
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
    local ctrlPage = page
    local hf
    local hasRail = (page.hasBossRail == true) and d and DJ.Client:IsContentAvailable(d) and not d.hidden
    local paneW = page.paneWidth or ((page.frame and page.frame.GetWidth and page.frame:GetWidth()) or 436)
    if paneW < 200 then paneW = 436 end
    if page.frame then
        if not page.bossHeaderFrame then
            hf = CreateFrame("Frame", nil, page.frame)
            hf.bg = hf:CreateTexture(nil, "BACKGROUND")
            hf.bg:SetTexture("Interface\\Buttons\\WHITE8X8")
            hf.bg:SetAllPoints()
            hf.bg:SetVertexColor(0.075, 0.060, 0.042, 0.60)
            hf.rule = hf:CreateTexture(nil, "OVERLAY")
            hf.rule:SetTexture("Interface\\Buttons\\WHITE8X8")
            hf.rule:SetHeight(1)
            hf.rule:SetPoint("BOTTOMLEFT", 6, 0)
            hf.rule:SetPoint("BOTTOMRIGHT", -6, 0)
            hf.rule:SetVertexColor(0.55, 0.42, 0.20, 0.85)
            page.bossHeaderFrame = hf
            page.bossHeader = { content = hf }
        end
        hf = page.bossHeaderFrame
        ctrlPage = page.bossHeader
        local hdrLeft = hasRail and 45 or 4
        hf:ClearAllPoints()
        hf:SetPoint("TOPLEFT", hdrLeft, -4)
        hf:SetPoint("TOPRIGHT", -4, -4)
        ctrlPage.width = paneW - hdrLeft - 4
        hf:SetFrameLevel(page.frame:GetFrameLevel() + 10)
        hf:Show()
        self:Begin(ctrlPage)
        ctrlPage.y = 6
    end

    local hdrY = ctrlPage.y
    local fs = self:Text(ctrlPage, L["Bosses & Loot"], "GameFontNormalLarge")
    fs:SetFont(DJ:Font("Fonts\\MORPHEUS.TTF"), 19, "OUTLINE")
    if ctrlPage.y < hdrY + 26 then ctrlPage.y = hdrY + 26 end
    if d and DJ.Client:IsContentAvailable(d) and not d.hidden then
        local wideBtn = self:Take(ctrlPage, "wideLootToggleBtn", function(parent)
            local b = UI:FilterPill(parent, 114, 22)
            UI:SetButtonIcon(b, "RIGHT", "Interface\\ChatFrame\\ChatFrameExpandArrow", 13, 13, nil, 1.00, 0.86, 0.36, 0.95, 6)
            return b
        end)
        wideBtn:SetSize(114, 22)
        wideBtn:SetPoint("TOPLEFT", ctrlPage.width - 10 - 114, -(hdrY - 1))
        wideBtn:SetText(L["2 Columns"])
        wideBtn:UnlockHighlight()
        wideBtn:SetScript("OnClick", function() UI:SetWideLootMode(true) end)
        self:Tooltip(wideBtn, L["Wide Loot View"], L["Expand Bosses & Loot to full width with a boss list on the left and a 2-column loot grid on the right."])
        fs:SetWidth(math.max(120, ctrlPage.width - 140))
    end
    local scrollLeft = hasRail and 44 or 0
    if not d or not DJ.Client:IsContentAvailable(d) or d.hidden then
        if page.bossRail then page.bossRail:Hide() end
        if hf then
            local headerH = math.max(34, ctrlPage.y + 4)
            hf:SetHeight(headerH)
            page.scroll:ClearAllPoints()
            page.scroll:SetPoint("TOPLEFT", 0, -(4 + headerH + 2))
            page.scroll:SetPoint("BOTTOMRIGHT", -28, 14)
        end
        self:Text(page, L["No dungeon selected"])
        return
    end
    self:RenderBossSection(page, key, hf and ctrlPage or nil)
    if hf then
        local headerH = math.max(36, ctrlPage.y + 3)
        hf:SetHeight(headerH)
        page.scroll:ClearAllPoints()
        page.scroll:SetPoint("TOPLEFT", scrollLeft, -(4 + headerH + 2))
        page.scroll:SetPoint("BOTTOMRIGHT", -28, 14)
    end
end

local function onWideBossRowEnter(self)
    if self._djIsAll then
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(DJ:F("All Bosses ({1})", self._djBossCount or 0), 1, 0.84, 0.28)
        GameTooltip:AddLine(L["Click: Show all bosses"], 0.35, 0.95, 0.48)
        GameTooltip:Show()
        return
    end
    if self._djBoss then
        UI:ShowBossTooltip(self, self._djBoss, self._djStats, L["Click: Show only this boss"])
    end
end

local function onWideBossRowLeave()
    GameTooltip:Hide()
end

function UI:RenderWideLoot(wf, key)
    if not wf then return end
    local d = key and DJ.Data:GetDungeon(key)
    local banner = wf.banner

    banner.title:SetFont(DJ:Font("Fonts\\MORPHEUS.TTF"), 19, "OUTLINE")
    wf.splitBtn:SetText(L["Quests + Loot"])
    if not wf.splitBtn.iconTex then
        self:SetButtonIcon(wf.splitBtn, "LEFT", "Interface\\MoneyFrame\\Arrow-Left-Up", 12, 12, nil, 1.00, 0.86, 0.36, 1.0, 7)
    end
    self:Tooltip(wf.splitBtn, L["Quests + Loot"], L["Return to split Quests + Loot view."])

    if not d or not DJ.Client:IsContentAvailable(d) or d.hidden then
        banner.title:SetText(L["No dungeon selected"])
        banner.sub:SetText("")
        banner.background:Hide()
        banner.shade:Hide()
        Compat.SetShown(wf.mapBtn, false)
        Compat.SetShown(wf.favBtn, false)
        Compat.SetShown(wf.lfBtn, false)
        Compat.SetShown(wf.qsBtn, false)
        for i = 1, #wf.modeBtns do wf.modeBtns[i]:Hide() end
        for i = 1, #wf.bossRows do wf.bossRows[i]:Hide() end
        wf.bossContent:SetHeight(1)
        wf.bossScroll:SetVerticalScroll(0)
        self:UpdateScrollVisibility({ scroll = wf.bossScroll, content = wf.bossContent })
        self:Begin(wf.lootArea)
        self:Text(wf.lootArea, L["No dungeon selected"])
        self:Finish(wf.lootArea)
        return
    end

    -- Top dungeon banner (artwork + title + map/fav/split buttons)
    banner.title:SetWidth(576)
    banner.title:SetText(Tr(d.name))
    banner.sub:SetWidth(576)
    banner.sub:SetText(self:FormatLevelLine(d))

    banner.customTexCoord = nil
    banner.backgroundAspect = nil
    banner.background:Hide()
    banner.shade:Hide()
    banner.background:SetTexture(nil)
    local artTex = d.homeArt or (d.artwork and d.artwork.texture)
    if DJ.Features.artwork and artTex then
        local ok, loaded = pcall(banner.background.SetTexture, banner.background, artTex)
        if ok and loaded then
            banner.customTexCoord = d.homeTexCoord or (d.artwork and d.artwork.texCoord)
            banner.backgroundAspect = (d.artwork and d.artwork.aspect) or (4 / 3)
            self:CropDungeonBackground(banner)
            banner.background:Show()
            banner.shade:Show()
        end
    end

    local isFav = self:IsFavourite(key)
    Compat.SetShown(wf.favBtn, true)
    if isFav then
        wf.favBtn.tex:SetVertexColor(1.0, 0.85, 0.20, 1.0)
        wf.favBtn:SetAlpha(1.0)
    else
        wf.favBtn.tex:SetVertexColor(0.85, 0.78, 0.60, 0.42)
        wf.favBtn:SetAlpha(0.80)
    end
    local favKey = key
    wf.favBtn:SetScript("OnClick", function() UI:ToggleFavourite(favKey) end)
    local favTipTitle, favTipBody = self:FavouriteTooltipInfo(key)
    self:Tooltip(wf.favBtn, favTipTitle, favTipBody)

    local hasMap = d.atlasMaps and #d.atlasMaps > 0
    Compat.SetShown(wf.mapBtn, hasMap)
    if hasMap then
        wf.mapBtn:SetText(L["Dungeon Map"])
        wf.mapBtn:SetScript("OnClick", function() UI:ShowMap(key, 1) end)
    end

    -- Control toolbar: Difficulty tabs (left) + Loot Filter & Query Server (right)
    local activeMode, modes = self:ActiveLootMode(key)
    local mx = 6
    for i, m in ipairs(modes) do
        local b = wf.modeBtns[i]
        if not b then
            b = self:FilterPill(wf.toolbar, 86, 22)
            wf.modeBtns[i] = b
        end
        local btnW = (#modes <= 2) and 112 or 96
        b:ClearAllPoints()
        b:SetSize(btnW, 22)
        b:SetPoint("LEFT", mx, 0)
        b:SetText(self:ModeTabLabel(key, m))
        if m == activeMode then b:LockHighlight() else b:UnlockHighlight() end
        local modeVal = m
        b:SetScript("OnClick", function() UI:SetLootMode(key, modeVal) end)
        b:Show()
        mx = mx + btnW + 4
    end
    for i = #modes + 1, #wf.modeBtns do
        wf.modeBtns[i]:Hide()
    end

    if DJ.LootFilter then
        Compat.SetShown(wf.lfBtn, true)
        Compat.SetShown(wf.qsBtn, true)
        wf.lfBtn:SetText(DJ.LootFilter:ButtonSummary())
        if DJ.LootFilter:Settings().enabled then wf.lfBtn:LockHighlight() else wf.lfBtn:UnlockHighlight() end

        local queryOn = Compat.IsAutoQueryEnabled()
        local warmerOn = DJ.LootFilter.warmer and DJ.LootFilter.warmer.running
        if warmerOn then
            local w = DJ.LootFilter.warmer
            wf.qsBtn:SetText("|cffffd100" .. DJ:F("Caching {1}/{2}...", w.done or 0, w.total or 0) .. "|r")
            wf.qsBtn:LockHighlight()
        elseif queryOn then
            wf.qsBtn:SetText("|cff58f078" .. L["Query: ON"] .. "|r")
            wf.qsBtn:LockHighlight()
        else
            wf.qsBtn:SetText(L["Query Server"])
            wf.qsBtn:UnlockHighlight()
        end
        local dKey = key
        wf.qsBtn:SetScript("OnClick", function(_, mouseButton)
            if mouseButton == "RightButton" then
                if DJ.LootFilter.warmer and DJ.LootFilter.warmer.running then
                    DJ.LootFilter:StopWarmer()
                    UI:Refresh()
                else
                    DJ.LootFilter:StartDungeonWarmer(dKey, function()
                        if UI.frame and UI.frame:IsShown() then UI:Refresh() end
                    end)
                    UI:Refresh()
                end
            else
                Compat.ToggleAutoQueryServer()
            end
        end)
        self:Tooltip(wf.qsBtn, L["Query Server"], L["Left-click: Toggle safe hover server query (like AtlasLoot). Right-click: Cache all items of this dungeon (~3 items/sec)."])
    else
        Compat.SetShown(wf.lfBtn, false)
        Compat.SetShown(wf.qsBtn, false)
    end

    -- Resolve visible bosses and active boss selection (defaults to 1st boss in wide mode)
    local visible = self:VisibleBossEntries(key, activeMode)
    local selBoss = self:ResolveSelectedBoss(key, visible, true)

    -- Populate left scrollable boss sidebar
    local bossRowW = 214
    local by = 4
    local rowIdx = 0
    wf.bossRowOffsets = {}

    local function acquireBossRow()
        rowIdx = rowIdx + 1
        local row = wf.bossRows[rowIdx]
        if not row then
            row = CreateFrame("Button", nil, wf.bossContent)
            row.edge = row:CreateTexture(nil, "BACKGROUND")
            row.edge:SetTexture("Interface\\Buttons\\WHITE8X8")
            row.edge:SetAllPoints()
            row.fill = row:CreateTexture(nil, "BORDER")
            row.fill:SetTexture("Interface\\Buttons\\WHITE8X8")
            row.fill:SetPoint("TOPLEFT", 1, -1)
            row.fill:SetPoint("BOTTOMRIGHT", -1, 1)

            row.iconBorder = row:CreateTexture(nil, "ARTWORK")
            row.iconBorder:SetTexture("Interface\\Buttons\\WHITE8X8")
            row.iconBorder:SetSize(28, 28)
            row.iconBorder:SetPoint("LEFT", 6, 0)

            row.icon = row:CreateTexture(nil, "OVERLAY")
            row.icon:SetPoint("TOPLEFT", row.iconBorder, "TOPLEFT", 1, -1)
            row.icon:SetPoint("BOTTOMRIGHT", row.iconBorder, "BOTTOMRIGHT", -1, 1)

            row.title = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            row.title:SetJustifyH("LEFT")
            row.title:SetHeight(14)

            row.sub = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            row.sub:SetJustifyH("LEFT")
            row.sub:SetHeight(12)

            row.wishPip = row:CreateTexture(nil, "OVERLAY")
            row.wishPip:SetSize(13, 13)
            row.wishPip:SetPoint("RIGHT", -6, 0)
            row.wishPip:SetTexture("Interface\\AddOns\\DungeonJourney\\Media\\FavouriteStar")
            row.wishPip:SetVertexColor(1.0, 0.85, 0.20, 1.0)

            row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
            row:EnableMouseWheel(true)
            row:SetScript("OnMouseWheel", function(_, delta) UI:ScrollBy(wf.bossScroll, wf.bossContent, -delta * 44) end)
            row:SetScript("OnEnter", onWideBossRowEnter)
            row:SetScript("OnLeave", onWideBossRowLeave)
            wf.bossRows[rowIdx] = row
        end
        row:ClearAllPoints()
        row:Show()
        return row
    end

    if #visible >= 2 then
        local allRow = acquireBossRow()
        local isAll = (selBoss == 0)
        allRow:SetPoint("TOPLEFT", 2, -by)
        allRow:SetSize(bossRowW, 28)
        allRow.iconBorder:Hide()
        allRow.icon:Hide()
        allRow.sub:Hide()
        allRow.wishPip:Hide()
        allRow.title:ClearAllPoints()
        allRow.title:SetPoint("LEFT", 10, 0)
        allRow.title:SetWidth(bossRowW - 20)
        allRow.title:SetText(DJ:F("All Bosses ({1})", #visible))
        if isAll then
            allRow.edge:SetVertexColor(0.95, 0.78, 0.28, 1.0)
            allRow.fill:SetVertexColor(0.20, 0.145, 0.06, 0.96)
            allRow.title:SetTextColor(1.00, 0.88, 0.36)
        else
            allRow.edge:SetVertexColor(0.38, 0.29, 0.16, 0.85)
            allRow.fill:SetVertexColor(0.095, 0.078, 0.056, 0.94)
            allRow.title:SetTextColor(0.86, 0.82, 0.72)
        end
        allRow._djIsAll = true
        allRow._djBoss = nil
        allRow._djStats = nil
        allRow._djBossCount = #visible
        allRow:SetScript("OnClick", function()
            UI.selectedBoss = UI.selectedBoss or {}
            UI.selectedBoss[key] = 0
            UI:Refresh()
        end)
        by = by + 33
    end

    for _, entry in ipairs(visible) do
        local row = acquireBossRow()
        local isSel = (selBoss == entry.bi)
        local st = entry.stats
        wf.bossRowOffsets[entry.bi] = by

        row:SetPoint("TOPLEFT", 2, -by)
        row:SetSize(bossRowW, 38)
        row.iconBorder:Show()
        row.icon:Show()
        row.sub:Show()

        local iconPath, isRound = DJ.BossArt:IconForBoss(entry.boss)
        row.icon:SetTexture(iconPath)
        if isRound then
            row.icon:SetTexCoord(0.06, 0.94, 0.06, 0.94)
        else
            row.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        end

        local muted = (not isSel) and st.filterOn and (st.matched == 0)
        row.icon:SetDesaturated(muted)
        row.icon:SetAlpha(muted and 0.45 or 1.0)

        if isSel then
            row.edge:SetVertexColor(0.98, 0.82, 0.28, 1.0)
            row.fill:SetVertexColor(0.20, 0.145, 0.06, 0.96)
            row.iconBorder:SetVertexColor(1.00, 0.84, 0.28, 1.0)
            row.title:SetTextColor(1.00, 0.88, 0.36)
        elseif st.wishCount > 0 or st.bisCount > 0 then
            row.edge:SetVertexColor(0.62, 0.48, 0.20, 0.90)
            row.fill:SetVertexColor(0.115, 0.092, 0.056, 0.95)
            row.iconBorder:SetVertexColor(0.84, 0.68, 0.24, 0.95)
            row.title:SetTextColor(0.95, 0.90, 0.78)
        elseif muted then
            row.edge:SetVertexColor(0.22, 0.17, 0.11, 0.65)
            row.fill:SetVertexColor(0.068, 0.056, 0.044, 0.85)
            row.iconBorder:SetVertexColor(0.28, 0.22, 0.14, 0.70)
            row.title:SetTextColor(0.54, 0.50, 0.44)
        else
            row.edge:SetVertexColor(0.34, 0.26, 0.14, 0.85)
            row.fill:SetVertexColor(0.092, 0.074, 0.052, 0.94)
            row.iconBorder:SetVertexColor(0.48, 0.37, 0.20, 0.90)
            row.title:SetTextColor(0.92, 0.88, 0.78)
        end

        local hasWish = st.wishCount > 0
        Compat.SetShown(row.wishPip, hasWish)
        local txtW = bossRowW - 44 - (hasWish and 18 or 4)
        row.title:ClearAllPoints()
        row.title:SetPoint("TOPLEFT", row.iconBorder, "TOPRIGHT", 6, 0)
        row.title:SetWidth(txtW)
        row.title:SetText(Tr(entry.boss.name))

        row.sub:ClearAllPoints()
        row.sub:SetPoint("BOTTOMLEFT", row.iconBorder, "BOTTOMRIGHT", 6, 0)
        row.sub:SetWidth(txtW)
        local subParts = {}
        if st.filterOn then
            local c = st.matched > 0 and "|cff58f078" or "|cff78746c"
            subParts[#subParts + 1] = c .. st.matched .. "|r|cff8c8474/" .. st.total .. "|r"
        else
            subParts[#subParts + 1] = "|cff9e9480" .. DJ:F("{1} drops", st.total) .. "|r"
        end
        if st.bisCount > 0 then
            subParts[#subParts + 1] = "|cffffd100BiS " .. st.bisCount .. "|r"
        end
        row.sub:SetText(table.concat(subParts, "  •  "))

        row._djIsAll = false
        row._djBoss = entry.boss
        row._djStats = st
        local clickBi = entry.bi
        row:SetScript("OnClick", function()
            UI.selectedBoss = UI.selectedBoss or {}
            UI.selectedBoss[key] = clickBi
            if UI.collapsedBosses and UI.collapsedBosses[key] then
                UI.collapsedBosses[key][clickBi] = nil
            end
            UI:Refresh()
        end)
        by = by + 41
    end

    for i = rowIdx + 1, #wf.bossRows do
        wf.bossRows[i]:Hide()
    end
    local bossContentH = math.max(1, by + 6)
    wf.bossContent:SetHeight(bossContentH)
    if wf._lastBossKey ~= key then
        wf.bossScroll:SetVerticalScroll(0)
        wf._lastBossKey = key
    end
    local maxB = math.max(0, math.floor(bossContentH - (wf.bossScroll:GetHeight() or 0) + 0.5))
    local clampedB = math.floor(math.min(wf.bossScroll:GetVerticalScroll() or 0, maxB) + 0.5)
    local bBar = _G["DungeonJourneyWideBossScrollScrollBar"]
    if bBar and bBar.SetMinMaxValues then
        bBar:SetMinMaxValues(0, maxB)
        bBar:SetValue(clampedB)
    end
    wf.bossScroll:SetVerticalScroll(clampedB)
    self:UpdateScrollVisibility({ scroll = wf.bossScroll, content = wf.bossContent })

    -- Populate right 2-column loot grid
    local lootArea = wf.lootArea
    local lootSig = tostring(key) .. ":" .. tostring(activeMode) .. ":" .. tostring(selBoss)
    if wf._lastLootSig ~= lootSig then
        local lBar = _G["DungeonJourneyWideLootScrollScrollBar"]
        if lBar and lBar.SetValue then lBar:SetValue(0) end
        lootArea.scroll:SetVerticalScroll(0)
        wf._lastLootSig = lootSig
    end

    self:Begin(lootArea)
    if #visible == 0 then
        self:Text(lootArea, L["No boss/loot data available yet for this dungeon."], "GameFontHighlightSmall")
    else
        self.collapsedBosses = self.collapsedBosses or {}
        local cmap = self.collapsedBosses[key] or {}
        if selBoss == 0 and #visible >= 3 then
            local barY = lootArea.y
            local collapsedCount = 0
            for _, v in ipairs(visible) do
                if cmap[v.bi] then collapsedCount = collapsedCount + 1 end
            end
            local allCollapsed = (collapsedCount == #visible)
            local sFs = self:Take(lootArea, "wideAllStatus", function(parent)
                local f = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                f:SetJustifyH("LEFT")
                return f
            end)
            sFs:SetPoint("TOPLEFT", 10, -(barY + 3))
            sFs:SetWidth(lootArea.width - 138)
            sFs:SetTextColor(0.78, 0.74, 0.64)
            sFs:SetText(DJ:F("Showing all bosses ({1})", #visible))
            local cBtn = self:Take(lootArea, "wideAllCollapseBtn", function(parent)
                return UI:FilterPill(parent, 116, 20)
            end)
            cBtn:SetSize(116, 20)
            cBtn:SetPoint("TOPLEFT", lootArea.width - 10 - 116, -barY)
            cBtn:UnlockHighlight()
            cBtn:SetText(allCollapsed and L["Expand All"] or L["Collapse All"])
            cBtn:SetScript("OnClick", function()
                UI.collapsedBosses = UI.collapsedBosses or {}
                UI.collapsedBosses[key] = UI.collapsedBosses[key] or {}
                local target = not allCollapsed
                for _, v in ipairs(visible) do
                    UI.collapsedBosses[key][v.bi] = target and true or nil
                end
                UI:Refresh()
            end)
            self:TrackCull(lootArea, sFs, barY, barY + 22)
            self:TrackCull(lootArea, cBtn, barY, barY + 22)
            lootArea.y = barY + 26
        end

        for _, entry in ipairs(visible) do
            if selBoss == 0 or selBoss == entry.bi then
                local canCollapse = (selBoss == 0) and (#visible >= 2)
                local bi = entry.bi
                self:BossEntry(lootArea, entry.boss, activeMode, key, {
                    bi = bi,
                    stats = entry.stats,
                    collapsible = canCollapse,
                    collapsed = canCollapse and (cmap[bi] == true) or false,
                    onToggle = canCollapse and function()
                        UI.collapsedBosses = UI.collapsedBosses or {}
                        UI.collapsedBosses[key] = UI.collapsedBosses[key] or {}
                        UI.collapsedBosses[key][bi] = not UI.collapsedBosses[key][bi]
                        UI:Refresh()
                    end or nil,
                    columns = 2,
                })
            end
        end
    end
    self:Finish(lootArea)
end
