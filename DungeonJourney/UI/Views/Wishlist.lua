local _, DJ = ...
local UI = DJ.UI
local L = DJ.L
local Compat = DJ.Compat
local function Tr(text) return DJ:Tr(text) end

-- Dedicated Per-Character Wishlist Tab for WoW 3.3.5a:
--  * Virtualized 14-row flat-texture list (60 FPS, zero SetBackdrop, zero idle OnUpdate)
--  * Unified view of both Dungeon/Raid drops and Catalog rewards (Reputations, PvP, Sets, Professions, Collections, Events)
--  * Live Reputation standing badge, local Equipped/Bags/Bank ownership status, 1-click Boss/Catalog jump,
--    and quick-jump strip of all wishlisted instances.

local ROW_H = 46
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

local STANDING_INFO = {
    [1] = {key = "Hated",      hex = "|cffcc2222"},
    [2] = {key = "Hostile",    hex = "|cffff3333"},
    [3] = {key = "Unfriendly", hex = "|cffee7722"},
    [4] = {key = "Neutral",    hex = "|cffe6cc4c"},
    [5] = {key = "Friendly",   hex = "|cff55ee55"},
    [6] = {key = "Honored",    hex = "|cff33dd77"},
    [7] = {key = "Revered",    hex = "|cff33ccff"},
    [8] = {key = "Exalted",    hex = "|cff00ffaa"},
}

local FILTER_BTNS = {
    {key = "all",     label = "All",              width = 58},
    {key = "dungeon", label = "Dungeons & Raids", width = 128},
    {key = "catalog", label = "Catalog",          width = 84},
    {key = "needed",  label = "Still Needed",     width = 104},
}

local function formatStanding(fid)
    if not fid or fid <= 0 or not GetFactionInfoByID then return nil end
    local ok, _, _, standingID, barMin, barMax, barValue = pcall(GetFactionInfoByID, fid)
    if not ok or not standingID or not STANDING_INFO[standingID] then return nil end
    local st = STANDING_INFO[standingID]
    local cur = (barValue or 0) - (barMin or 0)
    local cap = (barMax or 0) - (barMin or 0)
    local prog = (standingID < 8 and cap > 0) and (" " .. cur .. "/" .. cap) or ""
    return st.hex .. L[st.key] .. prog .. "|r"
end

local function fitChipLabel(measureFS, name, suffix, maxTextW)
    local full = name .. suffix
    if not measureFS or not measureFS.GetStringWidth or not maxTextW or maxTextW <= 0 then
        return full
    end
    measureFS:SetText(full)
    if (measureFS:GetStringWidth() or 0) <= maxTextW then
        return full
    end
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

local function onWishRemoveClick(self)
    local id = self._djWishItemID
    if not id or not DJ.Wishlist then return end
    DJ.Wishlist:Remove(id)
end

local function onWishGoClick(self)
    local r = self._djRow
    if not r or not r.primary then return end
    local p = r.primary
    if r.isCatalog then
        if UI.OpenCatalogEntry then
            UI:OpenCatalogEntry(p.catKey, p.entryId, p.pageIdx)
        else
            UI:Show("Catalog")
        end
    else
        if DJ.db and p.dungeonKey and p.mode then
            DJ.db.lootMode = DJ.db.lootMode or {}
            DJ.db.lootMode[p.dungeonKey] = p.mode
        end
        if p.bossIndex and UI.PrepareBoss then
            UI:PrepareBoss(p.dungeonKey, p.bossIndex)
        else
            UI:Prepare(p.dungeonKey)
        end
    end
end

local function onWishDungeonChipClick(self)
    local dKey = self._djKey
    if not dKey then return end
    if DJ.db and self._djMode then
        DJ.db.lootMode = DJ.db.lootMode or {}
        DJ.db.lootMode[dKey] = self._djMode
    end
    UI:Prepare(dKey)
end

