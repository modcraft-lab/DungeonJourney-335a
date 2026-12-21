local _, DJ = ...
local UI = DJ.UI
local L = DJ.L
local Compat = DJ.Compat

DJ.SettingsPanel = {}
local S = DJ.SettingsPanel

S.options = {
    {key = "classFilter", perChar = true, label = "Highlight class specific loot and rewards",
        tooltip = "Dims loot and quest rewards unsuitable for your class, based on armor, weapons, class restrictions and stats. Unknown items stay visible."},
    {key = "hideCompleted", perChar = true, label = "Hide completed",
        tooltip = "Hides content whose primary journey goal is complete."},
    {key = "hideOutOfLevelRange", perChar = true, invert = true, label = "Show dungeons outside level range",
        tooltip = "Also shows dungeons whose recommended level range doesn't include your current level."},
    {key = "showBossPortraits", label = "Show boss portraits",
        tooltip = "Shows the boss's portrait on each dungeon card."},
    {key = "showBossSlain", label = "Show boss slain",
        tooltip = "Marks a defeated boss's portrait as slain (dims it, adds the Slain ribbon)."},
    {key = "showQuestMarkers", label = "Show quest marker on world map",
        tooltip = "Shows available (!) and turn-in (?) quest markers on the world map."},
    {key = "showLockedQuestMarkers", default = true, label = "Show quests you can't take yet (red !)",
        tooltip = "Also shows quests whose earlier steps are done but that are still blocked by reputation, an unfriendly quest giver, a profession, an item or a level up to 3 above yours. The tooltip says what is missing."},
    {key = "showDungeonMapBosses", label = "Show bosses on dungeon maps",
        tooltip = "Shows clickable boss portrait pins with spec-filtered loot tooltips on the World Map (M) inside dungeons and raids."},
    {key = "showDungeonMapQuests", label = "Show quests inside dungeon maps",
        tooltip = "Shows interior dungeon quest givers (!/?) and active quest objective pins on the World Map (M)."},
    {key = "autoSelectInstance", default = true, label = "Auto-select current dungeon or raid",
        tooltip = "When opening DungeonJourney inside a dungeon or raid, automatically opens that instance and its active difficulty."},
    {key = "showMinimapButton", minimap = true, label = "Show minimap button",
        tooltip = "Shows or hides the DungeonJourney button on the minimap. You can always open the journal with /dj."},
}

function S:ValueFor(opt)
    if opt.minimap then return not (DJ.global and DJ.global.minimap and DJ.global.minimap.hide == true) end
    if opt.global then return DJ.global[opt.key] == true end
    local bucket = opt.perChar and (DJ.db and DJ.db.filters) or (DJ.global and DJ.global.filters)
    local stored = bucket and bucket[opt.key]
    if stored == nil then stored = opt.default end
    local raw = stored == true
    if opt.invert then return not raw end
    return raw
end

function S:Apply(opt, checked)
    self:HideMenus()
    local value = checked
    if opt.invert then value = not checked end
    if opt.minimap then
        DJ.global.minimap = DJ.global.minimap or {}
        DJ.global.minimap.hide = not checked
        if DJ.Minimap and DJ.Minimap.ApplyVisibility then DJ.Minimap:ApplyVisibility() end
        return
    end
    if opt.global then
        DJ.global[opt.key] = value
        DJ:Refresh()
        if DJ.MapPins then DJ.MapPins:Refresh() end
        return
    end
    local bucket = opt.perChar and DJ.db.filters or DJ.global.filters
    bucket[opt.key] = value
    if opt.key == "showQuestMarkers" then
        DJ.global.filters.showQuestMarkersUserSet = true
    end
    if opt.key == "classFilter" and DJ.LootFilter then
        DJ.LootFilter:Settings().enabled = value
        if UI.RefreshLootFilterWindow then UI:RefreshLootFilterWindow() end
    end
    DJ:Refresh()
    if (opt.key == "showQuestMarkers" or opt.key == "showLockedQuestMarkers") and DJ.MapPins then DJ.MapPins:Refresh() end
    if (opt.key == "showDungeonMapBosses" or opt.key == "showDungeonMapQuests") and DJ.DungeonMapPins then
        DJ.DungeonMapPins:Refresh()
    end
end

