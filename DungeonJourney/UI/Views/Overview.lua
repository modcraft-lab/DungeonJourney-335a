local _, DJ = ...
local UI = DJ.UI
local L = DJ.L
local function Tr(text) return DJ:Tr(text) end

local EXP_CHOICES = {
    {key = "all",     label = "All",     width = 52},
    {key = "classic", label = "Classic", width = 70},
    {key = "tbc",     label = "TBC",     width = 44},
    {key = "wotlk",   label = "WotLK",   width = 56},
}

local KIND_CHOICES = {
    {key = "all",     label = "All Types",         width = 96},
    {key = "dungeon", label = "5-Player Dungeons", width = 114},
    {key = "raid",    label = "Raids",             width = 58},
}

function UI:GetSortedDungeonOrder()
    local order = DJ.Data and DJ.Data:GetDungeonOrder() or {}
    local sortOrder = DJ.db and DJ.db.filters and DJ.db.filters.sortOrder
    if sortOrder ~= "desc" then
        return order
    end
    local rev = {}
    for i = #order, 1, -1 do
        rev[#rev + 1] = order[i]
    end
    return rev
end

function UI:IsDungeonVisible(key, ignoreLootMatch)
    local d = DJ.Data:GetDungeon(key)
    local filters = DJ.db and DJ.db.filters
    if not d or not DJ.Client:IsContentAvailable(d) or d.hidden then return false end
    if filters then
        if filters.onlyFavourites and not self:IsFavourite(key) then
            return false
        end
        if filters.expansion and filters.expansion ~= "all" and d.expansion ~= filters.expansion then
            return false
        end
        if filters.instanceKind and filters.instanceKind ~= "all" and d.instanceKind ~= filters.instanceKind then
            return false
        end
        if filters.hideCompleted and (DJ.Completion:IsPrimaryJourneyComplete(key) or DJ.Completion:IsComplete(key)) then
            return false
        end
        if filters.hideOutOfLevelRange then
            local level = DJ.API.Player:GetLevel()
            if level < d.minLevel or level > d.maxLevel then return false end
        end
    end
    if not ignoreLootMatch and DJ.LootFilter then
        local lfDb = DJ.LootFilter:Settings()
        if lfDb.enabled and lfDb.onlyMatchingDungeons then
            if DJ.LootFilter:GetDungeonMatchCount(key) <= 0 then
                return false
            end
        end
    end
    local q = self.homeQuery and DJ:Lower(self.homeQuery):gsub("^%s+", ""):gsub("%s+$", "") or ""
    if q ~= "" then
        local hay = DJ:Lower(Tr(d.name) .. " " .. (d.name or "") .. " " .. Tr(d.zone or "") .. " " .. (d.zone or ""))
        if not hay:find(q, 1, true) then
            return false
        end
    end
    return true
end

local function ensureOverviewToolbar(page)
    if page.toolbar then return page.toolbar end
    local tb = CreateFrame("Frame", nil, page.frame)
    tb:SetPoint("TOPLEFT", 6, 0)
    tb:SetPoint("TOPRIGHT", -28, 0)
    tb:SetHeight(32)
    UI:StyleFilterToolbar(tb)
    page.toolbar = tb

    page.scroll:ClearAllPoints()
    page.scroll:SetPoint("TOPLEFT", 0, -38)
    page.scroll:SetPoint("BOTTOMRIGHT", -28, 0)

    -- Group 1: Expansion segmented pills
    tb.expBtns = {}
    local x = 7
    for i, ch in ipairs(EXP_CHOICES) do
        local b = UI:FilterPill(tb, ch.width, 22)
        b:SetPoint("LEFT", x, 0)
        b.choice = ch
        local val = ch.key
        b:SetScript("OnClick", function()
            DJ.db.filters.expansion = val
            UI:Refresh()
        end)
        tb.expBtns[i] = b
        x = x + ch.width + 2
    end

    -- Subtle divider between Expansion and Toggle filters
    UI:ToolbarDivider(tb, "LEFT", x + 5, 0, 18)
    x = x + 13

    -- Group 2: Quick filter toggles
    tb.favBtn = UI:FilterPill(tb, 102, 22)
    tb.favBtn:SetPoint("LEFT", x, 0)
    tb.favBtn:SetScript("OnClick", function()
        DJ.db.filters.onlyFavourites = not DJ.db.filters.onlyFavourites
        UI:Refresh()
    end)
    x = x + 106

    tb.hideDoneBtn = UI:FilterPill(tb, 124, 22)
    tb.hideDoneBtn:SetPoint("LEFT", x, 0)
    tb.hideDoneBtn:SetScript("OnClick", function()
        DJ.db.filters.hideCompleted = not DJ.db.filters.hideCompleted
        UI:Refresh()
    end)
    x = x + 128

    tb.withLootBtn = UI:FilterPill(tb, 84, 22)
    tb.withLootBtn:SetPoint("LEFT", x, 0)
    tb.withLootBtn:SetScript("OnClick", function()
        if not DJ.LootFilter then return end
        local lfDb = DJ.LootFilter:Settings()
        if not lfDb.enabled then
            lfDb.enabled = true
            lfDb.onlyMatchingDungeons = true
        else
            lfDb.onlyMatchingDungeons = not lfDb.onlyMatchingDungeons
        end
        UI:RefreshLootFilterWindow()
        if UI.UpdateTabs then UI:UpdateTabs() end
        UI:Refresh()
    end)
    x = x + 88

    -- Subtle divider between Toggles and Level Sort
    UI:ToolbarDivider(tb, "LEFT", x + 3, 0, 18)
    x = x + 11

    -- Group 3: Level / Difficulty Sort Direction Toggle (Asc / Desc) with native 3.3.5a UI-SortArrow
    tb.sortBtn = UI:FilterPill(tb, 72, 22)
    tb.sortBtn:SetPoint("LEFT", x, 0)
    tb.sortBtn._djLabel:ClearAllPoints()
    tb.sortBtn._djLabel:SetPoint("LEFT", 7, 0)
    tb.sortBtn._djLabel:SetPoint("RIGHT", -20, 0)
    tb.sortBtn._djLabel:SetJustifyH("CENTER")
    tb.sortBtn.arrow = tb.sortBtn:CreateTexture(nil, "OVERLAY")
    tb.sortBtn.arrow:SetSize(10, 10)
    tb.sortBtn.arrow:SetPoint("RIGHT", -7, 0)
    tb.sortBtn.arrow:SetTexture("Interface\\Buttons\\UI-SortArrow")
    tb.sortBtn:SetScript("OnClick", function()
        DJ.db.filters.sortOrder = (DJ.db.filters.sortOrder == "desc") and "asc" or "desc"
        UI:Refresh()
    end)

    -- Group 4: Instance Kind segmented pills (right-aligned)
    tb.kindBtns = {}
    local rx = -7
    for i = #KIND_CHOICES, 1, -1 do
        local ch = KIND_CHOICES[i]
        local b = UI:FilterPill(tb, ch.width, 22)
        b:SetPoint("RIGHT", rx, 0)
        b.choice = ch
        local val = ch.key
        b:SetScript("OnClick", function()
            DJ.db.filters.instanceKind = val
            UI:Refresh()
        end)
        tb.kindBtns[i] = b
        rx = rx - ch.width - 2
    end
    UI:ToolbarDivider(tb, "RIGHT", rx - 5, 0, 18)

    return tb
end

function UI:RenderOverview(page)
    local filters = DJ.db.filters
    local tb = ensureOverviewToolbar(page)

    for _, b in ipairs(tb.expBtns) do
        b:SetText(L[b.choice.label])
        if (filters.expansion or "all") == b.choice.key then b:LockHighlight() else b:UnlockHighlight() end
    end
    tb.favBtn:SetText("|TInterface\\AddOns\\DungeonJourney\\Media\\FavouriteStar:12:12:0:0|t " .. L["Favourites"])
    if filters.onlyFavourites then tb.favBtn:LockHighlight() else tb.favBtn:UnlockHighlight() end

    tb.hideDoneBtn:SetText(L["Hide Completed"])
    if filters.hideCompleted then tb.hideDoneBtn:LockHighlight() else tb.hideDoneBtn:UnlockHighlight() end

    local lfDb = DJ.LootFilter and DJ.LootFilter:Settings()
    tb.withLootBtn:SetText(L["With Loot"])
    UI:Tooltip(tb.withLootBtn, L["With Loot"], L["Show only instances that drop items matching your active Loot Filter (Class, Spec & Equip Level)."])
    if lfDb and lfDb.enabled and lfDb.onlyMatchingDungeons then
        tb.withLootBtn:LockHighlight()
    else
        tb.withLootBtn:UnlockHighlight()
    end

    local isDesc = (filters.sortOrder == "desc")
    tb.sortBtn:SetText(L["Lvl"])
    if isDesc then
        tb.sortBtn.arrow:SetTexCoord(0, 0.5625, 0, 1.0)
        tb.sortBtn.arrow:SetVertexColor(1.00, 0.86, 0.34, 1.0)
        tb.sortBtn:LockHighlight()
        UI:Tooltip(tb.sortBtn, L["Sort by Level"], L["Descending: highest level and endgame instances first. Click to sort lowest first."])
    else
        tb.sortBtn.arrow:SetTexCoord(0, 0.5625, 1.0, 0)
        tb.sortBtn.arrow:SetVertexColor(0.84, 0.78, 0.64, 0.95)
        tb.sortBtn:UnlockHighlight()
        UI:Tooltip(tb.sortBtn, L["Sort by Level"], L["Ascending: lowest level and entry instances first. Click to sort highest first."])
    end

    for _, b in ipairs(tb.kindBtns) do
        b:SetText(L[b.choice.label])
        if (filters.instanceKind or "all") == b.choice.key then b:LockHighlight() else b:UnlockHighlight() end
    end

    local width = math.floor((page.width - 20 - 12) / 2)
    local top = 2
    local visible = 0
    for _, key in ipairs(self:GetSortedDungeonOrder()) do
        if self:IsDungeonVisible(key) then
            visible = visible + 1
            local column = (visible - 1) % 2
            local card = self:DungeonCard(page, key, {x = 8 + column * (width + 12), y = top, width = width})
            if column == 1 then
                top = top + card:GetHeight() + 12
            end
        end
    end
    if visible % 2 == 1 then top = top + 120 + 12 end
    if visible == 0 then
        self:Text(page, L["No dungeons match the current filters."])
    else
        page.y = top
    end
end
