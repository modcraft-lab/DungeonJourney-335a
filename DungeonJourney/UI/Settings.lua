local _, DJ = ...
local UI = DJ.UI
local L = DJ.L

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
    if opt.key == "showQuestMarkers" and DJ.MapPins then DJ.MapPins:Refresh() end
    if (opt.key == "showDungeonMapBosses" or opt.key == "showDungeonMapQuests") and DJ.DungeonMapPins then
        DJ.DungeonMapPins:Refresh()
    end
end

function S:Build()
    if self.panel then return self.panel end
    local panel = CreateFrame("Frame")
    panel.name = "DungeonJourney"
    self.panel = panel
    local title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", 16, -16)
    title:SetText("DungeonJourney (3.3.5a)")
    local subtitle = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    subtitle:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -8)
    subtitle:SetText(L["Dungeon preparation and quest journeys."])
    self.subtitle = subtitle
    self.checks = {}
    self.checkLabels = {}
    local y = -54
    for i, opt in ipairs(self.options) do
        local check = CreateFrame("CheckButton", "DungeonJourneySettingsCheck" .. i, panel, "UICheckButtonTemplate")
        check:SetPoint("TOPLEFT", 14, y)
        local label = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
        label:SetPoint("LEFT", check, "RIGHT", 4, 1)
        label:SetText(L[opt.label])
        check:SetScript("OnClick", function(self) S:Apply(opt, self:GetChecked() and true or false) end)
        UI:Tooltip(check, L[opt.label], L[opt.tooltip])
        self.checks[i] = check
        self.checkLabels[i] = label
        y = y - 26
    end
    self:BuildLanguageDropdown(panel, y - 8)
    panel:SetScript("OnShow", function() S:Refresh() end)
    if RaemasFooter_Attach then RaemasFooter_Attach(panel) end
    return panel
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

function S:BuildLanguageDropdown(panel, y)
    local label = panel:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    label:SetPoint("TOPLEFT", 16, y)
    label:SetText(L["Language"])
    self.langLabel = label
    local button = CreateFrame("Button", "DungeonJourneyLanguageButton", panel, "UIPanelButtonTemplate")
    button:SetSize(240, 24)
    button:SetPoint("TOPLEFT", label, "BOTTOMLEFT", 0, -6)
    button:SetText(self:LanguageLabel(DJ.global.language or "auto") .. "  v")
    self.languageButton = button
    UI:Tooltip(button, L["Language"], L["Automatic follows your game client's language and falls back to English when DungeonJourney is not available in it."])

    local list = CreateFrame("Frame", "DungeonJourneyLanguageList", panel)
    UI:Backdrop(list, true)
    list:SetFrameStrata("FULLSCREEN_DIALOG")
    list:SetClampedToScreen(true)
    list:Hide()
    list:SetPoint("TOPLEFT", button, "BOTTOMLEFT", 0, 2)
    list.rows = {}
    self.languageList = list

    local function build()
        local entries = {{setting = "auto"}}
        for _, choice in ipairs(DJ:LanguageChoices()) do entries[#entries + 1] = {setting = choice.code} end
        local width = button:GetWidth()
        for i, entry in ipairs(entries) do
            local row = list.rows[i]
            if not row then
                row = CreateFrame("Button", nil, list)
                row:SetHeight(22)
                row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
                row.text = row:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
                row.text:SetPoint("LEFT", 8, 0)
                row:SetScript("OnClick", function(self) list:Hide(); S:SetLanguage(self.setting) end)
                list.rows[i] = row
            end
            row.setting = entry.setting
            row:SetPoint("TOPLEFT", list, "TOPLEFT", 6, -6 - (i - 1) * 22)
            row:SetPoint("TOPRIGHT", list, "TOPRIGHT", -6, -6 - (i - 1) * 22)
            local current = (DJ.global.language or "auto") == entry.setting
            row.text:SetText((current and "|cffffd100" or "") .. S:LanguageLabel(entry.setting) .. (current and "|r" or ""))
            row:Show()
        end
        for i = #entries + 1, #list.rows do list.rows[i]:Hide() end
        list:SetSize(width, 12 + #entries * 22)
    end
    button:SetScript("OnClick", function()
        if list:IsShown() then list:Hide() else build(); list:Show() end
    end)
    panel:HookScript("OnHide", function() list:Hide() end)
end

function S:Refresh()
    self:Build()
    if self.subtitle then self.subtitle:SetText(L["Dungeon preparation and quest journeys."]) end
    if self.langLabel then self.langLabel:SetText(L["Language"]) end
    for i, opt in ipairs(self.options) do
        self.checks[i]:SetChecked(self:ValueFor(opt))
        if self.checkLabels and self.checkLabels[i] then
            self.checkLabels[i]:SetText(L[opt.label])
        end
        UI:Tooltip(self.checks[i], L[opt.label], L[opt.tooltip])
    end
    if self.languageButton then
        self.languageButton:SetText(self:LanguageLabel(DJ.global.language or "auto") .. "  v")
        UI:Tooltip(self.languageButton, L["Language"], L["Automatic follows your game client's language and falls back to English when DungeonJourney is not available in it."])
    end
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
