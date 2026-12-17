local _, DJ = ...
local UI = DJ.UI
local L = DJ.L
local LF = DJ.LootFilter
local Compat = DJ.Compat

-- Full Standalone WotLK 3.3.5a Catalog View (Reputations, PvP, Sets & Emblems, Professions, Collections, World Events):
--  * Zero AtlasLoot dependency, zero idle OnUpdate frames
--  * Dual TRUE virtualized fixed-pool lists (16 sidebar buttons + 15 item/header rows) -> 60 FPS scrolling
--  * Live Reputation Standing badges (GetFactionInfoByID), Player Class quick filter, Expansion filter,
--    live search across entries & items, Warmane BiS badges, Loot Filter integration, and 100% local Spell.dbc tooltips.

local SIDEBAR_W = 266
local SIDEBAR_ROW_H = 36
local SIDEBAR_POOL = 16
local ITEM_ROW_H = 42
local ITEM_POOL = 16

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

local EXP_BTNS = {
    {key = "all",     label = "All",     width = 58},
    {key = "classic", label = "Classic", width = 76},
    {key = "tbc",     label = "TBC",     width = 54},
    {key = "wotlk",   label = "WotLK",   width = 66},
}

local CAT_WIDTHS = {
    reputations = 126,
    pvp         = 72,
    sets        = 152,
    professions = 124,
    collections = 122,
    events      = 124,
}

local function getStandingInfo(fid)
    if not fid or fid <= 0 or not GetFactionInfoByID then return nil end
    local ok, name, _, standingID, barMin, barMax, barValue = pcall(GetFactionInfoByID, fid)
    if not ok or not standingID or not STANDING_INFO[standingID] then return nil end
    local st = STANDING_INFO[standingID]
    local cur = (barValue or 0) - (barMin or 0)
    local cap = (barMax or 0) - (barMin or 0)
    return standingID, st.hex, L[st.key], cur, cap, name
end

local function playerClassKey()
    if UnitClass then
        local _, cls = UnitClass("player")
        return cls
    end
    return nil
end

local function playerFactionCode()
    if UnitFactionGroup then
        local fac = UnitFactionGroup("player")
        if fac == "Alliance" then return "A" end
        if fac == "Horde" then return "H" end
    end
    return nil
end

local function defaultPageForEntry(entry)
    if not entry or not entry.pages or #entry.pages == 0 then return 1 end
    local pFac = playerFactionCode()
    if pFac then
        for i, p in ipairs(entry.pages) do
            if p.f == pFac then return i end
        end
    end
    return 1
end

local CLASS_RGB = {
    WARRIOR     = {0.78, 0.61, 0.43},
    PALADIN     = {0.96, 0.55, 0.73},
    HUNTER      = {0.67, 0.83, 0.45},
    ROGUE       = {1.00, 0.96, 0.41},
    PRIEST      = {1.00, 1.00, 1.00},
    DEATHKNIGHT = {0.77, 0.12, 0.23},
    SHAMAN      = {0.00, 0.44, 0.87},
    MAGE        = {0.41, 0.80, 0.94},
    WARLOCK     = {0.58, 0.51, 0.79},
    DRUID       = {1.00, 0.49, 0.04},
}

local function getCatalogClassSetting()
    if DJ.db and type(DJ.db.catalogClass) == "string" and DJ.db.catalogClass ~= "" then
        return DJ.db.catalogClass
    end
    return UI.catalogClass or "AUTO"
end

local function setCatalogClassSetting(val)
    val = val or "AUTO"
    UI.catalogClass = val
    if DJ.db then DJ.db.catalogClass = val end
end

local function resolveCatalogClass(setting, lfDb)
    if setting == "ALL" then return nil end
    if setting == "AUTO" then
        if lfDb and lfDb.enabled and LF then
            local rc = LF:ResolvedClass(lfDb)
            if rc then return rc end
        end
        return playerClassKey()
    end
    if LF and LF.CLASS_BY_KEY and LF.CLASS_BY_KEY[setting] then
        return setting
    end
    return playerClassKey()
end

local function findEntryInCat(catKey, entryId)
    local cat = DJ.Catalog and DJ.Catalog.byKey and DJ.Catalog.byKey[catKey]
    if not cat or not entryId then return nil end
    for _, e in ipairs(cat.entries or {}) do
        if e.id == entryId then return e end
    end
    return nil
end

local updateSidebarVirtual

local function switchCatalogClass(page, targetSetting)
    setCatalogClassSetting(targetSetting)
    local catKey = UI.catalogCat or "sets"
    local lfDb = LF and LF:Settings() or nil
    local targetCls = resolveCatalogClass(targetSetting, lfDb)

    -- Preserve current tier/season group when switching between classes (e.g. t10_mage -> t10_paladin)
    UI.catalogSelected = UI.catalogSelected or {}
    local curId = UI.catalogSelected[catKey]
    if curId and targetCls then
        local prefix = curId:match("^([a-z0-9]+_)")
        if prefix then
            local candidateId = prefix .. targetCls:lower()
            if findEntryInCat(catKey, candidateId) then
                UI.catalogSelected[catKey] = candidateId
            end
        end
    end

    UI:Refresh()
    local ui = page and page.catUI
    if ui and ui.sideScroll then
        local sBar = _G["DungeonJourneyCatalogSidebarScrollScrollBar"]
        if sBar and sBar.SetValue then sBar:SetValue(0) end
        ui.sideScroll:SetVerticalScroll(0)
        if updateSidebarVirtual then updateSidebarVirtual(page, true) end
    end
    if page and page.scroll then
        local sName = page.scroll.GetName and page.scroll:GetName()
        local rBar = sName and _G[sName .. "ScrollBar"]
        if rBar and rBar.SetValue then rBar:SetValue(0) end
        page.scroll:SetVerticalScroll(0)
        if page.onVirtualScroll then page:onVirtualScroll(true) end
    end
end

-- Helper: jump straight to a specific Catalog category/entry/page (e.g. from Loot Search!)
function UI:OpenCatalogEntry(catKey, entryId, pageIdx)
    self.catalogCat = catKey or self.catalogCat or "reputations"
    self.catalogExp = "all"
    self.catalogQuery = ""
    self.catalogSelected = self.catalogSelected or {}
    self.catalogPageIdx = self.catalogPageIdx or {}
    if entryId then
        local targetEntry = findEntryInCat(self.catalogCat, entryId)
        if targetEntry and targetEntry.cls and targetEntry.cls ~= "" then
            local curSetting = getCatalogClassSetting()
            local curResolved = resolveCatalogClass(curSetting, LF and LF:Settings() or nil)
            if curSetting ~= "ALL" and curResolved ~= targetEntry.cls then
                setCatalogClassSetting(targetEntry.cls)
            end
        end
        self.catalogSelected[self.catalogCat] = entryId
        if pageIdx then
            self.catalogPageIdx[entryId] = pageIdx
        end
    end
    self:Show("Catalog")
end