local function createVirtualWishlistRow(parent)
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
    f.nameText:SetPoint("TOPLEFT", 48, -6)
    f.nameText:SetHeight(16)
    f.nameText:SetJustifyH("LEFT")

    f.subText = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    f.subText:SetPoint("TOPLEFT", 48, -24)
    f.subText:SetHeight(14)
    f.subText:SetJustifyH("LEFT")
    f.subText:SetTextColor(0.80, 0.75, 0.63)

    f.goBtn = UI:JournalButton(f, 114, 22)
    f.goBtn:SetPoint("RIGHT", -10, 0)
    f.goBtn:SetScript("OnClick", onWishGoClick)

    f.wishBtn = UI:CreateWishStarButton(f, 22)
    f.wishBtn:SetPoint("RIGHT", f.goBtn, "LEFT", -6, 0)
    f.wishBtn:SetScript("OnClick", onWishRemoveClick)
    return f
end

local function ensureWishlistLayout(page)
    if page.wishUI then return page.wishUI end
    local ui = {}
    page.wishUI = ui

    local tb = CreateFrame("Frame", nil, page.frame)
    tb:SetPoint("TOPLEFT", 4, 0)
    tb:SetPoint("TOPRIGHT", -28, 0)
    tb:SetHeight(88)
    UI:StyleFilterToolbar(tb)
    ui.tb = tb

    ui.title = tb:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    ui.title:SetPoint("TOPLEFT", 10, -4)
    ui.title:SetTextColor(1.00, 0.86, 0.34)

    ui.countLabel = tb:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    ui.countLabel:SetPoint("TOPRIGHT", -10, -7)
    ui.countLabel:SetJustifyH("RIGHT")
    ui.countLabel:SetTextColor(0.84, 0.80, 0.70)

    -- Row 1: Source filter pills + Action buttons
    ui.filterBtns = {}
    local fx = 8
    for i, ch in ipairs(FILTER_BTNS) do
        local b = UI:FilterPill(tb, ch.width, 22)
        b:SetPoint("TOPLEFT", fx, -26)
        b.choice = ch
        local val = ch.key
        b:SetScript("OnClick", function()
            UI.wishlistFilter = val
            UI:Refresh()
        end)
        ui.filterBtns[i] = b
        fx = fx + ch.width + 3
    end

    ui.clearBtn = UI:FilterPill(tb, 112, 22)
    ui.clearBtn:SetPoint("TOPRIGHT", -8, -26)
    ui.clearBtn:SetScript("OnClick", function()
        if not DJ.Wishlist or DJ.Wishlist:Count() == 0 then return end
        if ui.confirmClear then
            ui.confirmClear = false
            if ui.confirmTimer then ui.confirmTimer:Cancel(); ui.confirmTimer = nil end
            DJ.Wishlist:ClearAll()
        else
            ui.confirmClear = true
            ui.clearBtn:SetText("|cffff6644" .. L["Confirm Clear?"] .. "|r")
            ui.clearBtn:LockHighlight()
            if ui.confirmTimer then ui.confirmTimer:Cancel() end
            ui.confirmTimer = DJ.Timer.After(4.0, function()
                ui.confirmTimer = nil
                if ui.confirmClear then
                    ui.confirmClear = false
                    if UI.frame and UI.frame:IsShown() and UI.active == "Wishlist" then
                        UI:Refresh()
                    end
                end
            end)
        end
    end)

    ui.removeObtainedBtn = UI:FilterPill(tb, 152, 22)
    ui.removeObtainedBtn:SetPoint("RIGHT", ui.clearBtn, "LEFT", -5, 0)
    ui.removeObtainedBtn:SetScript("OnClick", function()
        if DJ.Wishlist then DJ.Wishlist:RemoveObtained() end
    end)

    ui.queryBtn = UI:FilterPill(tb, 142, 22)
    ui.queryBtn:SetPoint("RIGHT", ui.removeObtainedBtn, "LEFT", -5, 0)
    ui.queryBtn:SetScript("OnClick", function() Compat.ToggleAutoQueryServer() end)

    -- Row 2: Wishlisted Instances Quick-Jump Strip
    ui.stripLabel = tb:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    ui.stripLabel:SetPoint("TOPLEFT", 8, -58)
    ui.stripLabel:SetTextColor(1.00, 0.84, 0.34)

    ui.chipMeasure = tb:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    if ui.chipMeasure.SetWordWrap then ui.chipMeasure:SetWordWrap(false) end
    ui.chipMeasure:Hide()

    ui.dungeonChips = {}
    for i = 1, 5 do
        local cb = UI:JournalButton(tb, 160, 22)
        cb:SetPoint("TOPLEFT", 120 + (i - 1) * 164, -54)
        cb:SetScript("OnClick", onWishDungeonChipClick)
        cb:Hide()
        ui.dungeonChips[i] = cb
    end

    -- Empty state helper button
    ui.emptyBox = CreateFrame("Frame", nil, page.frame)
    ui.emptyBox:SetPoint("TOPLEFT", 16, -72)
    ui.emptyBox:SetPoint("TOPRIGHT", -40, -72)
    ui.emptyBox:SetHeight(120)
    ui.emptyText = ui.emptyBox:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    ui.emptyText:SetPoint("TOPLEFT", 0, 0)
    ui.emptyText:SetPoint("TOPRIGHT", 0, 0)
    ui.emptyText:SetJustifyH("LEFT")
    ui.emptyText:SetTextColor(0.88, 0.84, 0.74)
    ui.openSearchBtn = UI:JournalButton(ui.emptyBox, 190, 26)
    ui.openSearchBtn:SetPoint("TOPLEFT", 0, -54)
    ui.openSearchBtn:SetScript("OnClick", function() UI:Show("LootSearch") end)
    ui.emptyBox:Hide()

    -- Fixed pool of 14 virtual row frames
    page.pool = page.pool or {}
    page.pool.wishlistRow = {}
    for i = 1, POOL_SIZE do
        local row = createVirtualWishlistRow(page.content)
        row:Hide()
        page.pool.wishlistRow[i] = row
    end

    return ui