function S:HideMenus()
    if self.markerStyleList then self.markerStyleList:Hide() end
    if self.languageList then self.languageList:Hide() end
end

local function createOpaquePopupMenu(name)
    local list = CreateFrame("Frame", name, UIParent)
    UI:Backdrop(list, true)
    list:SetBackdropColor(0.04, 0.036, 0.03, 1.0)
    list:SetBackdropBorderColor(0.75, 0.60, 0.28, 1.0)
    -- Explicit solid inner fill so ElvUI/third-party skins can never make the dropdown transparent
    local solidBg = list:CreateTexture(nil, "BACKGROUND")
    solidBg:SetTexture("Interface\\Buttons\\WHITE8X8")
    solidBg:SetPoint("TOPLEFT", 2, -2)
    solidBg:SetPoint("BOTTOMRIGHT", -2, 2)
    solidBg:SetVertexColor(0.04, 0.036, 0.03, 1.0)
    list.solidBg = solidBg
    list:SetFrameStrata("TOOLTIP")
    list:SetToplevel(true)
    list:SetFrameLevel(200)
    list:EnableMouse(true)
    list:SetClampedToScreen(true)
    list:Hide()
    list.rows = {}
    return list
end

local function anchorPopupToButton(list, button, menuH)
    list:ClearAllPoints()
    local btnBottom = button.GetBottom and button:GetBottom()
    if btnBottom and btnBottom < (menuH + 18) then
        list:SetPoint("BOTTOMLEFT", button, "TOPLEFT", 0, 2)
    else
        list:SetPoint("TOPLEFT", button, "BOTTOMLEFT", 0, -2)
    end
end

function S:SyncScrollLayout()
    local scroll = self.scroll
    local content = self.scrollContent
    if not scroll or not content then return end
    local sw = scroll:GetWidth() or 0
    if sw > 120 then
        content:SetWidth(sw)
    end
    local contentH = self.contentHeight or 396
    content:SetHeight(math.max(contentH, scroll:GetHeight() or 1))
    local maxScroll = math.max(0, math.floor(contentH - (scroll:GetHeight() or 0) + 0.5))
    local bar = _G["DungeonJourneySettingsScrollScrollBar"]
    if bar and bar.SetMinMaxValues then
        bar:SetMinMaxValues(0, maxScroll)
        local cur = math.min(scroll:GetVerticalScroll() or 0, maxScroll)
        bar:SetValue(cur)
        scroll:SetVerticalScroll(cur)
    end
    local canScroll = maxScroll > 1
    if bar then Compat.SetShown(bar, canScroll) end
    local up = _G["DungeonJourneySettingsScrollScrollBarScrollUpButton"]
    local dn = _G["DungeonJourneySettingsScrollScrollBarScrollDownButton"]
    if up then Compat.SetShown(up, canScroll) end
    if dn then Compat.SetShown(dn, canScroll) end
end

