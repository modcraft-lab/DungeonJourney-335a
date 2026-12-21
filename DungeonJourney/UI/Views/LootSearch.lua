local _, DJ = ...
local UI = DJ.UI
local L = DJ.L
local LF = DJ.LootFilter
local Compat = DJ.Compat
local function Tr(text) return DJ:Tr(text) end

-- Virtualized Loot Search and leveling gear finder for WoW 3.3.5a:
--  * Top toolbar with Expansion, Type, Search, equip-level brackets (1-80)
--    and Top-5 "Best Instances to Farm" jump buttons
--  * Fixed pool of 14 flat-texture row frames (no SetBackdrop)

local ROW_H = 44
local POOL_SIZE = 14

local QUALITY_HEX = {
    [0] = "|cff9d9d9d",
    [1] = "|cffffffff",
    [2] = "|cff1eff00",
    [3] = "|cff0070dd",
    [4] = "|cffa335ee",
    [5] = "|cffff8000",
    [6] = "|cffe6cc80",
    [7] = "|cff00ccff",
}

local QUALITY_BORDER = {
    [0] = {0.50, 0.50, 0.50},
    [1] = {0.75, 0.75, 0.75},
    [2] = {0.12, 0.90, 0.00},
    [3] = {0.00, 0.44, 0.87},
    [4] = {0.64, 0.21, 0.93},
    [5] = {1.00, 0.50, 0.00},
    [6] = {0.90, 0.80, 0.50},
    [7] = {0.00, 0.80, 1.00},
}

local MODE_TAGS = {
    normal = "Normal",
    heroic = "Heroic",
    ["10N"] = "10N",
    ["10H"] = "10H",
    ["25N"] = "25N",
    ["25H"] = "25H",
}

local EXP_QUICK = {
    {key = "all",     label = "All Expansions", width = 122},
    {key = "classic", label = "Classic",        width = 82},
    {key = "tbc",     label = "TBC",            width = 62},
    {key = "wotlk",   label = "WotLK",          width = 72},
}

local KIND_QUICK = {
    {key = "all",     label = "All Types",         width = 112},
    {key = "dungeon", label = "5-Player Dungeons", width = 122},
    {key = "raid",    label = "Raids",             width = 74},
}

local LVL_QUICK = {
    {lo = 0,  hi = 0,  isAll = true,    width = 48},
    {lo = 0,  hi = 0,  isPlayer = true, width = 72},
    {lo = 1,  hi = 19, text = "1–19",   width = 50},
    {lo = 20, hi = 29, text = "20–29",  width = 56},
    {lo = 30, hi = 39, text = "30–39",  width = 56},
    {lo = 40, hi = 49, text = "40–49",  width = 56},
    {lo = 50, hi = 59, text = "50–59",  width = 56},
    {lo = 60, hi = 60, text = "60",     width = 40},
    {lo = 61, hi = 69, text = "61–69",  width = 56},
    {lo = 70, hi = 70, text = "70",     width = 40},
    {lo = 71, hi = 79, text = "71–79",  width = 56},
    {lo = 80, hi = 80, text = "80",     width = 40},
}

local function onLootWishClick(self)
    local r = self._djResult
    if not r or not DJ.Wishlist then return end
    DJ.Wishlist:ToggleFromSearchResult(r)
end

local function onLootGoClick(self)
    local r = self._djResult
    if not r then return end
    if r.isCatalog then
        if UI.OpenCatalogEntry then
            UI:OpenCatalogEntry(r.catKey, r.entryId, r.pageIdx)
        else
            UI:Show("Catalog")
        end
    else
        if DJ.db and r.dungeonKey then
            DJ.db.lootMode = DJ.db.lootMode or {}
            DJ.db.lootMode[r.dungeonKey] = r.mode
        end
        UI:Prepare(r.dungeonKey)
    end
end