end

local function updateVirtualWishlistRows(page, force)
    local results = page.virtualResults or {}
    local total = #results
    local pool = page.pool and page.pool.wishlistRow or {}
    if total == 0 then
        page._lastWishFirstIdx = nil
        for i = 1, #pool do pool[i]:Hide() end
        return
    end

    local vScroll = page.scroll:GetVerticalScroll() or 0
    local viewH = page.scroll:GetHeight() or 480
    local firstIdx = math.max(1, math.floor(vScroll / ROW_H) + 1)
    local rowW = page.width - 20
    if not force and page._lastWishFirstIdx == firstIdx and page._lastWishRowW == rowW then
        return
    end
    page._lastWishFirstIdx = firstIdx
    page._lastWishRowW = rowW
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
            row.nameText:SetWidth(rowW - 218)
            row.subText:SetWidth(rowW - 218)

            if r.owned then
                row.fill:SetVertexColor(0.075, 0.125, 0.08, 0.94)
                row.edge:SetVertexColor(0.32, 0.72, 0.38, 0.92)
            elseif r.isBiS then
                row.fill:SetVertexColor(0.16, 0.12, 0.05, 0.96)
                row.edge:SetVertexColor(0.95, 0.76, 0.22, 0.95)
            else
                row.fill:SetVertexColor(0.095, 0.078, 0.054, 0.94)
                row.edge:SetVertexColor(0.46, 0.36, 0.18, 0.90)
            end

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
            local lvlTag = ""
            if r.req and r.req > 0 and r.ilvl and r.ilvl > 0 then
                lvlTag = "  |cffc0a868(" .. DJ:F("Lv {1}", r.req) .. " • iLvl " .. r.ilvl .. ")|r"
            elseif r.req and r.req > 0 then
                lvlTag = "  |cffc0a868(" .. DJ:F("Lv {1}", r.req) .. ")|r"
            elseif r.ilvl and r.ilvl > 0 then
                lvlTag = "  |cffc0a868(iLvl " .. r.ilvl .. ")|r"
            end
            local ownedBadge = ""
            if r.owned then
                local label = (r.ownedWhere == "equipped") and L["Equipped"] or L["In Bags/Bank"]
                ownedBadge = "  |cff58f078[" .. label .. "]|r"
            end
            row.nameText:SetText(qHex .. r.displayName .. "|r" .. bisBadge .. lvlTag .. ownedBadge)

            local p = r.primary
            row.goBtn._djRow = r
            row.wishBtn._djWishItemID = r.itemID
            row.wishBtn._djWishIsDungeon = not r.isCatalog
            UI:PaintWishStar(row.wishBtn, true)

            if p and r.isCatalog then
                local catLabel = DJ:CatalogText(p.catName)
                local entLabel = DJ:CatalogText(p.entryName)
                local pgLabel = (p.pageLabel and p.pageLabel ~= "") and (" (" .. DJ:CatalogText(p.pageLabel) .. ")") or ""
                local stBadge = formatStanding(p.fid)
                local stPart = stBadge and ("  •  " .. stBadge) or ""
                local notePart = (p.note and p.note ~= "") and ("  •  " .. DJ:CatalogText(p.note)) or ""
                row.subText:SetText("|cff88c4ff[" .. catLabel .. "]|r " .. entLabel .. pgLabel .. stPart .. notePart)
                row.goBtn:SetText(L["Open Catalog"])
                row.goBtn:Show()
            elseif p then
                local slotPart = (r.slotText and r.slotText ~= "") and (Tr(r.slotText) .. "  •  ") or ""
                local modeLabel = L[MODE_TAGS[p.mode] or p.mode]
                local ratePart = (p.dropRate and p.dropRate ~= "") and ("  •  " .. p.dropRate) or ""
                row.subText:SetText(slotPart .. Tr(p.dungeonName) .. " (" .. modeLabel .. ") — " .. Tr(p.bossName) .. ratePart)
                row.goBtn:SetText(L["Open Instance"])
                row.goBtn:Show()
            else
                row.subText:SetText("ID: " .. tostring(r.itemID))
                row.goBtn:Hide()
            end

            if not row:IsShown() then row:Show() end
        end
    end