function S:Build()
    if self.panel then return self.panel end
    local panel = CreateFrame("Frame")
    panel.name = "DungeonJourney"
    self.panel = panel

    -- Fixed Top Header
    local title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", 16, -12)
    title:SetText("DungeonJourney (3.3.5a)")
    local subtitle = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    subtitle:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -4)
    subtitle:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -16, -32)
    subtitle:SetJustifyH("LEFT")
    subtitle:SetText(L["Dungeon preparation and quest journeys."])
    self.subtitle = subtitle

    local topRule = panel:CreateTexture(nil, "ARTWORK")
    topRule:SetTexture("Interface\\Buttons\\WHITE8X8")
    topRule:SetVertexColor(1, 1, 1, 0.14)
    topRule:SetHeight(1)
    topRule:SetPoint("TOPLEFT", panel, "TOPLEFT", 16, -46)
    topRule:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -16, -46)

    -- Scrollable middle area (does not overlap the header or the RaemasFooter on the stock UI or ElvUI)
    local scroll = CreateFrame("ScrollFrame", "DungeonJourneySettingsScroll", panel, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", panel, "TOPLEFT", 10, -52)
    scroll:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -30, 64)
    local content = CreateFrame("Frame", nil, scroll)
    content:SetSize(350, 400)
    scroll:SetScrollChild(content)
    scroll:EnableMouseWheel(true)
    scroll:SetScript("OnMouseWheel", function(sf, delta)
        S:HideMenus()
        local limit = math.max(0, math.floor((S.contentHeight or 400) - (sf:GetHeight() or 0) + 0.5))
        local target = math.floor(math.max(0, math.min(limit, (sf:GetVerticalScroll() or 0) - delta * 28)) + 0.5)
        local bar = _G["DungeonJourneySettingsScrollScrollBar"]
        if bar and bar.SetValue then bar:SetValue(target) end
        sf:SetVerticalScroll(target)
    end)
    scroll:HookScript("OnVerticalScroll", function() S:HideMenus() end)
    scroll:HookScript("OnSizeChanged", function() S:SyncScrollLayout() end)
    self.scroll = scroll
    self.scrollContent = content

    self.checks = {}
    self.checkLabels = {}
    local y = -4
    for i, opt in ipairs(self.options) do
        local check = CreateFrame("CheckButton", "DungeonJourneySettingsCheck" .. i, content, "UICheckButtonTemplate")
        check:SetPoint("TOPLEFT", 4, y)
        local label = content:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
        label:SetPoint("LEFT", check, "RIGHT", 4, 1)
        label:SetPoint("RIGHT", content, "RIGHT", -6, 0)
        label:SetJustifyH("LEFT")
        label:SetText(L[opt.label])
        check:SetScript("OnClick", function(self) S:Apply(opt, self:GetChecked() and true or false) end)
        UI:Tooltip(check, L[opt.label], L[opt.tooltip])
        self.checks[i] = check
        self.checkLabels[i] = label
        y = y - 26
    end

    self:BuildMarkerStyleDropdown(content, y - 8)
    self:BuildLanguageDropdown(content, y - 62)
    self.contentHeight = math.abs(y - 118)
    content:SetHeight(self.contentHeight)

    panel:SetScript("OnShow", function()
        S:Refresh()
        S:SyncScrollLayout()
    end)
    panel:HookScript("OnHide", function() S:HideMenus() end)
    if RaemasFooter_Attach then RaemasFooter_Attach(panel) end
    return panel
end

function S:MarkerStyleLabel(styleKey)
    local st = DJ.MapPins and DJ.MapPins.STYLE_BY_KEY and DJ.MapPins.STYLE_BY_KEY[styleKey]
    return st and L[st.label] or tostring(styleKey or "purple_icon")
end

function S:SetMarkerStyle(styleKey)
    if not (DJ.global and DJ.global.filters) then return end
    if DJ.MapPins and DJ.MapPins.STYLE_BY_KEY and not DJ.MapPins.STYLE_BY_KEY[styleKey] then
        styleKey = "purple_icon"
    end
    DJ.global.filters.questMarkerStyle = styleKey
    if self.panel then self:Refresh() end
    if DJ.MapPins then DJ.MapPins:Refresh() end
    if DJ.DungeonMapPins then DJ.DungeonMapPins:Refresh() end
end

