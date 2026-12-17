local _, DJ = ...
local UI = DJ.UI
local L = DJ.L
local A = DJ.Attunements
local Compat = DJ.Compat
local function Tr(text) return DJ:Tr(text) end

UI.TabPages = {Quests = true, DungeonAttunements = true, RaidAttunements = true, LootSearch = true, Catalog = true, Wishlist = true}
local tabs = {
    {label = "Dungeons",         page = "Overview",           width = 96,  also = {Overview = true, Preparation = true, Dungeons = true}},
    {label = "All Quests",       page = "Quests",             width = 90},
    {label = "Dungeon Keys",     page = "DungeonAttunements", width = 94},
    {label = "Raid Attunements", page = "RaidAttunements",    width = 128},
    {label = "Loot Search",      page = "LootSearch",         width = 104},
    {label = "Catalog",          page = "Catalog",            width = 74},
    {label = "Wishlist",         page = "Wishlist",           width = 118, isWishlist = true},
}

local STAR_TAB_ICON   = "|TInterface\\AddOns\\DungeonJourney\\Media\\FavouriteStar:12:12:0:0|t "
local FILTER_BTN_ICON = "|TInterface\\Icons\\INV_Misc_Spyglass_03:13:13:0:0:64:64:5:59:5:59|t "

function UI:CreateTabs(f)
    if self.tabButtons then return end

    -- Subtle structural shelf behind primary navigation tabs
    local tabShelf = f:CreateTexture(nil, "BORDER")
    tabShelf:SetTexture("Interface\\Buttons\\WHITE8X8")
    tabShelf:SetPoint("TOPLEFT", 5, -45)
    tabShelf:SetPoint("TOPRIGHT", -5, -45)
    tabShelf:SetHeight(30)
    tabShelf:SetVertexColor(0.022, 0.019, 0.016, 0.96)
    self.tabShelf = tabShelf

    -- Continuous bronze-gold tab-rail rule at y = -74 (inactive tabs sit behind it, active tab seamlessly covers it)
    local railFrame = CreateFrame("Frame", nil, f)
    railFrame:SetPoint("TOPLEFT", 14, -74)
    railFrame:SetPoint("TOPRIGHT", -14, -74)
    railFrame:SetHeight(2)
    railFrame:SetFrameLevel((f:GetFrameLevel() or 1) + 4)
    local railLine = railFrame:CreateTexture(nil, "ARTWORK")
    railLine:SetTexture("Interface\\Buttons\\WHITE8X8")
    railLine:SetPoint("TOPLEFT", 0, 0)
    railLine:SetPoint("TOPRIGHT", 0, 0)
    railLine:SetHeight(1)
    railLine:SetVertexColor(0.76, 0.59, 0.25, 0.94)
    local railShadow = railFrame:CreateTexture(nil, "BORDER")
    railShadow:SetTexture("Interface\\Buttons\\WHITE8X8")
    railShadow:SetPoint("TOPLEFT", 0, -1)
    railShadow:SetPoint("TOPRIGHT", 0, -1)
    railShadow:SetHeight(1)
    railShadow:SetVertexColor(0.0, 0.0, 0.0, 0.72)
    self.tabRailFrame = railFrame

    self.tabButtons = {}
    local x = 18
    for i, tab in ipairs(tabs) do
        local b = self:NavTabButton(f, tab.width, 27)
        b:SetPoint("TOPLEFT", x, -47)
        b:SetText(tab.isWishlist and (STAR_TAB_ICON .. L[tab.label]) or L[tab.label])
        local targetPage = tab.page
        b:SetScript("OnClick", function() UI:Show(targetPage) end)
        self.tabButtons[i] = b
        x = x + tab.width + 3
    end

    -- Clear visual break between page navigation tabs and the global Loot Filter utility button
    local utilDiv = f:CreateTexture(nil, "ARTWORK")
    utilDiv:SetTexture("Interface\\Buttons\\WHITE8X8")
    utilDiv:SetSize(1, 20)
    utilDiv:SetPoint("TOPRIGHT", -254, -50)
    utilDiv:SetVertexColor(0.56, 0.44, 0.22, 0.68)
    self.tabUtilDiv = utilDiv

    local lfBtn = self:UtilityFilterButton(f, 228, 22)
    lfBtn:SetPoint("TOPRIGHT", -18, -49)
    lfBtn:SetFrameLevel((f:GetFrameLevel() or 1) + 5)
    lfBtn:SetScript("OnClick", function() UI:ToggleLootFilter() end)
    self.lootFilterTabBtn = lfBtn