end

function UI:RenderWishlist(page)
    local ui = ensureWishlistLayout(page)
    local filterMode = self.wishlistFilter or "all"
    local query = self.wishlistQuery or ""
    local results, dungeonStrip, stats = DJ.Wishlist:CollectEntries(filterMode, query)

    ui.title:SetText("|TInterface\\AddOns\\DungeonJourney\\Media\\FavouriteStar:15:15:0:-1|t " .. L["Wishlist"])

    if stats.total > 0 then
        local obtPart = (stats.obtained > 0) and (" (" .. DJ:F("obtained: {1}", stats.obtained) .. ")") or ""
        ui.countLabel:SetText(DJ:F("Items: {1}", stats.total) .. obtPart .. "  •  " .. DJ:F("Instances: {1}", stats.dungeonCount) .. ", " .. DJ:F("Catalog: {1}", stats.catalogCount))
    else
        ui.countLabel:SetText("")
    end

    for _, b in ipairs(ui.filterBtns) do
        b:SetText(L[b.choice.label])
        if filterMode == b.choice.key then b:LockHighlight() else b:UnlockHighlight() end
    end

    local queryOn = Compat.IsAutoQueryEnabled()
    ui.queryBtn:SetText(queryOn and ("|cff58f078" .. L["Query: ON"] .. "|r") or L["Query Server"])
    if queryOn then ui.queryBtn:LockHighlight() else ui.queryBtn:UnlockHighlight() end
    UI:Tooltip(ui.queryBtn, L["Query Server"], L["Left-click: Toggle safe hover server query (like AtlasLoot). Rate-limited to ~3 items/sec to prevent Warmane disconnects."])

    ui.removeObtainedBtn:SetText(L["Remove Obtained"])
    Compat.SetEnabled(ui.removeObtainedBtn, stats.obtained > 0)
    UI:Tooltip(ui.removeObtainedBtn, L["Remove Obtained"], L["Removes all wishlisted items that are already equipped or in your bags/bank."])

    if not ui.confirmClear then
        ui.clearBtn:SetText(L["Clear All"])
        ui.clearBtn:UnlockHighlight()
    end
    Compat.SetEnabled(ui.clearBtn, stats.total > 0)
    UI:Tooltip(ui.clearBtn, L["Clear All"], L["Click twice to clear your entire Wishlist for this character."])

    -- Row 2: Wishlisted Instances quick-jump chips
    local hasStrip = dungeonStrip and #dungeonStrip > 0
    if hasStrip then
        ui.tb:SetHeight(86)
        page.scroll:ClearAllPoints()
        page.scroll:SetPoint("TOPLEFT", 0, -90)
        page.scroll:SetPoint("BOTTOMRIGHT", -28, 0)

        ui.stripLabel:SetText(L["Wishlisted instances:"])
        ui.stripLabel:Show()
        local n = math.min(5, #dungeonStrip)
        local labelW = (ui.stripLabel.GetStringWidth and ui.stripLabel:GetStringWidth()) or 110
        local startX = math.max(106, math.ceil(labelW) + 18)
        local totalW = (ui.tb.GetWidth and ui.tb:GetWidth()) or 0
        if totalW < 400 then totalW = (page.width or 964) - 28 end
        local gap = 4
        local budget = math.max(300, totalW - startX - 4 - (n - 1) * gap)

        local names, suffixes, widths = {}, {}, {}
        local sumW = 0
        for i = 1, n do
            local entry = dungeonStrip[i]
            local dName = Tr(entry.name)
            local suf = " |cffffd85c(" .. entry.count .. ")|r"
            names[i], suffixes[i] = dName, suf
            local nw = 150
            if ui.chipMeasure and ui.chipMeasure.GetStringWidth then
                ui.chipMeasure:SetText(dName .. suf)
                nw = math.max(72, math.ceil(ui.chipMeasure:GetStringWidth() or 120) + 18)
            end
            widths[i] = nw
            sumW = sumW + nw
        end

        if sumW > budget then
            local excess = sumW - budget
            local minW = 76
            local guard = 0
            while excess > 0 and guard < 40 do
                guard = guard + 1
                local maxW, secondW, maxCount = 0, minW, 0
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
            local cb = ui.dungeonChips[i]
            local entry = (i <= n) and dungeonStrip[i] or nil
            if entry then
                local w = widths[i]
                local dObj = DJ.Data:GetDungeon(entry.key)
                cb:ClearAllPoints()
                cb:SetPoint("TOPLEFT", cx, -54)
                cb:SetWidth(w)
                cb:SetText(fitChipLabel(ui.chipMeasure, names[i], suffixes[i], w - 14))
                cb._djKey = entry.key
                cb._djMode = entry.mode
                if dObj then
                    UI:Tooltip(cb, names[i], UI:FormatLevelLine(dObj) .. "\n" .. DJ:F("Wishlist items: {1}", entry.count))
                end
                cb:Show()
                cx = cx + w + gap
            else
                cb._djKey = nil
                cb._djMode = nil
                cb:Hide()
            end
        end
    else
        ui.tb:SetHeight(56)
        page.scroll:ClearAllPoints()
        page.scroll:SetPoint("TOPLEFT", 0, -60)
        page.scroll:SetPoint("BOTTOMRIGHT", -28, 0)
        ui.stripLabel:Hide()
        for i = 1, 5 do
            local cb = ui.dungeonChips[i]
            cb._djKey = nil
            cb._djMode = nil
            cb:Hide()
        end
    end

    page.virtualResults = results
    page._lastWishFirstIdx = nil
    page.onVirtualScroll = updateVirtualWishlistRows

    if #results == 0 then
        ui.emptyBox:Show()
        if stats.total == 0 then
            ui.emptyText:SetText(L["Your wishlist is empty. Click the star icon on any item in Loot Search, Boss Loot, or Catalog to save it here. Dungeon and raid items automatically star their instance in Favourites."])
            ui.openSearchBtn:SetText(L["Open Loot Search"])
            ui.openSearchBtn:Show()
        else
            ui.emptyText:SetText(L["No wishlist items match the current filter."])
            ui.openSearchBtn:Hide()
        end
        page.y = 1
        updateVirtualWishlistRows(page, true)
        return
    end

    ui.emptyBox:Hide()
    page.y = #results * ROW_H
    updateVirtualWishlistRows(page, true)
end