function S:BuildMarkerStyleDropdown(parent, y)
    local label = parent:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    label:SetPoint("TOPLEFT", 6, y)
    label:SetText(L["World map quest marker style"])
    self.markerStyleLabel = label

    local button = UI:JournalButton(parent, 248, 24)
    button:SetPoint("TOPLEFT", label, "BOTTOMLEFT", 0, -5)
    local curKey = DJ.MapPins and DJ.MapPins:StyleKey() or "purple_icon"
    button:SetText(self:MarkerStyleLabel(curKey))
    UI:SetButtonIcon(button, "RIGHT", "Interface\\Buttons\\UI-SortArrow", 9, 8, {0, 0.5625, 0, 1.0}, 0.95, 0.82, 0.42, 0.95, 8)
    self.markerStyleButton = button
    button:HookScript("OnEnter", function(btn)
        if not GameTooltip then return end
        GameTooltip:SetOwner(btn, "ANCHOR_TOP")
        GameTooltip:SetText(L["World map quest marker style"], 1, 0.82, 0)
        GameTooltip:AddLine(L["Choose how DungeonJourney dungeon quest markers (! / ?) look on the World Map so they stay distinct from Questie pins."], 1, 1, 1, true)
        GameTooltip:Show()
    end)
    button:HookScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)

    -- Preview of the Available (!) and Turn-in (?) markers next to the dropdown
    local prevAvail = CreateFrame("Frame", nil, parent)
    prevAvail:SetSize(24, 24)
    prevAvail:SetPoint("LEFT", button, "RIGHT", 10, 0)
    self.markerPreviewAvail = prevAvail

    local prevTurn = CreateFrame("Frame", nil, parent)
    prevTurn:SetSize(24, 24)
    prevTurn:SetPoint("LEFT", prevAvail, "RIGHT", 6, 0)
    self.markerPreviewTurn = prevTurn

    if DJ.MapPins and DJ.MapPins.ApplyPinStyle then
        DJ.MapPins:ApplyPinStyle(prevAvail, curKey, false)
        DJ.MapPins:ApplyPinStyle(prevTurn, curKey, true)
    end

    local list = createOpaquePopupMenu("DungeonJourneyMarkerStyleList")
    self.markerStyleList = list

    local function build()
        local styles = (DJ.MapPins and DJ.MapPins.STYLES) or {}
        local width = math.max(248, button:GetWidth() or 248)
        local active = DJ.MapPins and DJ.MapPins:StyleKey() or "purple_icon"
        for i, st in ipairs(styles) do
            local row = list.rows[i]
            if not row then
                row = CreateFrame("Button", nil, list)
                row:SetHeight(24)
                row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
                row.check = row:CreateTexture(nil, "OVERLAY")
                row.check:SetSize(12, 12)
                row.check:SetPoint("LEFT", 7, 0)
                row.check:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
                row.text = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                row.text:SetPoint("LEFT", 24, 0)
                row.text:SetPoint("RIGHT", -10, 0)
                row.text:SetJustifyH("LEFT")
                row:SetScript("OnClick", function(self) list:Hide(); S:SetMarkerStyle(self.styleKey) end)
                list.rows[i] = row
            end
            row.styleKey = st.key
            row:SetFrameLevel(list:GetFrameLevel() + 2)
            row:SetPoint("TOPLEFT", list, "TOPLEFT", 5, -6 - (i - 1) * 24)
            row:SetPoint("TOPRIGHT", list, "TOPRIGHT", -5, -6 - (i - 1) * 24)
            local current = (active == st.key)
            Compat.SetShown(row.check, current)
            row.text:SetText(current and ("|cffffd100" .. L[st.label] .. "|r") or L[st.label])
            row:Show()
        end
        for i = #styles + 1, #list.rows do list.rows[i]:Hide() end
        local menuH = 12 + #styles * 24
        list:SetSize(width, menuH)
        anchorPopupToButton(list, button, menuH)
    end

    button:SetScript("OnClick", function()
        if S.languageList then S.languageList:Hide() end
        if list:IsShown() then list:Hide() else build(); list:Show() end
    end)
end

function S:LanguageLabel(setting)
    if setting == "auto" then
        local activeEntry = DJ.locales[DJ.activeLanguage]
        return L["Automatic"] .. " (" .. (activeEntry and activeEntry.name or DJ.activeLanguage) .. ")"
    end
    return DJ.locales[setting] and DJ.locales[setting].name or setting
end

function S:SetLanguage(setting)
    if DJ.global.language == setting then return end
    DJ.global.language = setting
    DJ:ApplyLanguage()
    if self.panel then self:Refresh() end
    if UI and UI.RefreshLanguageUI then
        UI:RefreshLanguageUI()
    else
        DJ:Refresh()
    end
end