end

function UI:UpdateTabs()
    if not self.tabButtons then return end
    local x = 18
    local wlCount = DJ.Wishlist and DJ.Wishlist:Count() or 0
    for i, tab in ipairs(tabs) do
        local b = self.tabButtons[i]
        if tab.isWishlist then
            local suffix = (wlCount > 0) and (" (" .. wlCount .. ")") or ""
            b:SetText(STAR_TAB_ICON .. L[tab.label] .. suffix)
        else
            b:SetText(L[tab.label])
        end
        b:Show()
        b:ClearAllPoints()
        b:SetPoint("TOPLEFT", x, -47)
        x = x + tab.width + 3
        local on = (self.active == tab.page) or (tab.also and tab.also[self.active]) or false
        if on then b:LockHighlight() else b:UnlockHighlight() end
    end
    if self.headerSearchPlaceholder then
        self.headerSearchPlaceholder:SetText(L["Search dungeons or items..."])
    end
    if self.detailBack then
        self.detailBack:SetText("<- " .. L["Back"])
    end
    if self.lootFilterTabBtn and DJ.LootFilter then
        self.lootFilterTabBtn:SetText(FILTER_BTN_ICON .. DJ.LootFilter:ButtonSummary())
        if DJ.LootFilter:Settings().enabled then
            self.lootFilterTabBtn:LockHighlight()
        else
            self.lootFilterTabBtn:UnlockHighlight()
        end
    end
end

local function meta(node)
    local q = DJ.Data and DJ.Data.quests and DJ.Data.quests[node.id]
    local locTitle = DJ:QuestTitle(node.id)
    local locObj   = DJ:QuestObjective(node.id)
    return {
        title = locTitle or (q and DJ.Tracker:Title(node.id)) or Tr(node.name),
        start = (q and q.start) or node.start,
        startZone = (q and q.startZone) or node.startZone,
        finish = (q and q.finish) or node.finish,
        finishZone = (q and q.finishZone) or node.finishZone,
        objective = locObj or (q and q.objective and Tr(q.objective)) or (node.objective and Tr(node.objective)),
        minLevel = (q and q.minLevel) or node.minLevel,
    }
end