local function onFarmBtnClick(self)
    local dKey = self._djKey
    if not dKey then return end
    if DJ.db and self._djMode then
        DJ.db.lootMode = DJ.db.lootMode or {}
        DJ.db.lootMode[dKey] = self._djMode
    end
    UI:Prepare(dKey)
end

local function fitFarmButtonLabel(measureFS, name, suffix, maxTextW)
    local full = name .. suffix
    if not measureFS or not measureFS.GetStringWidth or not maxTextW or maxTextW <= 0 then
        return full
    end
    measureFS:SetText(full)
    if (measureFS:GetStringWidth() or 0) <= maxTextW then
        return full
    end
    -- Collect UTF-8 character end byte positions so Cyrillic glyphs are never split mid-character
    local ends = {}
    local pos, len = 1, #name
    while pos <= len do
        local b = name:byte(pos)
        local step = (b >= 240 and 4) or (b >= 224 and 3) or (b >= 192 and 2) or 1
        pos = math.min(len + 1, pos + step)
        ends[#ends + 1] = pos - 1
    end
    local lo, hi, best = 1, #ends, 0
    while lo <= hi do
        local mid = math.floor((lo + hi) / 2)
        local cand = name:sub(1, ends[mid]):gsub("%s+$", "") .. "..." .. suffix
        measureFS:SetText(cand)
        if (measureFS:GetStringWidth() or 0) <= maxTextW then
            best = mid
            lo = mid + 1
        else
            hi = mid - 1
        end
    end
    if best > 0 then
        return name:sub(1, ends[best]):gsub("%s+$", "") .. "..." .. suffix
    end
    return "..." .. suffix
end

local function createVirtualLootRow(parent)
    local f = CreateFrame("Frame", nil, parent)
    f.edge = f:CreateTexture(nil, "BACKGROUND")
    f.edge:SetTexture("Interface\\Buttons\\WHITE8X8")
    f.edge:SetAllPoints()

    f.fill = f:CreateTexture(nil, "BORDER")
    f.fill:SetTexture("Interface\\Buttons\\WHITE8X8")
    f.fill:SetPoint("TOPLEFT", 1, -1)
    f.fill:SetPoint("BOTTOMRIGHT", -1, 1)

    f.itemBtn = CreateFrame("Button", nil, f)
    f.itemBtn:SetSize(32, 32)
    f.itemBtn:SetPoint("LEFT", 8, 0)
    f.itemBtn.border = f.itemBtn:CreateTexture(nil, "ARTWORK")
    f.itemBtn.border:SetTexture("Interface\\Buttons\\WHITE8X8")
    f.itemBtn.border:SetAllPoints()
    f.itemBtn.icon = f.itemBtn:CreateTexture(nil, "OVERLAY")
    f.itemBtn.icon:SetPoint("TOPLEFT", 1, -1)
    f.itemBtn.icon:SetPoint("BOTTOMRIGHT", -1, 1)
    f.itemBtn.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    f.itemBtn:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")

    f.nameText = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    f.nameText:SetPoint("TOPLEFT", 48, -5)
    f.nameText:SetHeight(16)
    f.nameText:SetJustifyH("LEFT")

    f.subText = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    f.subText:SetPoint("TOPLEFT", 48, -23)
    f.subText:SetHeight(14)
    f.subText:SetJustifyH("LEFT")
    f.subText:SetTextColor(0.80, 0.75, 0.63)

    f.goBtn = UI:JournalButton(f, 112, 22)
    f.goBtn:SetPoint("RIGHT", -10, 0)
    f.goBtn:SetScript("OnClick", onLootGoClick)

    f.wishBtn = UI:CreateWishStarButton(f, 22)
    f.wishBtn:SetPoint("RIGHT", f.goBtn, "LEFT", -6, 0)
    f.wishBtn:SetScript("OnClick", onLootWishClick)
    return f
end

local function ensureLootSearchLayout(page)
    if page.toolbar then return page.toolbar end
    local tb = CreateFrame("Frame", nil, page.frame)
    tb:SetPoint("TOPLEFT", 4, 0)
    tb:SetPoint("TOPRIGHT", -28, 0)
    tb:SetHeight(146)
    UI:StyleFilterToolbar(tb)
    page.toolbar = tb

    page.scroll:ClearAllPoints()
    page.scroll:SetPoint("TOPLEFT", 0, -152)
    page.scroll:SetPoint("BOTTOMRIGHT", -28, 0)

    tb.headerTitle = tb:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    tb.headerTitle:SetPoint("TOPLEFT", 10, -4)
    tb.headerTitle:SetTextColor(1.00, 0.86, 0.34)

    tb.countLabel = tb:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    tb.countLabel:SetPoint("TOPRIGHT", -10, -7)
    tb.countLabel:SetJustifyH("RIGHT")
    tb.countLabel:SetTextColor(0.84, 0.80, 0.70)

    -- Row 1: Expansion & Dungeon/Raid filter pills
    tb.expBtns = {}
    local x = 8
    for i, ch in ipairs(EXP_QUICK) do
        local b = UI:FilterPill(tb, ch.width, 22)
        b:SetPoint("TOPLEFT", x, -26)
        b.choice = ch
        local val = ch.key
        b:SetScript("OnClick", function()
            DJ.db.filters.expansion = val
            UI:Refresh()
        end)
        tb.expBtns[i] = b
        x = x + ch.width + 3
    end

    tb.kindBtns = {}
    local rx = -8
    for i = #KIND_QUICK, 1, -1 do
        local ch = KIND_QUICK[i]
        local b = UI:FilterPill(tb, ch.width, 22)
        b:SetPoint("TOPRIGHT", rx, -26)
        b.choice = ch
        local val = ch.key
        b:SetScript("OnClick", function()
            DJ.db.filters.instanceKind = val
            UI:Refresh()
        end)
        tb.kindBtns[i] = b
        rx = rx - ch.width - 3
    end

    tb.catBtn = UI:FilterPill(tb, 106, 22)
    tb.catBtn:SetPoint("TOPRIGHT", rx - 4, -26)
    tb.catBtn:SetScript("OnClick", function()
        local db = LF:Settings()
        db.includeCatalog = not (db.includeCatalog ~= false)
        LF:InvalidateItemCache()
        UI:Refresh()
    end)
    local searchWrap = CreateFrame("Frame", nil, tb)
    searchWrap:SetSize(258, 24)
    searchWrap:SetPoint("TOPLEFT", 8, -54)
    searchWrap:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 10,
        insets = {left = 2, right = 2, top = 2, bottom = 2},
    })
    searchWrap:SetBackdropColor(0.04, 0.035, 0.03, 0.96)
    searchWrap:SetBackdropBorderColor(0.52, 0.40, 0.20, 1)

    local eb = CreateFrame("EditBox", nil, searchWrap)
    eb:SetPoint("TOPLEFT", 8, -3)
    eb:SetPoint("BOTTOMRIGHT", -8, 3)
    eb:SetAutoFocus(false)
    eb:SetFontObject("GameFontHighlightSmall")
    eb:SetMaxLetters(80)
    eb:SetScript("OnEnterPressed", function(edit)
        UI.lootQuery = edit:GetText()
        edit:ClearFocus()
        UI:Refresh()
    end)
    eb:SetScript("OnEscapePressed", function(edit) edit:ClearFocus() end)
    tb.searchBox = eb

    tb.searchBtn = UI:JournalButton(tb, 90, 24)
    tb.searchBtn:SetPoint("TOPLEFT", 274, -54)
    tb.searchBtn:SetScript("OnClick", function()
        UI.lootQuery = eb:GetText()
        eb:ClearFocus()
        UI:Refresh()
    end)

    tb.clearBtn = UI:JournalButton(tb, 90, 24)
    tb.clearBtn:SetPoint("TOPLEFT", 370, -54)
    tb.clearBtn:SetScript("OnClick", function()
        UI.lootQuery = ""
        eb:SetText("")
        eb:ClearFocus()
        UI:Refresh()
    end)

    tb.queryBtn = UI:JournalButton(tb, 152, 24)
    tb.queryBtn:SetPoint("TOPRIGHT", -270, -54)
    tb.queryBtn:SetScript("OnClick", function() Compat.ToggleAutoQueryServer() end)

    tb.cfgBtn = UI:JournalButton(tb, 260, 24)
    tb.cfgBtn:SetPoint("TOPRIGHT", -4, -54)
    tb.cfgBtn:SetScript("OnClick", function() UI:ToggleLootFilter() end)

    -- Row 3: Quick Character Equip-Level Brackets (1-80)
    tb.lvlLabel = tb:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    tb.lvlLabel:SetPoint("TOPLEFT", 8, -88)
    tb.lvlLabel:SetTextColor(0.92, 0.82, 0.50)

    tb.lvlBtns = {}
    local lx = 86
    for i, ch in ipairs(LVL_QUICK) do
        local b = UI:FilterPill(tb, ch.width, 20)
        b:SetPoint("TOPLEFT", lx, -84)
        b.choice = ch
        b:SetScript("OnClick", function()
            if ch.isAll then
                LF:SetReqLevelRange(0, 0)
            elseif ch.isPlayer then
                LF:SetPlayerLevelBracket()
            else
                local db = LF:Settings()
                if db.minReqLevel == ch.lo and db.maxReqLevel == ch.hi then
                    LF:SetReqLevelRange(0, 0)
                else
                    LF:SetReqLevelRange(ch.lo, ch.hi)
                end
            end
            UI:RefreshLootFilterWindow()
            if UI.UpdateTabs then UI:UpdateTabs() end
            UI:Refresh()
        end)
        tb.lvlBtns[i] = b
        lx = lx + ch.width + 4
    end

    -- Row 4: "Best Instances to Farm" One-Click Jump Strip
    tb.farmLabel = tb:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    tb.farmLabel:SetPoint("TOPLEFT", 8, -116)
    tb.farmLabel:SetTextColor(0.65, 0.94, 0.70)

    tb.farmMeasure = tb:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    if tb.farmMeasure.SetWordWrap then tb.farmMeasure:SetWordWrap(false) end
    tb.farmMeasure:Hide()

    tb.farmBtns = {}
    for i = 1, 5 do
        local fb = UI:JournalButton(tb, 166, 22)
        fb:SetPoint("TOPLEFT", 86 + (i - 1) * 170, -112)
        fb:SetScript("OnClick", onFarmBtnClick)
        fb:Hide()
        tb.farmBtns[i] = fb
    end

    -- Fixed pool of 14 virtual row frames, created once
    page.pool = page.pool or {}
    page.pool.lootResultRow = {}
    for i = 1, POOL_SIZE do
        local row = createVirtualLootRow(page.content)
        row:Hide()
        page.pool.lootResultRow[i] = row
    end

    return tb