function S:BuildLanguageDropdown(parent, y)
    local label = parent:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    label:SetPoint("TOPLEFT", 6, y)
    label:SetText(L["Language"])
    self.langLabel = label

    local button = UI:JournalButton(parent, 248, 24)
    button:SetPoint("TOPLEFT", label, "BOTTOMLEFT", 0, -5)
    button:SetText(self:LanguageLabel(DJ.global.language or "auto"))
    UI:SetButtonIcon(button, "RIGHT", "Interface\\Buttons\\UI-SortArrow", 9, 8, {0, 0.5625, 0, 1.0}, 0.95, 0.82, 0.42, 0.95, 8)
    self.languageButton = button
    button:HookScript("OnEnter", function(btn)
        if not GameTooltip then return end
        GameTooltip:SetOwner(btn, "ANCHOR_TOP")
        GameTooltip:SetText(L["Language"], 1, 0.82, 0)
        GameTooltip:AddLine(L["Automatic follows your game client's language and falls back to English when DungeonJourney is not available in it."], 1, 1, 1, true)
        GameTooltip:Show()
    end)
    button:HookScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)

    local list = createOpaquePopupMenu("DungeonJourneyLanguageList")
    self.languageList = list

    local function build()
        local entries = {{setting = "auto"}}
        for _, choice in ipairs(DJ:LanguageChoices()) do entries[#entries + 1] = {setting = choice.code} end
        local width = math.max(248, button:GetWidth() or 248)
        for i, entry in ipairs(entries) do
            local row = list.rows[i]
            if not row then
                row = CreateFrame("Button", nil, list)
                row:SetHeight(24)
                row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
                row.check = row:CreateTexture(nil, "OVERLAY")
                row.check:SetSize(12, 12)
                row.check:SetPoint("LEFT", 7, 0)
                row.check:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
                row.text = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                row.text:SetPoint("LEFT", 24, 0)
                row.text:SetPoint("RIGHT", -10, 0)
                row.text:SetJustifyH("LEFT")
                row:SetScript("OnClick", function(self) list:Hide(); S:SetLanguage(self.setting) end)
                list.rows[i] = row
            end
            row.setting = entry.setting
            row:SetFrameLevel(list:GetFrameLevel() + 2)
            row:SetPoint("TOPLEFT", list, "TOPLEFT", 5, -6 - (i - 1) * 24)
            row:SetPoint("TOPRIGHT", list, "TOPRIGHT", -5, -6 - (i - 1) * 24)
            local current = (DJ.global.language or "auto") == entry.setting
            local lbl = S:LanguageLabel(entry.setting)
            Compat.SetShown(row.check, current)
            row.text:SetText(current and ("|cffffd100" .. lbl .. "|r") or lbl)
            row:Show()
        end
        for i = #entries + 1, #list.rows do list.rows[i]:Hide() end
        local menuH = 12 + #entries * 24
        list:SetSize(width, menuH)
        anchorPopupToButton(list, button, menuH)
    end
    button:SetScript("OnClick", function()
        if S.markerStyleList then S.markerStyleList:Hide() end
        if list:IsShown() then list:Hide() else build(); list:Show() end
    end)
end

function S:Refresh()
    self:Build()
    if self.subtitle then self.subtitle:SetText(L["Dungeon preparation and quest journeys."]) end
    if self.langLabel then self.langLabel:SetText(L["Language"]) end
    if self.markerStyleLabel then self.markerStyleLabel:SetText(L["World map quest marker style"]) end
    for i, opt in ipairs(self.options) do
        self.checks[i]:SetChecked(self:ValueFor(opt))
        if self.checkLabels and self.checkLabels[i] then
            self.checkLabels[i]:SetText(L[opt.label])
        end
        UI:Tooltip(self.checks[i], L[opt.label], L[opt.tooltip])
    end
    local curStyle = DJ.MapPins and DJ.MapPins:StyleKey() or "purple_icon"
    if self.markerStyleButton then
        self.markerStyleButton:SetText(self:MarkerStyleLabel(curStyle))
    end
    if DJ.MapPins and DJ.MapPins.ApplyPinStyle then
        if self.markerPreviewAvail then DJ.MapPins:ApplyPinStyle(self.markerPreviewAvail, curStyle, false) end
        if self.markerPreviewTurn then DJ.MapPins:ApplyPinStyle(self.markerPreviewTurn, curStyle, true) end
    end
    if self.languageButton then
        self.languageButton:SetText(self:LanguageLabel(DJ.global.language or "auto"))
    end
    self:SyncScrollLayout()
end

function S:Register()
    if self.registered then return end
    local panel = self:Build()
    self.registered = pcall(function()
        if InterfaceOptions_AddCategory then
            InterfaceOptions_AddCategory(panel)
        end
    end)
end

function S:Open()
    if InCombatLockdown and InCombatLockdown() then
        DJ:Print(L["Cannot open interface options during combat."])
        return
    end
    self:Register()
    self:Refresh()
    if InterfaceOptionsFrame_OpenToCategory then
        InterfaceOptionsFrame_OpenToCategory(self.panel)
        InterfaceOptionsFrame_OpenToCategory(self.panel)
    else
        DJ:Print(L["Settings panel unavailable on this client. Try Escape > Options > AddOns > DungeonJourney."])
    end
end
