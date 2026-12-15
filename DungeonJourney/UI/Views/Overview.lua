local _, DJ = ...
local UI = DJ.UI
local L = DJ.L
local function Tr(text) return DJ:Tr(text) end

local EXP_CHOICES = {
    {key = "all",     label = "All Expansions", width = 108},
    {key = "classic", label = "Classic",        width = 72},
    {key = "tbc",     label = "TBC",            width = 50},
    {key = "wotlk",   label = "WotLK",          width = 58},
}

local KIND_CHOICES = {
    {key = "all",     label = "All Types",         width = 92},
    {key = "dungeon", label = "5-Player Dungeons", width = 118},
    {key = "raid",    label = "Raids",             width = 60},
}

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
    tb:SetPoint("TOPLEFT", 0, 0)
    tb:SetPoint("TOPRIGHT", -28, 0)
    tb:SetHeight(32)
    page.toolbar = tb

    page.scroll:ClearAllPoints()
    page.scroll:SetPoint("TOPLEFT", 0, -34)
    page.scroll:SetPoint("BOTTOMRIGHT", -28, 0)

    tb.expBtns = {}
    local x = 8
    for i, ch in ipairs(EXP_CHOICES) do
        local b = UI:JournalButton(tb, ch.width, 24)
        b:SetPoint("TOPLEFT", x, -2)
        b.choice = ch
        local val = ch.key
        b:SetScript("OnClick", function()
            DJ.db.filters.expansion = val
            UI:Refresh()
        end)
        tb.expBtns[i] = b
        x = x + ch.width + 4
    end

    x = x + 4
    tb.favBtn = UI:JournalButton(tb, 102, 24)
    tb.favBtn:SetPoint("TOPLEFT", x, -2)
    tb.favBtn:SetScript("OnClick", function()
        DJ.db.filters.onlyFavourites = not DJ.db.filters.onlyFavourites
        UI:Refresh()
    end)
    x = x + 106

    tb.hideDoneBtn = UI:JournalButton(tb, 122, 24)
    tb.hideDoneBtn:SetPoint("TOPLEFT", x, -2)
    tb.hideDoneBtn:SetScript("OnClick", function()
        DJ.db.filters.hideCompleted = not DJ.db.filters.hideCompleted
        UI:Refresh()
    end)
    x = x + 126

    tb.withLootBtn = UI:JournalButton(tb, 104, 24)
    tb.withLootBtn:SetPoint("TOPLEFT", x, -2)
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

    tb.kindBtns = {}
    local rx = 0
    for i = #KIND_CHOICES, 1, -1 do
        local ch = KIND_CHOICES[i]
        local b = UI:JournalButton(tb, ch.width, 24)
        b:SetPoint("TOPRIGHT", rx, -2)
        b.choice = ch
        local val = ch.key
        b:SetScript("OnClick", function()
            DJ.db.filters.instanceKind = val
            UI:Refresh()
        end)
        tb.kindBtns[i] = b
        rx = rx - ch.width - 4
    end

    return tb
end

function UI:RenderOverview(page)
    local filters = DJ.db.filters
    local tb = ensureOverviewToolbar(page)

    for _, b in ipairs(tb.expBtns) do
        b:SetText(L[b.choice.label])
        if (filters.expansion or "all") == b.choice.key then b:LockHighlight() else b:UnlockHighlight() end
    end
    tb.favBtn:SetText("|TInterface\\AddOns\\DungeonJourney\\Media\\FavouriteStar:13:13:0:0|t " .. L["Favourites"])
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

    for _, b in ipairs(tb.kindBtns) do
        b:SetText(L[b.choice.label])
        if (filters.instanceKind or "all") == b.choice.key then b:LockHighlight() else b:UnlockHighlight() end
    end

    local width = math.floor((page.width - 20 - 12) / 2)
    local top = 4
    local visible = 0
    for _, key in ipairs(DJ.Data:GetDungeonOrder()) do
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