end

local function updateVirtualRows(page, force)
    local results = page.virtualResults or {}
    local total = #results
    local pool = page.pool and page.pool.lootResultRow or {}
    if total == 0 then
        page._lastLootFirstIdx = nil
        for i = 1, #pool do pool[i]:Hide() end
        return
    end

    local vScroll = page.scroll:GetVerticalScroll() or 0
    local viewH = page.scroll:GetHeight() or 460
    local firstIdx = math.max(1, math.floor(vScroll / ROW_H) + 1)
    local rowW = page.width - 20
    if not force and page._lastLootFirstIdx == firstIdx and page._lastLootRowW == rowW then
        return
    end
    page._lastLootFirstIdx = firstIdx
    page._lastLootRowW = rowW
    local needed = math.min(#pool, math.ceil(viewH / ROW_H) + 2)

    for slot = 1, #pool do
        local row = pool[slot]
        local dataIdx = firstIdx + slot - 1
        local r = (slot <= needed) and results[dataIdx] or nil
        if not r then
            if row:IsShown() then row:Hide() end
        else
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", 8, -((dataIdx - 1) * ROW_H))
            row:SetSize(rowW, ROW_H - 3)
            row.nameText:SetWidth(rowW - 216)
            row.subText:SetWidth(rowW - 216)

            local isWished = (r.itemID and DJ.Wishlist and DJ.Wishlist:Has(r.itemID)) or false
            if r.isBiS then
                row.fill:SetVertexColor(0.16, 0.12, 0.05, 0.96)
                row.edge:SetVertexColor(0.95, 0.76, 0.22, 0.95)
            elseif isWished then
                row.fill:SetVertexColor(0.13, 0.11, 0.055, 0.96)
                row.edge:SetVertexColor(0.84, 0.68, 0.24, 0.95)
            else
                row.fill:SetVertexColor(0.088, 0.072, 0.052, 0.94)
                row.edge:SetVertexColor(0.34, 0.26, 0.14, 0.90)
            end

            row.wishBtn._djResult = r
            row.wishBtn._djWishItemID = r.itemID
            row.wishBtn._djWishIsDungeon = not r.isCatalog
            UI:PaintWishStar(row.wishBtn, isWished)

            local qb = QUALITY_BORDER[r.quality] or QUALITY_BORDER[3]
            row.itemBtn.border:SetVertexColor(qb[1], qb[2], qb[3], 0.92)
            row.itemBtn.icon:SetTexture(UI:ItemIcon(r.itemID))
            Compat.BindItemButton(row.itemBtn, r.item)

            local qHex = QUALITY_HEX[r.quality] or "|cffffffff"
            local bisBadge = ""
            if r.isBiS then
                local b = DJ.LootFilter and DJ.LootFilter.BiSBadgeText and DJ.LootFilter:BiSBadgeText(r.itemID, true)
                bisBadge = "  " .. (b or "|cffffd100[BiS]|r")
            end
            local ilvlTag
            if r.req and r.req > 0 and r.ilvl and r.ilvl > 0 then
                ilvlTag = "  |cffc0a868(" .. DJ:F("Lv {1}", r.req) .. " • iLvl " .. r.ilvl .. ")|r"
            elseif r.req and r.req > 0 then
                ilvlTag = "  |cffc0a868(" .. DJ:F("Lv {1}", r.req) .. ")|r"
            elseif r.ilvl and r.ilvl > 0 then
                ilvlTag = "  |cffc0a868(iLvl " .. r.ilvl .. ")|r"
            else
                ilvlTag = ""
            end
            row.nameText:SetText(qHex .. r.displayName .. "|r" .. bisBadge .. ilvlTag)
            row.goBtn._djResult = r

            if r.isCatalog then
                local catLabel = DJ:CatalogText(r.catName)
                local entLabel = DJ:CatalogText(r.entryName)
                local pgLabel = (r.pageLabel and r.pageLabel ~= "") and (" (" .. DJ:CatalogText(r.pageLabel) .. ")") or ""
                local notePart = (r.note and r.note ~= "") and ("  •  " .. DJ:CatalogText(r.note)) or ""
                row.subText:SetText("|cff88c4ff[" .. catLabel .. "]|r " .. entLabel .. pgLabel .. notePart)
                row.goBtn:SetText(L["Open Catalog"])
            else
                local slotPart = (r.slotText and r.slotText ~= "") and (Tr(r.slotText) .. "  •  ") or ""
                local modeLabel = L[MODE_TAGS[r.mode] or r.mode]
                row.subText:SetText(slotPart .. Tr(r.dungeonName) .. " (" .. modeLabel .. ") — " .. Tr(r.bossName))
                row.goBtn:SetText(L["Open Instance"])
            end

            if not row:IsShown() then row:Show() end
        end
    end
end

function UI:RenderLootSearch(page)
    local tb = ensureLootSearchLayout(page)
    local filters = DJ.db.filters
    local db = LF:Settings()

    tb.headerTitle:SetText(L["Loot Search & Spec Finder"])
    for _, b in ipairs(tb.expBtns) do
        b:SetText(L[b.choice.label])
        if (filters.expansion or "all") == b.choice.key then b:LockHighlight() else b:UnlockHighlight() end
    end
    for _, b in ipairs(tb.kindBtns) do
        b:SetText(L[b.choice.label])
        if (filters.instanceKind or "all") == b.choice.key then b:LockHighlight() else b:UnlockHighlight() end
    end
    if tb.catBtn then
        local incCat = (db.includeCatalog ~= false)
        tb.catBtn:SetText(incCat and ("|cff88d8ff" .. L["Catalog"] .. "|r") or L["Catalog"])
        UI:SetButtonIcon(tb.catBtn, "LEFT", "Interface\\Buttons\\UI-PlusButton-Up", 11, 11, nil,
            incCat and 0.55 or 0.78, incCat and 0.86 or 0.74, incCat and 1.00 or 0.64, 0.95, 5)
        if incCat then tb.catBtn:LockHighlight() else tb.catBtn:UnlockHighlight() end
        UI:Tooltip(tb.catBtn, L["Include Catalog"], L["Include Reputations, PvP, Tier/Emblem Sets, Professions, Collections & World Events in search results (including Tier 10 277 & Ashen Verdict BiS)."])
    end

    tb.searchBox:SetText(self.lootQuery or "")
    tb.searchBtn:SetText(L["Search"])
    tb.clearBtn:SetText(L["Clear"])
    local queryOn = Compat.IsAutoQueryEnabled()
    tb.queryBtn:SetText(queryOn and ("|cff58f078" .. L["Query: ON"] .. "|r") or L["Query Server"])
    if queryOn then tb.queryBtn:LockHighlight() else tb.queryBtn:UnlockHighlight() end
    UI:Tooltip(tb.queryBtn, L["Query Server"], L["Left-click: Toggle safe hover server query (like AtlasLoot). Rate-limited to ~3 items/sec to prevent Warmane disconnects."])
    tb.cfgBtn:SetText(LF:ButtonSummary())
    if db.enabled then tb.cfgBtn:LockHighlight() else tb.cfgBtn:UnlockHighlight() end

    -- Refresh Quick Equip-Level Bracket buttons
    tb.lvlLabel:SetText(L["Gear Lv:"])
    local hasLvl = LF:HasReqLevelFilter(db)
    local pLvl = (UnitLevel and tonumber(UnitLevel("player"))) or 80
    local pLo = (pLvl >= 80) and 80 or math.max(1, pLvl - 5)
    local pHi = (pLvl >= 80) and 80 or math.min(80, pLvl + 4)
    for _, b in ipairs(tb.lvlBtns) do
        local ch = b.choice
        if ch.isAll then
            b:SetText(L["All"])
            if not hasLvl then b:LockHighlight() else b:UnlockHighlight() end
        elseif ch.isPlayer then
            b:SetText(L["My Level"])
            if hasLvl and db.minReqLevel == pLo and db.maxReqLevel == pHi then b:LockHighlight() else b:UnlockHighlight() end
        else
            b:SetText(ch.text)
            if hasLvl and db.minReqLevel == ch.lo and db.maxReqLevel == ch.hi then b:LockHighlight() else b:UnlockHighlight() end
        end
    end

    local results, capped, topDungeons = LF:CollectMatchingLoot(self.lootQuery or "", 1500)
    page.virtualResults = results
    page._lastLootFirstIdx = nil
    page.onVirtualScroll = updateVirtualRows

    -- Refresh Top-5 "Best Instances to Farm" strip with dynamic button widths
    tb.farmLabel:SetText(L["Best to farm:"])
    if topDungeons and #topDungeons > 0 then
        tb.farmLabel:Show()
        local n = math.min(5, #topDungeons)
        local labelW = (tb.farmLabel.GetStringWidth and tb.farmLabel:GetStringWidth()) or 70
        local startX = math.max(76, math.ceil(labelW) + 18)
        local totalW = (tb.GetWidth and tb:GetWidth()) or 0
        if totalW < 400 then totalW = (page.width or 964) - 28 end
        local gap = 4
        local budget = math.max(300, totalW - startX - 4 - (n - 1) * gap)

        local names, suffixes, widths = {}, {}, {}
        local sumW = 0
        for i = 1, n do
            local entry = topDungeons[i]
            local dName = Tr(entry.name)
            local suf = " |cff58f078(" .. entry.count .. ")|r"
            names[i], suffixes[i] = dName, suf
            local nw = 150
            if tb.farmMeasure and tb.farmMeasure.GetStringWidth then
                tb.farmMeasure:SetText(dName .. suf)
                nw = math.max(72, math.ceil(tb.farmMeasure:GetStringWidth() or 120) + 18)
            end
            widths[i] = nw
            sumW = sumW + nw
        end

        -- Only trim the widest buttons if the combined row actually exceeds available width
        if sumW > budget then
            local excess = sumW - budget
            local minW = 76
            local guard = 0
            while excess > 0 and guard < 40 do
                guard = guard + 1
                local maxW = 0
                local secondW = minW
                local maxCount = 0
                for i = 1, n do
                    if widths[i] > maxW then
                        secondW = math.max(minW, maxW)
                        maxW = widths[i]
                        maxCount = 1
                    elseif widths[i] == maxW then
                        maxCount = maxCount + 1
                    elseif widths[i] > secondW then
                        secondW = widths[i]
                    end
                end
                if maxW <= minW then break end
                local step = math.min(maxW - secondW, math.ceil(excess / maxCount))
                if step <= 0 then break end
                for i = 1, n do
                    if widths[i] == maxW and excess > 0 then
                        local cut = math.min(step, excess, widths[i] - minW)
                        widths[i] = widths[i] - cut
                        excess = excess - cut
                    end
                end
            end
        end

        local cx = startX
        for i = 1, 5 do
            local fb = tb.farmBtns[i]
            local entry = (i <= n) and topDungeons[i] or nil
            if entry then
                local w = widths[i]
                local dObj = DJ.Data:GetDungeon(entry.key)
                fb:ClearAllPoints()
                fb:SetPoint("TOPLEFT", cx, -112)
                fb:SetWidth(w)
                fb:SetText(fitFarmButtonLabel(tb.farmMeasure, names[i], suffixes[i], w - 14))
                fb._djKey = entry.key
                fb._djMode = entry.mode
                if dObj then
                    UI:Tooltip(fb, names[i], UI:FormatLevelLine(dObj) .. "\n" .. DJ:F("Matching drops: {1}", entry.count))
                end
                fb:Show()
                cx = cx + w + gap
            else
                fb._djKey = nil
                fb._djMode = nil
                fb:Hide()
            end
        end
    else
        tb.farmLabel:Hide()
        for i = 1, 5 do
            local fb = tb.farmBtns[i]
            fb._djKey = nil
            fb._djMode = nil
            fb:Hide()
        end
    end

    if #results == 0 then
        tb.countLabel:SetText("")
        self:Text(page, L["No matching items found. Adjust Class/Spec/Stats in Loot Filter or broaden Expansion filters."])
        updateVirtualRows(page)
        return
    end

    local summaryLine = capped
        and DJ:F("Showing top {1} matching items (sorted by BiS & Item Level):", #results)
        or DJ:F("Found {1} matching items:", #results)
    tb.countLabel:SetText(summaryLine)

    page.y = #results * ROW_H
end