function UI:AttunementRow(page, def, path, node, indent, current, onClick, selected)
    local row = self:Take(page, "attRow", function(parent)
        local b = CreateFrame("Button", nil, parent)
        b.icon = b:CreateTexture(nil, "ARTWORK")
        b.icon:SetSize(24, 24)
        b.icon:SetPoint("TOPLEFT", 8, -9)
        b.title = b:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        b.title:SetPoint("TOPLEFT", 40, -8)
        b.title:SetJustifyH("LEFT")
        b.body = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        b.body:SetJustifyH("LEFT")
        b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
        return b
    end)
    local m = meta(node)
    local state, reason, raw = A:NodeStatus(def, path, node)
    if row.check then row.check:Hide() end
    row:SetPoint("TOPLEFT", 8 + indent, -page.y)
    row:SetWidth(page.width - 20 - indent)
    row.title:ClearAllPoints()
    row.title:SetPoint("TOPLEFT", 40, -8)
    row.title:SetWidth(page.width - 74 - indent)
    row.body:SetWidth(page.width - 74 - indent)

    local display = m.title .. (node.startItem and (" (" .. L["Drop Quest"] .. ")") or "")
    local tag = node.optional and (" | " .. L["Optional"]) or ""
    row.title:SetText(display .. tag .. (current and (" | " .. L["Current step"]) or ""))
    row.title:SetTextColor(unpack(current and {1, 0.82, 0.2} or (state == "completed" and UI.colors.completed or {0.95, 0.92, 0.83})))

    local body
    if state == "completed" then
        body = L["Handed in"] .. (m.finish and (" | " .. Tr(m.finish)) or "")
    elseif state == "unknown" then
        body = L[reason or "Status unknown"]
    elseif state == "locked" then
        if type(reason) == "table" then
            local names = {}
            for i, id in ipairs(reason) do
                if i <= 3 then names[#names + 1] = meta({id = id, name = tostring(id)}).title end
            end
            body = L["Requires"] .. ": " .. table.concat(names, ", ") .. (#reason > 3 and "..." or "")
        else
            body = tostring(reason or "")
        end
    else
        local where = (m.start and Tr(m.start) or "") .. ((m.startZone and (" | " .. Tr(m.startZone))) or "")
        if raw == "accepted" then body = L["Picked up"] .. " | " .. where
        elseif raw == "objective_complete" then body = L["Completed"] .. " | " .. DJ:F("Turn in to {1}", Tr(m.finish or ""))
        else body = where end
    end
    if node.startItem and state ~= "completed" then
        local count = A:ItemCount(node.startItem)
        if count and count > 0 then body = body .. " | " .. L["The quest item is in your bags."] end
    end
    row.body:ClearAllPoints()
    row.body:SetPoint("TOPLEFT", row.title, "BOTTOMLEFT", 0, -4)
    row.body:SetText(body)

    local iconState = (raw == "accepted" or raw == "objective_complete") and state == "available" and "accepted" or state
    row.icon:SetDesaturated(iconState == "accepted")
    row.icon:SetTexture(UI.textures[iconState] or UI.textures.unknown)
    row.icon:SetVertexColor(unpack(iconState == "accepted" and UI.colors.locked or UI.colors[iconState] or UI.colors.unknown))
    row:SetScript("OnClick", onClick)
    row:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(display, 1, 0.82, 0)
        if m.objective then GameTooltip:AddLine(m.objective, 1, 1, 1, true) end
        if m.start then GameTooltip:AddLine(L["Start"] .. ": " .. Tr(m.start) .. (m.startZone and (" | " .. Tr(m.startZone)) or ""), 0.8, 0.8, 0.8, true) end
        if m.finish then GameTooltip:AddLine(L["Turn in"] .. ": " .. Tr(m.finish) .. (m.finishZone and (" | " .. Tr(m.finishZone)) or ""), 0.8, 0.8, 0.8, true) end
        GameTooltip:AddLine(DJ:F("Quest ID {1}", node.id) .. (m.minLevel and (" | " .. DJ:F("Minimum level {1}", m.minLevel)) or ""), 0.6, 0.6, 0.6)
        GameTooltip:Show()
    end)
    row:SetScript("OnLeave", function() GameTooltip:Hide() end)
    if current or selected then row:LockHighlight() else row:UnlockHighlight() end
    local height = row.title:GetStringHeight() + row.body:GetStringHeight() + 26
    row:SetHeight(math.max(48, height))
    page.y = page.y + math.max(48, height) + 3
    return row
end

UI.AttunementPages = {DungeonAttunements = "DUNGEON_ATTUNEMENT", RaidAttunements = "RAID_ATTUNEMENT"}
UI.attSelected = UI.attSelected or {}
UI.attNode = UI.attNode or {}
local RAID_STYLE    = {border = {0.9, 0.45, 0.15}, fill = {0.17, 0.075, 0.05}, title = {1, 0.62, 0.3}}
local DUNGEON_STYLE = {border = {0.45, 0.62, 0.85}, fill = {0.055, 0.085, 0.15}, title = {0.6, 0.78, 1}}
local function styleFor(def) return def.instanceType == "Raid" and RAID_STYLE or DUNGEON_STYLE end

local ACCESS_TEXT = {
    PERSONAL = "Personal: every character has to complete this attunement itself.",
    GROUP_KEY = "Group key: a party member holding the key can open the entrance for the group. This does not complete your own attunement.",
}

function UI:AttunementDefs(category)
    local list = {}
    for _, def in ipairs(A.list) do
        if def.category == category and A:DefAvailable(def) then list[#list + 1] = def end
    end
    return list
end

function UI:SelectedAttunement(category)
    local defs = self:AttunementDefs(category)
    for _, def in ipairs(defs) do if def.id == self.attSelected[category] then return def, defs end end
    return defs[1], defs
end

function UI:SelectAttunement(category, id)
    self.attSelected[category] = id
    self.attNode[category] = nil
    self:Refresh()
end

function UI:SelectAttunementNode(category, nodeID)
    self.attNode[category] = (self.attNode[category] ~= nodeID) and nodeID or nil
    self:Refresh()
end

local function artworkFor(def)
    if not DJ.Features.artwork or not def.artKey then return nil end
    local d = DJ.Data:GetDungeon(def.artKey)
    if not d then return nil end
    local tex = d.homeArt or (d.artwork and d.artwork.texture)
    if tex then
        return d.artwork or d, tex, d
    end
    return nil
end

function UI:RefreshAttunementRail(category)
    local rail = self.rail
    local selected, defs = self:SelectedAttunement(category)
    local count = #defs
    rail.activeCount = count
    rail.content:SetHeight(math.max(1, count * 68 - 6))
    for i = #rail.slotPool + 1, count do
        local slot = CreateFrame("Button", nil, rail.content)
        slot.bg = slot:CreateTexture(nil, "BACKGROUND")
        slot.bg:SetTexture("Interface\\Buttons\\WHITE8X8")
        slot.bg:SetAllPoints()
        slot.icon = slot:CreateTexture(nil, "ARTWORK")
        slot.icon:SetPoint("TOPLEFT", 2, -2)
        slot.icon:SetPoint("BOTTOMRIGHT", -2, 2)
        slot:SetSize(62, 62)
        slot:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
        slot:EnableMouseWheel(true)
        slot:SetScript("OnMouseWheel", function(_, delta) UI:ScrollBy(rail.scroll, rail.content, -delta * 68) end)
        rail.slotPool[i] = slot
    end
    for i, slot in ipairs(rail.slotPool) do
        slot:ClearAllPoints()
        if i <= count then slot:SetPoint("TOP", rail.content, "TOP", 0, -(i - 1) * 68) end
    end
    local maxOffset = math.max(0, rail.content:GetHeight() - rail.scroll:GetHeight())
    rail.scroll:SetVerticalScroll(math.floor(math.min(rail.scroll:GetVerticalScroll(), maxOffset) + 0.5))
    local canScroll = maxOffset > 0
    Compat.SetShown(rail.up, canScroll)
    Compat.SetShown(rail.down, canScroll)
    Compat.SetEnabled(rail.up, canScroll)
    Compat.SetEnabled(rail.down, canScroll)

    for i, slot in ipairs(rail.slotPool) do
        local def = defs[i]
        if not def then
            slot:Hide()
        else
            slot.dungeonKey = nil
            if slot.favPip then slot.favPip:Hide() end
            local style = styleFor(def)
            local shown = false
            local keyItem = A:KeyItem(def)
            if keyItem then
                local kIcon = self:ItemIcon(keyItem)
                if kIcon and kIcon ~= "Interface\\Icons\\INV_Misc_QuestionMark" then
                    slot.icon:SetTexture(kIcon)
                    slot.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
                    shown = true
                end
            end
            if not shown then
                local asset, texture, d = artworkFor(def)
                if asset and texture then
                    local ok, loaded = pcall(slot.icon.SetTexture, slot.icon, texture)
                    if ok and loaded then
                        local rc = d and d.railTexCoord
                        if rc then
                            slot.icon:SetTexCoord(rc[1], rc[2], rc[3], rc[4])
                        else
                            slot.icon:SetTexCoord(0.23, 0.77, 0.28, 0.82)
                        end
                        shown = true
                    end
                end
            end
            if not shown then
                local bIcon = def.dungeonKey and DJ.BossArt and DJ.BossArt:IconForDungeon(def.dungeonKey)
                slot.icon:SetTexture(bIcon or "Interface\\Icons\\INV_Misc_Key_03")
                slot.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            end
            local current = selected and def.id == selected.id
            slot.bg:SetVertexColor(current and style.border[1] or 0.34, current and style.border[2] or 0.28, current and style.border[3] or 0.18, 1)
            local defID = def.id
            slot:SetScript("OnClick", function() UI:SelectAttunement(category, defID) end)
            self:Tooltip(slot, Tr(def.instanceName), DJ:ItemName(A:KeyItem(def), def.attunementName))
        end
    end
    self:CullRail()
end

function UI:AttunementKeyRow(page, def, indent)
    local keyItem = A:KeyItem(def)
    if not keyItem then return end
    local row = self:Take(page, "attRow", function(parent)
        local b = CreateFrame("Button", nil, parent)
        b.icon = b:CreateTexture(nil, "ARTWORK")
        b.icon:SetSize(24, 24)
        b.icon:SetPoint("TOPLEFT", 8, -9)
        b.title = b:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        b.title:SetPoint("TOPLEFT", 40, -8)
        b.title:SetJustifyH("LEFT")
        b.body = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        b.body:SetJustifyH("LEFT")
        b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
        return b
    end)
    local count = A:ItemCount(keyItem)
    local owned = count ~= nil and count > 0
    row:SetPoint("TOPLEFT", 8 + indent, -page.y)
    row:SetWidth(page.width - 20 - indent)
    row.title:ClearAllPoints()
    row.title:SetPoint("TOPLEFT", 40, -8)
    row.title:SetWidth(page.width - 74 - indent)
    row.body:SetWidth(page.width - 74 - indent)

    local keyTitle = DJ:ItemName(keyItem, def.keyName)
    row.title:SetText(keyTitle)
    row.title:SetTextColor(unpack(owned and UI.colors.completed or {0.95, 0.92, 0.83}))
    row.body:ClearAllPoints()
    row.body:SetPoint("TOPLEFT", row.title, "BOTTOMLEFT", 0, -4)
    local bodyText = (owned and L["Key in your bags"] or L["Key not in your bags"])
    if def.source then bodyText = bodyText .. " — " .. Tr(def.source) end
    row.body:SetText(bodyText)

    row.icon:SetDesaturated(false)
    row.icon:SetTexture(self:ItemIcon(keyItem))
    row.icon:SetVertexColor(1, 1, 1, 1)
    if not row.check then
        row.check = row:CreateTexture(nil, "OVERLAY")
        row.check:SetTexture("Interface\\Buttons\\UI-CheckBox-Check")
        row.check:SetSize(18, 18)
        row.check:SetPoint("BOTTOMRIGHT", row.icon, "BOTTOMRIGHT", 5, -5)
    end
    Compat.SetShown(row.check, owned)
    Compat.BindItemButton(row, {itemID = keyItem, name = def.keyName, quality = 1, note = def.source})
    row:UnlockHighlight()
    local height = math.max(48, row.title:GetStringHeight() + row.body:GetStringHeight() + 26)
    row:SetHeight(height)
    page.y = page.y + height + 3
end

function UI:RenderAttunementChain(page, def, path, pathName, category)
    if pathName and pathName ~= "Both" then
        self:Text(page, DJ:F("{1} path", L[pathName]), "GameFontHighlightSmall")
    end
    local nodes = A:DisplayNodes(def, path)
    local nextNode = A:NextStep(def, path)
    local picked = self.attNode[category]
    local previous
    for _, node in ipairs(nodes) do
        local indent = 24
        if previous and not node.optional and not previous.optional then
            self:Connector(page, indent)
        end
        local id = node.id
        self:AttunementRow(page, def, path, node, indent, nextNode == node, function() UI:SelectAttunementNode(category, id) end, picked == id)
        previous = node
    end
end

function UI:RenderAttunementPage(page, category, title)
    local def = self:SelectedAttunement(category)
    local headerPage = page.attHeader
    if not def then
        if headerPage then self:Begin(headerPage) end
        if page.questBox then page.questBox:Hide() end
        self:Text(page, L[title], "GameFontNormalLarge")
        self:Text(page, L["No dungeons match the current filters."])
        return
    end
    if not headerPage then
        headerPage = {content = page.frame}
        page.attHeader = headerPage
        page.questBox = CreateFrame("Frame", nil, page.frame)
        self:Backdrop(page.questBox, true)
        page.questBox:SetFrameLevel(page.frame:GetFrameLevel())
    end
    page.questBox:Show()
    local path, pathName = A:Path(def)
    local state, label = A:EntryStatus(def)
    local completed, total = 0, 0
    if path then completed, total = A:Progress(def, path) end
    local minLevel = A:MinLevel(def, path)
    local style = styleFor(def)

    headerPage.width = page.frame:GetWidth() + 4
    self:Begin(headerPage)
    local statusColor = state == "completed" and UI.colors.completed or state == "unknown" and UI.colors.unknown or UI.colors.available
    local parts = {}
    if minLevel then parts[#parts + 1] = DJ:F("Minimum level {1}", minLevel) end
    if path and #path.nodes > 0 then parts[#parts + 1] = DJ:F("{1}/{2} steps completed", completed, total) end
    if label and label ~= "" then parts[#parts + 1] = L[label] end

    local header = self:Header(headerPage, Tr(def.instanceName), {
        {text = L[def.instanceType] .. " | " .. DJ:ItemName(A:KeyItem(def), def.attunementName)},
        {text = table.concat(parts, " | "), color = statusColor},
    })
    if not header.background then
        header.background = header:CreateTexture(nil, "BORDER")
        header.background:SetPoint("TOPLEFT", 5, -5)
        header.background:SetPoint("BOTTOMRIGHT", -5, 5)
        header.shade = header:CreateTexture(nil, "ARTWORK")
        header.shade:SetPoint("TOPLEFT", 5, -5)
        header.shade:SetPoint("BOTTOMRIGHT", -5, 5)
        Compat.SetColorTexture(header.shade, 0, 0, 0, 0.70)
        header:HookScript("OnSizeChanged", function(self) UI:CropDungeonBackground(self) end)
    end
    header:SetBackdropColor(style.fill[1], style.fill[2], style.fill[3], 1)
    header:SetBackdropBorderColor(style.border[1], style.border[2], style.border[3], 1)
    header.title:SetTextColor(unpack(style.title))

    header.customTexCoord = nil
    header.backgroundAspect = nil
    header.background:Hide()
    header.shade:Hide()
    header.background:SetTexture(nil)
    local asset, texture, d = artworkFor(def)
    if asset and texture then
        local ok, loaded = pcall(header.background.SetTexture, header.background, texture)
        if ok and loaded then
            header.customTexCoord = (d and d.homeTexCoord) or (asset and asset.texCoord)
            header.backgroundAspect = (asset and asset.aspect) or (4 / 3)
            self:CropDungeonBackground(header)
            header.background:Show()
            header.shade:Show()
        end
    end

    local questTop = 8 + header:GetHeight() + 10
    page.questBox:ClearAllPoints()
    page.questBox:SetPoint("TOPLEFT", 8, -questTop)
    page.questBox:SetPoint("BOTTOMRIGHT", -8, 0)
    page.questBox:SetBackdropBorderColor(style.border[1] * 0.75, style.border[2] * 0.75, style.border[3] * 0.75, 1)
    page.scroll:ClearAllPoints()
    page.scroll:SetPoint("TOPLEFT", page.questBox, "TOPLEFT", 0, -8)
    page.scroll:SetPoint("BOTTOMRIGHT", page.questBox, "BOTTOMRIGHT", -28, 8)
    if page.topFade then page.topFade:Hide() end
    if page.bottomFade then page.bottomFade:Hide() end
    if page.attKey ~= def.id then page.scroll:SetVerticalScroll(0) end
    page.attKey = def.id

    if path and #path.nodes > 0 then
        self:RenderAttunementChain(page, def, path, pathName, category)
    else
        self:Text(page, L["No quest chain required"], "GameFontHighlightSmall")
    end
    self:AttunementKeyRow(page, def, 12)
end

function UI:RenderAttunementPane(page)
    page.questDetails = true
    local category = self.AttunementPages[self.active]
    local def = category and self:SelectedAttunement(category)
    if not def then return end
    local path = A:Path(def)
    if not path then return end

    local picked = self.attNode[category]
    local node
    if picked then
        for _, n in ipairs(A:DisplayNodes(def, path)) do
            if n.id == picked then node = n end
        end
    end
    if not node then
        self.attNode[category] = nil
        self:Text(page, DJ:ItemName(def.keyItem, def.attunementName), "GameFontNormalLarge"):SetFont(DJ:Font("Fonts\\MORPHEUS.TTF"), 19, "OUTLINE")
        self:Text(page, L[def.instanceType] .. " | " .. Tr(def.instanceName), "GameFontHighlightSmall")
        self:Text(page, L[ACCESS_TEXT[def.accessType] or ACCESS_TEXT.PERSONAL])
        if def.source then self:Text(page, Tr(def.source)) end
        if def.note then self:Text(page, Tr(def.note), "GameFontHighlightSmall", {1, 0.86, 0.5}) end
        if def.reputation then
            local standing = A:Standing(def.reputation.factionID)
            local names = {[4] = "Neutral", [5] = "Friendly", [6] = "Honored", [7] = "Revered", [8] = "Exalted"}
            self:Text(page, DJ:F("{1} standing: {2}", Tr(def.reputation.name), standing and (names[standing] and L[names[standing]] or tostring(standing)) or L["Unknown"]))
        end
        local nextNode = A:NextStep(def, path)
        if nextNode then
            local m = meta(nextNode)
            self:Text(page, L["Next step"], "GameFontNormal")
            self:Text(page, m.title .. ((m.start and (" | " .. Tr(m.start))) or "") .. ((m.startZone and (" | " .. Tr(m.startZone))) or ""))
        end
        if #path.nodes > 0 then
            self:Text(page, L["Select a quest in the list for details."], "GameFontHighlightSmall")
        end
        return
    end

    local m = meta(node)
    local state, reason, raw = A:NodeStatus(def, path, node)
    self:Buttons(page, {{text = L["Back"], width = 120, click = function() UI.attNode[category] = nil; UI:Refresh() end}})
    self:Text(page, m.title, "GameFontNormalLarge")
    local statusText
    if state == "completed" then statusText = L["Handed in"]
    elseif state == "unknown" then statusText = L[reason or "Status unknown"]
    elseif state == "locked" then
        statusText = type(reason) == "table" and L["Prerequisites incomplete"] or tostring(reason)
    else
        statusText = (raw == "accepted" and L["Picked up"]) or (raw == "objective_complete" and L["Completed"]) or L["Not picked up"]
    end
    local iconState = (raw == "accepted" or raw == "objective_complete") and state == "available" and "accepted" or state
    self:Text(page, "|T" .. (UI.textures[iconState] or UI.textures.unknown) .. ":20|t " .. statusText, nil, UI.colors[iconState] or UI.colors.unknown)
    if m.objective then self:Text(page, m.objective) end
    if m.start then
        self:Text(page, L["Start"], "GameFontNormal")
        self:Text(page, Tr(m.start) .. (m.startZone and (" | " .. Tr(m.startZone)) or ""))
    end
    if m.finish then
        self:Text(page, L["Turn in"], "GameFontNormal")
        self:Text(page, Tr(m.finish) .. (m.finishZone and (" | " .. Tr(m.finishZone)) or ""))
    end
    self:Text(page, DJ:F("Quest ID {1}", node.id) .. (m.minLevel and (" | " .. DJ:F("Minimum level {1}", m.minLevel)) or ""), "GameFontHighlightSmall")
end

function UI:RenderDungeonAttunements(page) self:RenderAttunementPage(page, "DUNGEON_ATTUNEMENT", "Dungeon Keys") end
function UI:RenderRaidAttunements(page) self:RenderAttunementPage(page, "RAID_ATTUNEMENT", "Raid Attunements") end