local function onSidebarRowClick(self)
    local page = self._djPage
    local ui = page and page.catUI
    if not ui or not self._djEntry then return end
    UI.catalogSelected = UI.catalogSelected or {}
    UI.catalogSelected[ui.catKey] = self._djEntry.id
    UI:Refresh()
    local sName = page.scroll.GetName and page.scroll:GetName()
    local bar = sName and _G[sName .. "ScrollBar"]
    if bar and bar.SetValue then bar:SetValue(0) end
    page.scroll:SetVerticalScroll(0)
    if page.onVirtualScroll then page:onVirtualScroll(true) end
end

local function onSidebarRowEnter(self)
    local e = self._djEntry
    if not e then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText(self._djTitleTxt or DJ:CatalogText(e.n), 1, 0.84, 0.25)
    local subTxt = self._djSubTxt
    if subTxt and subTxt ~= "" then GameTooltip:AddLine(subTxt, 0.86, 0.82, 0.74, true) end
    local st = self._djStanding
    if st and st.label then
        local prog = (st.id < 8 and st.cap and st.cap > 0) and (" (" .. st.cur .. " / " .. st.cap .. ")") or ""
        GameTooltip:AddLine(L["Standing"] .. ": " .. st.hex .. st.label .. prog .. "|r", 1, 1, 1)
    end
    GameTooltip:AddLine(DJ:F("Pages: {1}", #(e.pages or {})), 0.65, 0.65, 0.65)
    GameTooltip:Show()
end

local function onSidebarRowLeave()
    GameTooltip:Hide()
end

-- Create a lightweight flat-texture sidebar row button (zero SetBackdrop, static handlers!)
local function createSidebarRow(parent, page)
    local b = CreateFrame("Button", nil, parent)
    b._djPage = page
    b.edge = b:CreateTexture(nil, "BACKGROUND")
    b.edge:SetTexture("Interface\\Buttons\\WHITE8X8")
    b.edge:SetAllPoints()

    b.fill = b:CreateTexture(nil, "BORDER")
    b.fill:SetTexture("Interface\\Buttons\\WHITE8X8")
    b.fill:SetPoint("TOPLEFT", 1, -1)
    b.fill:SetPoint("BOTTOMRIGHT", -1, 1)

    b.icon = b:CreateTexture(nil, "ARTWORK")
    b.icon:SetSize(24, 24)
    b.icon:SetPoint("LEFT", 6, 0)
    b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    b.title = b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    b.title:SetPoint("TOPLEFT", 35, -4)
    b.title:SetPoint("TOPRIGHT", -6, -4)
    b.title:SetHeight(14)
    b.title:SetJustifyH("LEFT")

    b.sub = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    b.sub:SetPoint("TOPLEFT", 35, -18)
    b.sub:SetPoint("TOPRIGHT", -6, -18)
    b.sub:SetHeight(13)
    b.sub:SetJustifyH("LEFT")
    b.sub:SetTextColor(0.74, 0.70, 0.60)

    b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
    b:SetScript("OnClick", onSidebarRowClick)
    b:SetScript("OnEnter", onSidebarRowEnter)
    b:SetScript("OnLeave", onSidebarRowLeave)
    return b
end

local function onCatalogWishClick(self)
    local r = self._djRowData
    if not r or not r.itemID or not DJ.Wishlist then return end
    DJ.Wishlist:Toggle(r.itemID, {
        isCatalog = true,
        catKey = r.catKey,
        entryId = r.entryId,
        pageIdx = r.pageIdx,
    })
end

-- Create a lightweight flat-texture item/header row button (zero SetBackdrop!)
local function createItemRow(parent)
    local b = CreateFrame("Button", nil, parent)
    b.edge = b:CreateTexture(nil, "BACKGROUND")
    b.edge:SetTexture("Interface\\Buttons\\WHITE8X8")
    b.edge:SetAllPoints()

    b.fill = b:CreateTexture(nil, "BORDER")
    b.fill:SetTexture("Interface\\Buttons\\WHITE8X8")
    b.fill:SetPoint("TOPLEFT", 1, -1)
    b.fill:SetPoint("BOTTOMRIGHT", -1, 1)

    b.iconBorder = b:CreateTexture(nil, "ARTWORK")
    b.iconBorder:SetTexture("Interface\\Buttons\\WHITE8X8")
    b.iconBorder:SetSize(32, 32)
    b.iconBorder:SetPoint("LEFT", 7, 0)

    b.icon = b:CreateTexture(nil, "OVERLAY")
    b.icon:SetPoint("TOPLEFT", b.iconBorder, "TOPLEFT", 1, -1)
    b.icon:SetPoint("BOTTOMRIGHT", b.iconBorder, "BOTTOMRIGHT", -1, 1)
    b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    b.nameText = b:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    b.nameText:SetPoint("TOPLEFT", 46, -5)
    b.nameText:SetHeight(15)
    b.nameText:SetJustifyH("LEFT")

    b.subText = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    b.subText:SetPoint("TOPLEFT", 46, -22)
    b.subText:SetHeight(14)
    b.subText:SetJustifyH("LEFT")
    b.subText:SetTextColor(0.82, 0.78, 0.68)

    b.hdrIcon = b:CreateTexture(nil, "OVERLAY")
    b.hdrIcon:SetSize(20, 20)
    b.hdrIcon:SetPoint("LEFT", 10, 0)
    b.hdrIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    b.hdrText = b:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    b.hdrText:SetPoint("LEFT", 36, 0)
    b.hdrText:SetPoint("RIGHT", -10, 0)
    b.hdrText:SetJustifyH("LEFT")
    b.hdrText:SetTextColor(1.0, 0.85, 0.36)

    b.wishBtn = UI:CreateWishStarButton(b, 22)
    b.wishBtn:SetPoint("RIGHT", -8, 0)
    b.wishBtn:SetScript("OnClick", onCatalogWishClick)
    b.wishBtn:Hide()

    b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
    return b
end

updateSidebarVirtual = function(page, force)
    local ui = page.catUI
    if not ui then return end
    local list = ui.filteredEntries or {}
    local total = #list
    local pool = ui.sidePool
    if total == 0 then
        ui._lastSideFirstIdx = nil
        for i = 1, #pool do pool[i]:Hide() end
        return
    end
    local vScroll = ui.sideScroll:GetVerticalScroll() or 0
    local rawViewH = ui.sideScroll:GetHeight() or 0
    local viewH = (rawViewH > 60) and rawViewH or 460
    local firstIdx = math.max(1, math.floor(vScroll / SIDEBAR_ROW_H) + 1)
    if not force and ui._lastSideFirstIdx == firstIdx then
        return
    end
    ui._lastSideFirstIdx = firstIdx
    local needed = math.min(#pool, math.ceil(viewH / SIDEBAR_ROW_H) + 2)
    local rowW = SIDEBAR_W - 28
    local selId = ui.selectedEntryId
    local myCls = ui.myCls
    local standingCache = ui.standingCache or {}

    for slot = 1, #pool do
        local row = pool[slot]
        local idx = firstIdx + slot - 1
        local e = (slot <= needed) and list[idx] or nil
        if not e then
            if row:IsShown() then row:Hide() end
        else
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", 2, -((idx - 1) * SIDEBAR_ROW_H))
            row:SetSize(rowW, SIDEBAR_ROW_H - 3)

            local isSel = (e.id == selId)
            local isMyClass = (e.cls and myCls and e.cls == myCls)
            if isSel then
                row.fill:SetVertexColor(0.24, 0.17, 0.07, 0.98)
                row.edge:SetVertexColor(0.95, 0.76, 0.25, 0.98)
            elseif isMyClass then
                row.fill:SetVertexColor(0.11, 0.13, 0.08, 0.95)
                row.edge:SetVertexColor(0.42, 0.56, 0.26, 0.85)
            else
                row.fill:SetVertexColor(0.075, 0.062, 0.046, 0.94)
                row.edge:SetVertexColor(0.28, 0.22, 0.13, 0.85)
            end

            row.icon:SetTexture("Interface\\Icons\\" .. (e.ic or "INV_Misc_Book_07"))
            local titleTxt = DJ:CatalogText(e.n)
            local wlEntryCnt = (DJ.Wishlist and ui.catKey) and DJ.Wishlist:GetCatalogEntryCount(ui.catKey, e.id) or 0
            local wlSuffix = (wlEntryCnt > 0) and (" |TInterface\\AddOns\\DungeonJourney\\Media\\FavouriteStar:11:11:0:0|t|cffffd85c" .. wlEntryCnt .. "|r") or ""
            row.title:SetText(titleTxt .. wlSuffix)
            if isSel then
                row.title:SetTextColor(1.0, 0.88, 0.42)
            elseif isMyClass then
                row.title:SetTextColor(0.75, 0.96, 0.62)
            else
                row.title:SetTextColor(0.94, 0.89, 0.78)
            end

            local subTxt = (e.sub and e.sub ~= "") and DJ:CatalogText(e.sub) or ""
            local st = e.fid and standingCache[e.fid] or nil
            if st and st.label then
                local badge = st.hex .. st.label .. "|r"
                row.sub:SetText(subTxt ~= "" and (badge .. " • " .. subTxt) or badge)
            else
                row.sub:SetText(subTxt)
            end

            row._djEntry = e
            row._djTitleTxt = titleTxt
            row._djSubTxt = subTxt
            row._djStanding = st

            if not row:IsShown() then row:Show() end
        end
    end
end

local function updateCatalogItemsVirtual(page, force)
    local rows = page.virtualRows or {}
    local total = #rows
    local ui = page.catUI
    if not ui then return end
    local pool = ui.itemPool
    if total == 0 then
        ui._lastItemFirstIdx = nil
        for i = 1, #pool do pool[i]:Hide() end
        return
    end

    local vScroll = page.scroll:GetVerticalScroll() or 0
    local rawViewH = page.scroll:GetHeight() or 0
    local viewH = (rawViewH > 60) and rawViewH or 420
    local firstIdx = math.max(1, math.floor(vScroll / ITEM_ROW_H) + 1)
    local rawW = page.scroll:GetWidth() or 0
    local rowW = ((rawW > 100) and rawW or 688) - 8
    if not force and ui._lastItemFirstIdx == firstIdx and ui._lastItemRowW == rowW then
        return
    end
    ui._lastItemFirstIdx = firstIdx
    ui._lastItemRowW = rowW
    local needed = math.min(#pool, math.ceil(viewH / ITEM_ROW_H) + 2)

    for slot = 1, #pool do
        local row = pool[slot]
        local idx = firstIdx + slot - 1
        local r = (slot <= needed) and rows[idx] or nil
        if not r then
            if row:IsShown() then row:Hide() end
        else
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", 2, -((idx - 1) * ITEM_ROW_H))
            row:SetSize(rowW, ITEM_ROW_H - 3)
            row:SetAlpha(1)

            if r.kind == "H" then
                row.fill:SetVertexColor(0.16, 0.115, 0.055, 0.96)
                row.edge:SetVertexColor(0.68, 0.52, 0.22, 0.92)
                row.iconBorder:Hide()
                row.icon:Hide()
                row.nameText:Hide()
                row.subText:Hide()
                row.hdrIcon:SetTexture("Interface\\Icons\\" .. (r.icon or "INV_Misc_Book_09"))
                row.hdrIcon:Show()
                row.hdrText:SetText(DJ:CatalogText(r.text))
                row.hdrText:Show()
                if row.wishBtn then row.wishBtn:Hide() end
                Compat.ClearBindButton(row)
            elseif r.kind == "S" then
                row.hdrIcon:Hide()
                row.hdrText:Hide()
                row.iconBorder:Show()
                row.icon:Show()
                row.nameText:Show()
                row.subText:Show()
                row.nameText:SetWidth(rowW - 58)
                row.subText:SetWidth(rowW - 58)
                if row.wishBtn then row.wishBtn:Hide() end

                row.fill:SetVertexColor(0.075, 0.082, 0.098, 0.94)
                row.edge:SetVertexColor(0.30, 0.48, 0.62, 0.90)
                row.iconBorder:SetVertexColor(0.45, 0.78, 0.98, 0.95)
                row.icon:SetTexture("Interface\\Icons\\" .. (r.icon or "Trade_Engraving"))

                local disp = DJ:SpellName(r.spellID, r.name)
                row.nameText:SetText("|cff71d5ff" .. disp .. "|r")
                local note = (r.note and r.note ~= "") and DJ:CatalogText(r.note) or L["Enchant / Recipe"]
                row.subText:SetText(note)
                Compat.BindSpellButton(row, r.spellObj)
            else
                row.hdrIcon:Hide()
                row.hdrText:Hide()
                row.iconBorder:Show()
                row.icon:Show()
                row.nameText:Show()
                row.subText:Show()
                row.nameText:SetWidth(rowW - 86)
                row.subText:SetWidth(rowW - 86)

                local isWished = (r.itemID and DJ.Wishlist and DJ.Wishlist:Has(r.itemID)) or false
                if r.dimmed and not isWished then row:SetAlpha(0.38) end

                if r.isBiS then
                    row.fill:SetVertexColor(0.16, 0.12, 0.05, 0.96)
                    row.edge:SetVertexColor(0.95, 0.76, 0.22, 0.95)
                elseif isWished then
                    row.fill:SetVertexColor(0.13, 0.11, 0.055, 0.96)
                    row.edge:SetVertexColor(0.84, 0.68, 0.24, 0.95)
                else
                    row.fill:SetVertexColor(0.085, 0.070, 0.052, 0.94)
                    row.edge:SetVertexColor(0.32, 0.25, 0.14, 0.88)
                end

                if row.wishBtn then
                    row.wishBtn:SetFrameLevel(row:GetFrameLevel() + 4)
                    row.wishBtn._djRowData = r
                    row.wishBtn._djWishItemID = r.itemID
                    row.wishBtn._djWishIsDungeon = false
                    UI:PaintWishStar(row.wishBtn, isWished)
                    row.wishBtn:Show()
                end

                local qb = QUALITY_BORDER[r.quality] or QUALITY_BORDER[3]
                row.iconBorder:SetVertexColor(qb[1], qb[2], qb[3], 0.94)
                row.icon:SetTexture(UI:ItemIcon(r.itemID))

                local qHex = QUALITY_HEX[r.quality] or "|cffffffff"
                local bisBadge = ""
                if r.isBiS then
                    local b = DJ.LootFilter and DJ.LootFilter.BiSBadgeText and DJ.LootFilter:BiSBadgeText(r.itemID, true)
                    bisBadge = "  " .. (b or "|cffffd100[BiS]|r")
                end
                local metaTag
                if r.req and r.req > 0 and r.ilvl and r.ilvl > 0 then
                    metaTag = "  |cffc0a868(" .. DJ:F("Lv {1}", r.req) .. " • iLvl " .. r.ilvl .. ")|r"
                elseif r.req and r.req > 0 then
                    metaTag = "  |cffc0a868(" .. DJ:F("Lv {1}", r.req) .. ")|r"
                elseif r.ilvl and r.ilvl > 0 then
                    metaTag = "  |cffc0a868(iLvl " .. r.ilvl .. ")|r"
                else
                    metaTag = ""
                end

                row.nameText:SetText(qHex .. r.displayName .. "|r" .. bisBadge .. metaTag)
                local note = (r.note and r.note ~= "") and DJ:CatalogText(r.note) or ("ID: " .. r.itemID)
                row.subText:SetText(note)
                Compat.BindItemButton(row, r.itemObj)
            end

            if not row:IsShown() then row:Show() end
        end
    end
end

local function ensureCatalogLayout(page)
    if page.catUI then return page.catUI end
    local ui = {}
    page.catUI = ui

    -- Top toolbar (Row 1: 6 categories + Query Server; Row 2: Expansion + Search + Loot Filter; Row 3: optional Class Bar for Sets & PvP)
    local tb = CreateFrame("Frame", nil, page.frame)
    tb:SetPoint("TOPLEFT", 0, 0)
    tb:SetPoint("TOPRIGHT", 0, 0)
    tb:SetHeight(66)
    UI:StyleFilterToolbar(tb)
    ui.tb = tb

    -- Row 1: 6 Category pills + Query Server toggle on far right
    ui.catBtns = {}
    local cx = 8
    for i, cat in ipairs((DJ.Catalog and DJ.Catalog.categories) or {}) do
        local w = CAT_WIDTHS[cat.key] or 120
        local b = UI:FilterPill(tb, w, 22)
        b:SetPoint("TOPLEFT", cx, -6)
        b.catKey = cat.key
        b.catName = cat.n
        local key = cat.key
        b:SetScript("OnClick", function()
            UI.catalogCat = key
            UI:Refresh()
            local bar = _G["DungeonJourneyCatalogSidebarScrollScrollBar"]
            if bar and bar.SetValue then bar:SetValue(0) end
            ui.sideScroll:SetVerticalScroll(0)
            updateSidebarVirtual(page, true)
            local sName = page.scroll.GetName and page.scroll:GetName()
            local rBar = sName and _G[sName .. "ScrollBar"]
            if rBar and rBar.SetValue then rBar:SetValue(0) end
            page.scroll:SetVerticalScroll(0)
            updateCatalogItemsVirtual(page, true)
        end)
        ui.catBtns[i] = b
        cx = cx + w + 3
    end

    ui.queryBtn = UI:FilterPill(tb, 148, 22)
    ui.queryBtn:SetPoint("TOPRIGHT", -8, -6)
    ui.queryBtn:SetScript("OnClick", function() Compat.ToggleAutoQueryServer() end)

    -- Row 2: Expansion filter pills + Search box + Clear + My Class toggle
    ui.expBtns = {}
    local ex = 8
    for i, ch in ipairs(EXP_BTNS) do
        local b = UI:FilterPill(tb, ch.width, 21)
        b:SetPoint("TOPLEFT", ex, -36)
        b.choice = ch
        local val = ch.key
        b:SetScript("OnClick", function()
            UI.catalogExp = val
            UI:Refresh()
        end)
        ui.expBtns[i] = b
        ex = ex + ch.width + 2
    end

    local searchWrap = CreateFrame("Frame", nil, tb)
    searchWrap:SetSize(372, 22)
    searchWrap:SetPoint("TOPLEFT", ex + 8, -36)
    searchWrap:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 10,
        insets = {left = 2, right = 2, top = 2, bottom = 2},
    })
    searchWrap:SetBackdropColor(0.04, 0.035, 0.03, 0.96)
    searchWrap:SetBackdropBorderColor(0.52, 0.40, 0.20, 1)

    local eb = CreateFrame("EditBox", nil, searchWrap)
    eb:SetPoint("TOPLEFT", 8, -2)
    eb:SetPoint("BOTTOMRIGHT", -8, 2)
    eb:SetAutoFocus(false)
    eb:SetFontObject("GameFontHighlightSmall")
    eb:SetMaxLetters(60)
    local ph = searchWrap:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    ph:SetPoint("LEFT", 8, 0)
    ui.searchPlaceholder = ph
    eb:SetScript("OnEditFocusGained", function(edit) edit._focus = true; ph:Hide() end)
    eb:SetScript("OnEditFocusLost", function(edit)
        edit._focus = false
        if (edit:GetText() or "") == "" then ph:Show() end
    end)
    local searchTimer
    eb:SetScript("OnTextChanged", function(edit)
        local t = edit:GetText() or ""
        if t == "" and not edit._focus then ph:Show() else ph:Hide() end
        if (UI.catalogQuery or "") ~= t then
            UI.catalogQuery = t
            if searchTimer then searchTimer:Cancel() end
            searchTimer = DJ.Timer.After(0.18, function()
                searchTimer = nil
                if UI.frame and UI.frame:IsShown() and UI.active == "Catalog" then
                    UI:Refresh()
                end
            end)
        end
    end)
    eb:SetScript("OnEnterPressed", function(edit)
        edit:ClearFocus()
        if searchTimer then searchTimer:Cancel(); searchTimer = nil end
        UI:Refresh()
    end)
    eb:SetScript("OnEscapePressed", function(edit) edit:ClearFocus() end)
    ui.searchBox = eb

    ui.clearBtn = UI:FilterPill(tb, 66, 21)
    ui.clearBtn:SetPoint("LEFT", searchWrap, "RIGHT", 5, 0)
    ui.clearBtn:SetScript("OnClick", function()
        UI.catalogQuery = ""
        eb:SetText("")
        eb:ClearFocus()
        UI:Refresh()
    end)

    ui.filterBtn = UI:FilterPill(tb, 148, 21)
    ui.filterBtn:SetPoint("TOPRIGHT", -8, -36)
    ui.filterBtn:SetScript("OnClick", function() UI:ToggleLootFilter() end)

    -- Row 3: Compact Class Icon Strip (shown only in Sets & Emblems and PvP)
    local classBar = CreateFrame("Frame", nil, tb)
    classBar:SetPoint("TOPLEFT", 8, -62)
    classBar:SetPoint("TOPRIGHT", -8, -62)
    classBar:SetHeight(26)
    classBar:Hide()
    ui.classBar = classBar

    ui.classBarLabel = classBar:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    ui.classBarLabel:SetPoint("LEFT", 2, 0)
    ui.classBarLabel:SetTextColor(0.92, 0.82, 0.50)

    ui.classAutoBtn = UI:FilterPill(classBar, 60, 21)
    ui.classAutoBtn:SetPoint("LEFT", 50, 0)
    ui.classAutoBtn:SetScript("OnClick", function() switchCatalogClass(page, "AUTO") end)

    ui.classAllBtn = UI:FilterPill(classBar, 48, 21)
    ui.classAllBtn:SetPoint("LEFT", 114, 0)
    ui.classAllBtn:SetScript("OnClick", function() switchCatalogClass(page, "ALL") end)

    ui.classIconBtns = {}
    local cix = 170
    for i, cDef in ipairs((LF and LF.CLASSES) or {}) do
        local cb = CreateFrame("Button", nil, classBar)
        cb:SetSize(24, 24)
        cb:SetPoint("LEFT", cix, 0)
        cb.classKey = cDef.key
        cb.classDef = cDef

        cb.border = cb:CreateTexture(nil, "BACKGROUND")
        cb.border:SetTexture("Interface\\Buttons\\WHITE8X8")
        cb.border:SetAllPoints()

        cb.bg = cb:CreateTexture(nil, "BORDER")
        cb.bg:SetTexture("Interface\\Buttons\\WHITE8X8")
        cb.bg:SetPoint("TOPLEFT", 1, -1)
        cb.bg:SetPoint("BOTTOMRIGHT", -1, 1)
        cb.bg:SetVertexColor(0.05, 0.04, 0.03, 0.95)

        cb.icon = cb:CreateTexture(nil, "ARTWORK")
        cb.icon:SetPoint("TOPLEFT", 2, -2)
        cb.icon:SetPoint("BOTTOMRIGHT", -2, 2)
        cb.icon:SetTexture(cDef.icon)
        if cDef.texCoord then
            cb.icon:SetTexCoord(cDef.texCoord[1], cDef.texCoord[2], cDef.texCoord[3], cDef.texCoord[4])
        end

        cb:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
        local cKey = cDef.key
        cb:SetScript("OnClick", function() switchCatalogClass(page, cKey) end)
        cb:SetScript("OnEnter", function(self)
            self.icon:SetAlpha(1)
            local cd = self.classDef
            local myC = playerClassKey()
            local title = (cd.color or "|cffffffff") .. L[cd.label] .. "|r"
            if myC == cd.key then
                title = title .. " |cff88cc88(" .. L["My Class"] .. ")|r"
            end
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:SetText(title)
            GameTooltip:AddLine(L["Click to view sets for this class."], 0.85, 0.82, 0.74, true)
            GameTooltip:Show()
        end)
        cb:SetScript("OnLeave", function(self)
            self.icon:SetAlpha(self._djActive and 1.0 or 0.60)
            GameTooltip:Hide()
        end)

        ui.classIconBtns[i] = cb
        cix = cix + 28
    end

    ui.classActiveText = classBar:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    ui.classActiveText:SetPoint("LEFT", cix + 8, 0)
    ui.classActiveText:SetJustifyH("LEFT")

    -- Left Sidebar Container (virtualized entry list)
    local sideBox = CreateFrame("Frame", nil, page.frame)
    sideBox:SetPoint("TOPLEFT", 4, -68)
    sideBox:SetPoint("BOTTOMLEFT", 4, 2)
    sideBox:SetWidth(SIDEBAR_W)
    UI:Backdrop(sideBox, true)
    ui.sideBox = sideBox

    local sideScroll = CreateFrame("ScrollFrame", "DungeonJourneyCatalogSidebarScroll", sideBox, "UIPanelScrollFrameTemplate")
    sideScroll:SetPoint("TOPLEFT", 4, -6)
    sideScroll:SetPoint("BOTTOMRIGHT", -24, 6)
    local sideContent = CreateFrame("Frame", nil, sideScroll)
    sideContent:SetSize(SIDEBAR_W - 28, 1)
    sideScroll:SetScrollChild(sideContent)
    sideScroll:EnableMouseWheel(true)
    sideScroll:SetScript("OnMouseWheel", function(self, delta)
        local step = (IsShiftKeyDown and IsShiftKeyDown()) and 180 or 72
        UI:ScrollBy(self, sideContent, -delta * step)
    end)
    sideScroll:HookScript("OnVerticalScroll", function()
        updateSidebarVirtual(page)
    end)
    ui.sideScroll = sideScroll
    ui.sideContent = sideContent

    ui.sidePool = {}
    for i = 1, SIDEBAR_POOL do
        local r = createSidebarRow(sideContent, page)
        r:Hide()
        ui.sidePool[i] = r
    end

    -- Right Entry Header + Sub-page Tabs Container
    local hdrBox = CreateFrame("Frame", nil, page.frame)
    hdrBox:SetPoint("TOPLEFT", sideBox, "TOPRIGHT", 8, 0)
    hdrBox:SetPoint("TOPRIGHT", -4, -68)
    hdrBox:SetHeight(56)
    UI:Backdrop(hdrBox, true)
    ui.hdrBox = hdrBox

    ui.hdrIcon = hdrBox:CreateTexture(nil, "ARTWORK")
    ui.hdrIcon:SetSize(32, 32)
    ui.hdrIcon:SetPoint("TOPLEFT", 10, -10)
    ui.hdrIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    ui.hdrTitle = hdrBox:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    ui.hdrTitle:SetPoint("TOPLEFT", 50, -8)
    ui.hdrTitle:SetPoint("TOPRIGHT", -170, -8)
    ui.hdrTitle:SetHeight(18)
    ui.hdrTitle:SetJustifyH("LEFT")
    ui.hdrTitle:SetTextColor(1.0, 0.86, 0.34)

    ui.hdrSub = hdrBox:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    ui.hdrSub:SetPoint("TOPLEFT", 50, -28)
    ui.hdrSub:SetPoint("TOPRIGHT", -170, -28)
    ui.hdrSub:SetHeight(14)
    ui.hdrSub:SetJustifyH("LEFT")
    ui.hdrSub:SetTextColor(0.82, 0.78, 0.68)

    ui.hdrCount = hdrBox:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    ui.hdrCount:SetPoint("TOPRIGHT", -12, -10)
    ui.hdrCount:SetJustifyH("RIGHT")
    ui.hdrCount:SetTextColor(0.84, 0.80, 0.70)

    ui.hdrStanding = hdrBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    ui.hdrStanding:SetPoint("TOPRIGHT", -12, -28)
    ui.hdrStanding:SetJustifyH("RIGHT")

    ui.subTabPool = {}

    -- Right Item List Frame (reuses page.scroll!)
    local listBox = CreateFrame("Frame", nil, page.frame)
    listBox:SetPoint("TOPLEFT", hdrBox, "BOTTOMLEFT", 0, -6)
    listBox:SetPoint("BOTTOMRIGHT", -4, 2)
    UI:Backdrop(listBox, true)
    ui.listBox = listBox

    page.scroll:ClearAllPoints()
    page.scroll:SetPoint("TOPLEFT", listBox, "TOPLEFT", 6, -6)
    page.scroll:SetPoint("BOTTOMRIGHT", listBox, "BOTTOMRIGHT", -26, 6)

    ui.emptyText = listBox:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    ui.emptyText:SetPoint("TOPLEFT", 16, -16)
    ui.emptyText:SetPoint("TOPRIGHT", -16, -16)
    ui.emptyText:SetJustifyH("LEFT")
    ui.emptyText:SetTextColor(0.82, 0.76, 0.64)
    ui.emptyText:Hide()

    ui.itemPool = {}
    for i = 1, ITEM_POOL do
        local r = createItemRow(page.content)
        r:Hide()
        ui.itemPool[i] = r
    end

    return ui
end

-- Check whether an entry matches the current search query (by entry name/sub OR any contained item/spell name!)
local function entryMatchesQuery(entry, q)
    if q == "" then return true end
    local en = entry.n
    local tn = DJ:CatalogText(en)
    if DJ:Lower(en):find(q, 1, true) or (tn ~= en and DJ:Lower(tn):find(q, 1, true)) then
        return true
    end
    if entry.sub and entry.sub ~= "" then
        local tsub = DJ:CatalogText(entry.sub)
        if DJ:Lower(entry.sub):find(q, 1, true) or (tsub ~= entry.sub and DJ:Lower(tsub):find(q, 1, true)) then
            return true
        end
    end
    local ruItems = DJ.ruItems
    for _, p in ipairs(entry.pages or {}) do
        local tl = DJ:CatalogText(p.l)
        if DJ:Lower(p.l):find(q, 1, true) or (tl ~= p.l and DJ:Lower(tl):find(q, 1, true)) then
            return true
        end
        local rows = p.items
        if rows then
            for i = 1, #rows do
                local row = rows[i]
                local tag = row[1]
                if type(tag) == "number" then
                    local nm = DJ:ItemName(tag, row[3])
                    if DJ:Lower(nm):find(q, 1, true)
                        or (row[3] and row[3] ~= nm and DJ:Lower(row[3]):find(q, 1, true))
                        or (ruItems and ruItems[tag] and ruItems[tag] ~= nm and DJ:Lower(ruItems[tag]):find(q, 1, true)) then
                        return true
                    end
                elseif tag == "S" then
                    local nm = DJ:SpellName(row[2], row[4])
                    if DJ:Lower(nm):find(q, 1, true) or (row[4] and row[4] ~= nm and DJ:Lower(row[4]):find(q, 1, true)) then
                        return true
                    end
                elseif tag == "H" then
                    local th = DJ:CatalogText(row[2])
                    if DJ:Lower(row[2]):find(q, 1, true) or (th ~= row[2] and DJ:Lower(th):find(q, 1, true)) then
                        return true
                    end
                end
            end
        end
    end
    return false
end

function UI:RenderCatalog(page)
    local ui = ensureCatalogLayout(page)
    if not DJ.Catalog or not DJ.Catalog.categories or #DJ.Catalog.categories == 0 then
        ui.emptyText:SetText(L["Catalog data not loaded."])
        ui.emptyText:Show()
        return
    end

    local catKey = self.catalogCat or "reputations"
    local cat = DJ.Catalog.byKey and DJ.Catalog.byKey[catKey] or DJ.Catalog.categories[1]
    catKey = cat.key
    self.catalogCat = catKey
    ui.catKey = catKey

    local expFilter = self.catalogExp or "all"
    local rawQ = self.catalogQuery or ""
    local q = DJ:Lower(rawQ):gsub("^%s+", ""):gsub("%s+$", "")
    local myCls = playerClassKey()

    -- Refresh Category Pills
    for _, b in ipairs(ui.catBtns) do
        b:SetText(DJ:CatalogText(b.catName))
        if b.catKey == catKey then b:LockHighlight() else b:UnlockHighlight() end
    end

    -- Refresh Query Server & Filter buttons
    local queryOn = Compat.IsAutoQueryEnabled()
    ui.queryBtn:SetText(queryOn and ("|cff58f078" .. L["Query: ON"] .. "|r") or L["Query Server"])
    if queryOn then ui.queryBtn:LockHighlight() else ui.queryBtn:UnlockHighlight() end
    UI:Tooltip(ui.queryBtn, L["Query Server"], L["Left-click: Toggle safe hover server query (like AtlasLoot). Rate-limited to ~3 items/sec to prevent Warmane disconnects."])

    local lfDb = LF and LF:Settings() or {}
    ui.filterBtn:SetText(lfDb.enabled and ("|cffffd100" .. L["Filter: ON"] .. "|r") or L["Loot Filter"])
    if lfDb.enabled then ui.filterBtn:LockHighlight() else ui.filterBtn:UnlockHighlight() end
    UI:Tooltip(ui.filterBtn, L["Loot Filter"], LF and LF:ButtonSummary() or "")

    -- Refresh Expansion pills
    for _, b in ipairs(ui.expBtns) do
        b:SetText(L[b.choice.label])
        if expFilter == b.choice.key then b:LockHighlight() else b:UnlockHighlight() end
    end

    -- Sync Search Box & Placeholder
    ui.searchPlaceholder:SetText(L["Filter catalog..."])
    if (ui.searchBox:GetText() or "") ~= rawQ then
        ui.searchBox:SetText(rawQ)
    end
    Compat.SetShown(ui.searchPlaceholder, rawQ == "" and not ui.searchBox._focus)
    ui.clearBtn:SetText(L["Clear"])

    -- Class Selector Bar (shown in categories that have class-specific sets: PvP & Sets)
    local hasClassEntries = (catKey == "pvp" or catKey == "sets")
    local classSetting = getCatalogClassSetting()
    local activeCls = hasClassEntries and resolveCatalogClass(classSetting, lfDb) or nil
    local topOffset = hasClassEntries and -96 or -70
    ui.tb:SetHeight(hasClassEntries and 92 or 66)
    Compat.SetShown(ui.classBar, hasClassEntries)
    if ui._lastTopOffset ~= topOffset then
        ui._lastTopOffset = topOffset
        ui.sideBox:ClearAllPoints()
        ui.sideBox:SetPoint("TOPLEFT", 4, topOffset)
        ui.sideBox:SetPoint("BOTTOMLEFT", 4, 2)
        ui.hdrBox:ClearAllPoints()
        ui.hdrBox:SetPoint("TOPLEFT", ui.sideBox, "TOPRIGHT", 8, 0)
        ui.hdrBox:SetPoint("TOPRIGHT", -4, topOffset)
    end

    if hasClassEntries then
        ui.classBarLabel:SetText(L["Class"] .. ":")
        ui.classAutoBtn:SetText(L["Auto"])
        if classSetting == "AUTO" then ui.classAutoBtn:LockHighlight() else ui.classAutoBtn:UnlockHighlight() end
        UI:Tooltip(ui.classAutoBtn, L["Auto (Filter / My Class)"], L["Automatically follows your active Loot Filter class, or defaults to your character's class."])

        ui.classAllBtn:SetText(L["All"])
        if classSetting == "ALL" then ui.classAllBtn:LockHighlight() else ui.classAllBtn:UnlockHighlight() end
        UI:Tooltip(ui.classAllBtn, L["All Classes"], L["Show sets and PvP gear for all 10 classes in the sidebar."])

        for _, cb in ipairs(ui.classIconBtns) do
            local isSel = (activeCls ~= nil and cb.classKey == activeCls)
            cb._djActive = isSel
            local rgb = CLASS_RGB[cb.classKey] or {0.85, 0.72, 0.35}
            if isSel then
                cb.border:SetVertexColor(rgb[1], rgb[2], rgb[3], 1.0)
                cb.icon:SetAlpha(1.0)
            else
                cb.border:SetVertexColor(0.32, 0.26, 0.16, 0.85)
                cb.icon:SetAlpha(0.60)
            end
        end

        if classSetting == "ALL" then
            ui.classActiveText:SetText("|cffc8bda6" .. L["All Classes"] .. "|r")
        elseif activeCls and LF and LF.CLASS_BY_KEY and LF.CLASS_BY_KEY[activeCls] then
            local cd = LF.CLASS_BY_KEY[activeCls]
            local suffix = (classSetting == "AUTO") and (" |cff9a8e78(" .. L["Auto"] .. ")|r") or ""
            ui.classActiveText:SetText((cd.color or "|cffffffff") .. L[cd.label] .. "|r" .. suffix)
        else
            ui.classActiveText:SetText("")
        end
    end

    -- Build filtered sidebar entry list & cache faction standings once per render (not per scroll tick!)
    ui.myCls = activeCls or myCls
    local standingCache = {}
    local filteredEntries = {}
    for _, e in ipairs(cat.entries or {}) do
        local expOk = (expFilter == "all") or (e.exp == "all") or (e.exp == expFilter)
        local clsOk = (not hasClassEntries) or (not activeCls) or (not e.cls) or (e.cls == "") or (e.cls == activeCls)
        if expOk and clsOk and entryMatchesQuery(e, q) then
            filteredEntries[#filteredEntries + 1] = e
            if e.fid and e.fid > 0 and not standingCache[e.fid] then
                local stId, stHex, stLabel, stCur, stCap = getStandingInfo(e.fid)
                if stLabel then
                    standingCache[e.fid] = {id = stId, hex = stHex, label = stLabel, cur = stCur, cap = stCap}
                end
            end
        end
    end
    ui.standingCache = standingCache
    ui.filteredEntries = filteredEntries

    -- Resolve selected entry (keeping user choice if still visible, else first match)
    self.catalogSelected = self.catalogSelected or {}
    self.catalogPageIdx = self.catalogPageIdx or {}
    local selId = self.catalogSelected[catKey]
    local selectedEntry = nil
    for _, e in ipairs(filteredEntries) do
        if e.id == selId then selectedEntry = e; break end
    end
    if not selectedEntry and #filteredEntries > 0 then
        selectedEntry = filteredEntries[1]
        selId = selectedEntry.id
        self.catalogSelected[catKey] = selId
    end
    ui.selectedEntryId = selId

    -- Update Sidebar virtual scroll area
    ui.sideContent:SetHeight(math.max(1, #filteredEntries * SIDEBAR_ROW_H))
    local rawSideH = ui.sideScroll:GetHeight() or 0
    local maxSide = math.max(0, ui.sideContent:GetHeight() - ((rawSideH > 60) and rawSideH or 460))
    if (ui.sideScroll:GetVerticalScroll() or 0) > maxSide then
        ui.sideScroll:SetVerticalScroll(maxSide)
    end
    updateSidebarVirtual(page, true)

    if not selectedEntry then
        ui.hdrIcon:SetTexture("Interface\\Icons\\" .. (cat.ic or "INV_Misc_Book_07"))
        ui.hdrTitle:SetText(DJ:CatalogText(cat.n))
        ui.hdrSub:SetText("")
        ui.hdrCount:SetText("0")
        ui.hdrStanding:SetText("")
        for _, sb in ipairs(ui.subTabPool) do sb:Hide() end
        ui.hdrBox:SetHeight(54)
        page.virtualRows = {}
        page.onVirtualScroll = updateCatalogItemsVirtual
        page.y = 1
        updateCatalogItemsVirtual(page, true)
        ui.emptyText:SetText(L["No catalog entries match the current filter."])
        ui.emptyText:Show()
        return
    end

    -- Resolve active page inside selected entry (auto-picking player's faction page on first visit!)
    local pages = selectedEntry.pages or {}
    local activePIdx = self.catalogPageIdx[selectedEntry.id]
    if not activePIdx or activePIdx < 1 or activePIdx > #pages then
        activePIdx = defaultPageForEntry(selectedEntry)
        self.catalogPageIdx[selectedEntry.id] = activePIdx
    end
    local activePage = pages[activePIdx] or pages[1]

    -- Render Header + Wrapping Sub-Page Pills
    ui.hdrIcon:SetTexture("Interface\\Icons\\" .. (selectedEntry.ic or "INV_Misc_Book_07"))
    ui.hdrTitle:SetText(DJ:CatalogText(selectedEntry.n))
    ui.hdrSub:SetText((selectedEntry.sub and selectedEntry.sub ~= "") and DJ:CatalogText(selectedEntry.sub) or DJ:CatalogText(cat.n))

    local stId, stHex, stLabel, stCur, stCap = getStandingInfo(selectedEntry.fid)
    if stLabel then
        local prog = (stId < 8 and stCap and stCap > 0) and (" (" .. stCur .. "/" .. stCap .. ")") or ""
        ui.hdrStanding:SetText(stHex .. stLabel .. prog .. "|r")
    else
        ui.hdrStanding:SetText("")
    end

    local hdrW = ui.hdrBox:GetWidth()
    if not hdrW or hdrW < 200 then hdrW = 700 end
    local subTabRows = 0
    if #pages > 1 then
        local tx, ty = 10, -48
        local maxRight = hdrW - 12
        subTabRows = 1
        for i, p in ipairs(pages) do
            local sb = ui.subTabPool[i]
            if not sb then
                sb = UI:JournalButton(ui.hdrBox, 90, 20)
                ui.subTabPool[i] = sb
            end
            local lbl = DJ:CatalogText(p.l)
            sb:SetText(lbl)
            local fs = sb:GetFontString()
            local tw = (fs and fs:GetStringWidth() or (#lbl * 6.5)) + 20
            tw = math.max(58, math.min(200, math.ceil(tw)))
            if tx + tw > maxRight and tx > 10 then
                tx = 10
                ty = ty - 24
                subTabRows = subTabRows + 1
            end
            sb:ClearAllPoints()
            sb:SetSize(tw, 20)
            sb:SetPoint("TOPLEFT", tx, ty)
            if i == activePIdx then sb:LockHighlight() else sb:UnlockHighlight() end
            local pickIdx = i
            local eid = selectedEntry.id
            sb:SetScript("OnClick", function()
                UI.catalogPageIdx[eid] = pickIdx
                UI:Refresh()
                local sName = page.scroll.GetName and page.scroll:GetName()
                local rBar = sName and _G[sName .. "ScrollBar"]
                if rBar and rBar.SetValue then rBar:SetValue(0) end
                page.scroll:SetVerticalScroll(0)
                updateCatalogItemsVirtual(page, true)
            end)
            sb:Show()
            tx = tx + tw + 4
        end
        for i = #pages + 1, #ui.subTabPool do
            ui.subTabPool[i]:Hide()
        end
    else
        for _, sb in ipairs(ui.subTabPool) do sb:Hide() end
    end
    ui.hdrBox:SetHeight(subTabRows > 0 and (52 + subTabRows * 24) or 52)

    -- Build display rows for active page (respecting search query + active Loot Filter!)
    -- If the user explicitly browses another class's locked tier/PvP set, bypass Loot Filter hiding so the set isn't blank!
    local lfResolvedCls = (lfDb.enabled and LF) and LF:ResolvedClass(lfDb) or nil
    local crossClassSet = (lfDb.enabled == true)
        and selectedEntry.cls and selectedEntry.cls ~= ""
        and lfResolvedCls and lfResolvedCls ~= selectedEntry.cls
    local lfActive = (lfDb.enabled == true) and not crossClassSet
    local lfHide = lfActive and (lfDb.mode ~= "dim")
    local entryNameMatched = (q ~= "") and (
        DJ:Lower(selectedEntry.n):find(q, 1, true)
        or DJ:Lower(DJ:CatalogText(selectedEntry.n)):find(q, 1, true)
        or (selectedEntry.sub and (DJ:Lower(selectedEntry.sub):find(q, 1, true) or DJ:Lower(DJ:CatalogText(selectedEntry.sub)):find(q, 1, true)))
        or DJ:Lower(activePage.l):find(q, 1, true)
        or DJ:Lower(DJ:CatalogText(activePage.l)):find(q, 1, true)
    )
    local filterItemsByQuery = (q ~= "") and not entryNameMatched

    local displayRows = {}
    local pendingHeader = nil
    local totalItemCount = 0
    local shownItemCount = 0

    for _, raw in ipairs((activePage and activePage.items) or {}) do
        local tag = raw[1]
        if tag == "H" then
            pendingHeader = { kind = "H", text = raw[2], icon = raw[3] }
        elseif tag == "S" then
            totalItemCount = totalItemCount + 1
            local spId = raw[2]
            local disp = DJ:SpellName(spId, raw[4])
            local qOk = (not filterItemsByQuery)
                or DJ:Lower(disp):find(q, 1, true)
                or (raw[4] and DJ:Lower(raw[4]):find(q, 1, true))
            if qOk then
                if pendingHeader then
                    displayRows[#displayRows + 1] = pendingHeader
                    pendingHeader = nil
                end
                shownItemCount = shownItemCount + 1
                displayRows[#displayRows + 1] = {
                    kind = "S",
                    spellID = spId,
                    icon = raw[3],
                    name = raw[4],
                    note = raw[5],
                    spellObj = { spellID = spId, name = raw[4], note = raw[5] },
                }
            end
        elseif type(tag) == "number" and tag > 0 then
            totalItemCount = totalItemCount + 1
            local disp = DJ:ItemName(tag, raw[3])
            local qOk = (not filterItemsByQuery)
                or DJ:Lower(disp):find(q, 1, true)
                or (raw[3] and DJ:Lower(raw[3]):find(q, 1, true))
                or (DJ.ruItems and DJ.ruItems[tag] and DJ:Lower(DJ.ruItems[tag]):find(q, 1, true))
            if qOk then
                local itemObj = {
                    itemID = tag,
                    quality = raw[2] or 3,
                    name = raw[3],
                    note = raw[4],
                    catalogSource = selectedEntry.n .. " — " .. activePage.l,
                }
                local matches = true
                if lfActive and LF then
                    matches = LF:Matches(tag, itemObj)
                end
                if matches or not lfHide then
                    if pendingHeader then
                        displayRows[#displayRows + 1] = pendingHeader
                        pendingHeader = nil
                    end
                    shownItemCount = shownItemCount + 1
                    local info = LF and LF:InspectItem(tag, itemObj) or nil
                    displayRows[#displayRows + 1] = {
                        kind = "I",
                        itemID = tag,
                        quality = raw[2] or 3,
                        displayName = disp,
                        note = raw[4] or "",
                        ilvl = info and info.ilvl or 0,
                        req = info and info.effReq or 0,
                        isBiS = LF and LF:IsItemBiSForActiveFilter(tag) or false,
                        dimmed = lfActive and not matches,
                        catKey = catKey,
                        entryId = selectedEntry.id,
                        pageIdx = activePIdx,
                        itemObj = itemObj,
                    }
                end
            end
        end
    end

    if lfActive then
        ui.hdrCount:SetText(DJ:F("{1} / {2} items", shownItemCount, totalItemCount))
    elseif crossClassSet then
        ui.hdrCount:SetText(DJ:F("{1} items", totalItemCount) .. "  |cff9a8e78(" .. L["All"] .. ")|r")
    else
        ui.hdrCount:SetText(DJ:F("{1} items", totalItemCount))
    end

    page.virtualRows = displayRows
    page.onVirtualScroll = updateCatalogItemsVirtual
    local rawScrollW = page.scroll:GetWidth() or 0
    page.content:SetWidth(math.max(200, ((rawScrollW > 100) and rawScrollW or 688) - 4))

    if #displayRows == 0 then
        page.y = 1
        updateCatalogItemsVirtual(page, true)
        ui.emptyText:SetText(lfActive
            and L["No items on this page match your active Loot Filter."]
            or L["No matching items on this page."])
        ui.emptyText:Show()
    else
        ui.emptyText:Hide()
        page.y = #displayRows * ITEM_ROW_H
        -- Defer virtual populate after Finish sets scroll height; call once now too!
        updateCatalogItemsVirtual(page, true)
    end
end
