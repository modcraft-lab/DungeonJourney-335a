local addonName, DJ = ...
_G.DungeonJourney = DJ
DJ.version = "3.5.0"
DJ.events = {}
DJ.frame = CreateFrame("Frame")

function DJ:Print(text)
    if DEFAULT_CHAT_FRAME then
        DEFAULT_CHAT_FRAME:AddMessage("|cffffd100DungeonJourney:|r " .. tostring(text))
    end
end

function DJ:Initialize()
    if self.initialized then return end
    self.initialized = true

    if type(DungeonJourneyDB) ~= "table" then DungeonJourneyDB = {} end
    DungeonJourneyDB.filters = type(DungeonJourneyDB.filters) == "table" and DungeonJourneyDB.filters or {}
    if DungeonJourneyDB.filters.showBossPortraits == nil then DungeonJourneyDB.filters.showBossPortraits = true end
    DungeonJourneyDB.filters.showBossPortraits = DungeonJourneyDB.filters.showBossPortraits == true
    if DungeonJourneyDB.filters.showBossSlain == nil then DungeonJourneyDB.filters.showBossSlain = true end
    DungeonJourneyDB.filters.showBossSlain = DungeonJourneyDB.filters.showBossSlain == true
    -- Enabled by default so purple dungeon quest pins stand out immediately (can be turned off in Settings)
    if DungeonJourneyDB.filters.showQuestMarkers == nil or not DungeonJourneyDB.filters.showQuestMarkersUserSet then
        DungeonJourneyDB.filters.showQuestMarkers = true
    end
    DungeonJourneyDB.filters.showQuestMarkers = DungeonJourneyDB.filters.showQuestMarkers == true
    if type(DungeonJourneyDB.filters.questMarkerStyle) ~= "string"
        or not (self.MapPins and self.MapPins.STYLE_BY_KEY and self.MapPins.STYLE_BY_KEY[DungeonJourneyDB.filters.questMarkerStyle]) then
        DungeonJourneyDB.filters.questMarkerStyle = "purple_icon"
    end
    if DungeonJourneyDB.filters.showLockedQuestMarkers == nil then DungeonJourneyDB.filters.showLockedQuestMarkers = true end
    DungeonJourneyDB.filters.showLockedQuestMarkers = DungeonJourneyDB.filters.showLockedQuestMarkers == true
    if DungeonJourneyDB.filters.showDungeonMapBosses == nil then DungeonJourneyDB.filters.showDungeonMapBosses = true end
    DungeonJourneyDB.filters.showDungeonMapBosses = DungeonJourneyDB.filters.showDungeonMapBosses == true
    if DungeonJourneyDB.filters.showDungeonMapQuests == nil then DungeonJourneyDB.filters.showDungeonMapQuests = true end
    DungeonJourneyDB.filters.showDungeonMapQuests = DungeonJourneyDB.filters.showDungeonMapQuests == true
    if DungeonJourneyDB.filters.autoSelectInstance == nil then DungeonJourneyDB.filters.autoSelectInstance = true end
    DungeonJourneyDB.filters.autoSelectInstance = DungeonJourneyDB.filters.autoSelectInstance == true
    DungeonJourneyDB.filters.autoQueryServer = DungeonJourneyDB.filters.autoQueryServer == true

    DungeonJourneyDB.minimap = type(DungeonJourneyDB.minimap) == "table" and DungeonJourneyDB.minimap or {}
    DungeonJourneyDB.minimap.angle = tonumber(DungeonJourneyDB.minimap.angle) or 225
    DungeonJourneyDB.minimap.hide = DungeonJourneyDB.minimap.hide == true
    DungeonJourneyDB.locationOverrides = type(DungeonJourneyDB.locationOverrides) == "table" and DungeonJourneyDB.locationOverrides or {}
    self.global = DungeonJourneyDB

    if type(DungeonJourneyDB.language) ~= "string" or (DungeonJourneyDB.language ~= "auto" and not self:HasStrings(DungeonJourneyDB.language)) then
        DungeonJourneyDB.language = "auto"
    end
    self:ApplyLanguage()

    if type(DungeonJourneyCharacterDB) ~= "table" then DungeonJourneyCharacterDB = {} end
    self.db = DungeonJourneyCharacterDB
    self.db.schema = 4
    self.db.filters = type(self.db.filters) == "table" and self.db.filters or {}
    self.db.filters.classFilter = self.db.filters.classFilter == true
    self.db.filters.hideCompleted = self.db.filters.hideCompleted == true
    self.db.filters.hideOutOfLevelRange = self.db.filters.hideOutOfLevelRange == true
    self.db.filters.onlyFavourites = self.db.filters.onlyFavourites == true
    -- Expansion & Instance-Type filters for WotLK 3.3.5a ("all" | "classic" | "tbc" | "wotlk", "all" | "dungeon" | "raid")
    if type(self.db.filters.expansion) ~= "string" then
        self.db.filters.expansion = "all"
    end
    if type(self.db.filters.instanceKind) ~= "string" then
        self.db.filters.instanceKind = "all"
    end
    if self.db.filters.sortOrder ~= "asc" and self.db.filters.sortOrder ~= "desc" then
        self.db.filters.sortOrder = "asc"
    end
    self.db.filters.wideLoot = self.db.filters.wideLoot == true
    self.db.favourites = type(self.db.favourites) == "table" and self.db.favourites or {}
    self.db.autoFavourites = type(self.db.autoFavourites) == "table" and self.db.autoFavourites or {}
    self.db.wishlist = type(self.db.wishlist) == "table" and self.db.wishlist or {}
    if type(self.db.catalogClass) ~= "string" then
        self.db.catalogClass = "AUTO"
    end
    self.db.demo = type(self.db.demo) == "table" and self.db.demo or {}
    self.db.demo.quests = type(self.db.demo.quests) == "table" and self.db.demo.quests or {}
    self.db.demo.items = type(self.db.demo.items) == "table" and self.db.demo.items or {}
    self.db.observedTurnIns = type(self.db.observedTurnIns) == "table" and self.db.observedTurnIns or {}
    self.db.scale = tonumber(self.db.scale) or 1
    self.db.scale = math.max(0.65, math.min(1.25, self.db.scale))
    if self.db.lootFilterScale ~= nil then
        local s = tonumber(self.db.lootFilterScale)
        self.db.lootFilterScale = s and math.max(0.65, math.min(1.25, s)) or nil
    end
    if self.db.mapScale ~= nil then
        local s = tonumber(self.db.mapScale)
        self.db.mapScale = s and math.max(0.65, math.min(1.35, s)) or nil
    end
    self.db.lootMode = type(self.db.lootMode) == "table" and self.db.lootMode or {}
    if self.LootFilter then self.LootFilter:Settings() end

    self.global.schema = 3
    self.global.characters = type(self.global.characters) == "table" and self.global.characters or {}
    local characterKey = self.API.Player:GetCharacterKey()
    local dataset = self.Client:GetDataset()
    self.Data:SelectDataset(dataset)
    self.global.characters[characterKey] = type(self.global.characters[characterKey]) == "table" and self.global.characters[characterKey] or {}
    self.global.characters[characterKey][dataset] = type(self.global.characters[characterKey][dataset]) == "table" and self.global.characters[characterKey][dataset] or {}
    self.progress = self.global.characters[characterKey][dataset]
    self.progress.dungeonCompletion = type(self.progress.dungeonCompletion) == "table" and self.progress.dungeonCompletion or {}
    self.progress.observedTurnIns = type(self.progress.observedTurnIns) == "table" and self.progress.observedTurnIns or {}
    self.progress.legacyCleared = type(self.progress.legacyCleared) == "table" and self.progress.legacyCleared or {}
    self.progress.legacyOverride = type(self.progress.legacyOverride) == "table" and self.progress.legacyOverride or {}

    self.Tracker:Refresh()
    self.Discovery:Initialize()
    self.Minimap:Initialize()
    self.Legacy:Initialize()
    self.MapPins:Setup()
    if self.DungeonMapPins then self.DungeonMapPins:Setup() end
    self.SettingsPanel:Register()
end

function DJ:Refresh()
    if not self.db then return end
    local uiOpen = self.UI and self.UI.frame and self.UI.frame:IsShown()
    if uiOpen then
        self.Tracker:Refresh()
        self.UI:Refresh()
    else
        self.Tracker.dirty = true
    end
end

-- Re-render the standalone Map Viewer legend (Active Quests + live objective counters) after quest-log changes.
function DJ:ScheduleMapRefresh(delay)
    if self.mapRefreshScheduled then return end
    self.mapRefreshScheduled = true
    self.Timer.After(delay or 0.25, function()
        self.mapRefreshScheduled = false
        local ui = self.UI
        if ui and ui.mapWindow and ui.mapWindow:IsShown() and ui._lastMapKey and ui.ShowMap then
            ui:ShowMap(ui._lastMapKey, ui._lastMapPage or 1)
        end
    end)
end

function DJ:ScheduleRefresh(delay)
    if self.refreshScheduled then return end
    self.refreshScheduled = true
    self.Timer.After(delay or 0.15, function()
        self.refreshScheduled = false
        self:Refresh()
    end)
end

function DJ:DebugLines()
    local resolution = self.Client:Resolve()
    local lines = {
        "DungeonJourney " .. self.version,
        "Client " .. tostring(resolution.version) .. " | Build " .. tostring(resolution.build) .. " | Interface " .. tostring(resolution.interface),
        "Dataset " .. tostring(resolution.dataset) .. " | Language " .. tostring(self.activeLanguage),
        "Quest log: " .. tostring(self.Tracker.logAPI) .. " | History: " .. tostring(self.Tracker.historyAPI),
        "Level " .. self.Engine:Level() .. " | Faction " .. self.Engine:Faction(),
    }
    local step = self.Engine:Next(self.UI.selectedDungeon)
    lines[#lines + 1] = "Next: " .. tostring(step.title) .. " | " .. tostring(step.text)
    lines[#lines + 1] = "Recent session events:"
    for _, event in ipairs(self.events) do lines[#lines + 1] = event end
    return lines
end

function DJ:Command(message)
    local cmd, rest = (message or ""):match("^%s*(%S*)%s*(.-)%s*$")
    cmd = (cmd or ""):lower()
    if cmd == "" or cmd == "toggle" then self.UI:Toggle(); return end
    if cmd == "show" then self.UI:Show(); return end
    if cmd == "hide" then if self.UI.frame then self.UI.frame:Hide() end; return end
    if cmd == "options" or cmd == "settings" or cmd == "config" then self.SettingsPanel:Open(); return end
    if cmd == "demo" then
        if rest ~= "on" and rest ~= "off" then self:Print("/dj demo on|off"); return end
        self.Demo:Enable(rest == "on")
    elseif cmd == "quest" then
        local id, state = rest:match("^(%d+)%s+(%S+)$")
        local ok, errorText = self.Demo:Set(tonumber(id), state)
        if not ok then self:Print(errorText) end
    elseif cmd == "lang" or cmd == "language" then
        local L = self.L
        if rest == "" then
            local names = {}
            for _, choice in ipairs(self:LanguageChoices()) do names[#names + 1] = choice.code end
            self:Print(self:F("Language: {1} (setting: {2}). Available: auto, {3}", self.locales[self.activeLanguage].name, self.global.language, table.concat(names, ", ")))
        elseif rest == "auto" or (self:HasStrings(rest) and self:CanRender(rest)) then
            self.SettingsPanel:SetLanguage(rest)
        else
            self:Print(L["Unknown language."])
        end
    elseif cmd == "reset" then
        self.Demo:Reset()
    elseif cmd == "status" then
        local id = tonumber(rest)
        if not id or not self.Data:GetQuest(id) then self:Print("Unknown quest ID. IDs are shown in quest details."); return end
        local state, source = self.Tracker:Get(id)
        local effective, reason = self.Engine:Status(id)
        self:Print(id .. " real=" .. state .. " (" .. source .. "), effective=" .. effective .. " / " .. reason)
    elseif cmd == "next" then
        local step = self.Engine:Next(self.UI.selectedDungeon)
        self:Print(step.title .. ": " .. step.text)
    elseif cmd == "discover" then
        if rest == "on" or rest == "off" then self.Discovery.db.enabled = (rest == "on"); self:Print("Discovery " .. rest)
        elseif rest == "clear" then self.Discovery.db.entries = {}; self:Print("Discovery log cleared.")
        elseif rest == "show" then self.UI:Report("Discovery", self.Discovery:Lines())
        else self:Print("/dj discover on|off|show|clear") end
    elseif cmd == "debug" then
        self:Refresh()
        local lines = self:DebugLines()
        self.UI:Report("Debug / Ctrl+A, Ctrl+C to copy", lines)
    elseif cmd == "compat" then
        local r = self.Client:Resolve()
        local loaded = self.Data.activeDataset
        local lines = {
            "DungeonJourney 3.3.5a Compatibility",
            "Client: " .. tostring(r.client) .. " | Interface: " .. tostring(r.interface),
            "Dataset: " .. tostring(r.dataset) .. " | Content entries: " .. tostring(loaded and loaded.count or 0),
            "Total quests: " .. tostring(#(self.Data.order or {})),
            "Quest API: " .. self.API.Quest:Availability() .. " (" .. self.API.Quest:HistorySource() .. ")",
            "Achievement Clear API: " .. (self.Legacy:Available() and "Enabled" or "Unavailable"),
        }
        self.UI:Report("Compatibility", lines)
    elseif cmd == "clientdebug" then
        local lines = self.ClientDebug:Lines()
        if rest == "copy" then self.UI:Report("Client Debug", lines)
        else for _, line in ipairs(lines) do self:Print(line) end end
    elseif cmd == "legacy" then
        local key, value = rest:match("^set%s+(%S+)%s+(%S+)$")
        if key then
            local ok, err = self.Legacy:SetOverride(key, value)
            self:Print(ok and (key .. " -> " .. value) or err)
            return
        end
        local lines = self.Legacy:Lines()
        if rest == "copy" then self.UI:Report("Clear status", lines)
        else for _, line in ipairs(lines) do self:Print(line) end end
    elseif cmd == "minimap" then
        self.global.minimap.hide = not (self.global.minimap.hide == true)
        if self.Minimap and self.Minimap.ApplyVisibility then self.Minimap:ApplyVisibility() end
        if self.SettingsPanel and self.SettingsPanel.panel and self.SettingsPanel.panel:IsShown() then
            self.SettingsPanel:Refresh()
        end
        if self.global.minimap.hide then
            self:Print(self.L["Minimap button hidden. Type /dj minimap to show it again."])
        else
            self:Print(self.L["Minimap button shown."])
        end
        return
    elseif cmd == "filter" or cmd == "loot" then
        if self.UI and self.UI.ToggleLootFilter then self.UI:ToggleLootFilter() end
        return
    elseif cmd == "wishlist" or cmd == "wish" then
        if self.UI and self.UI.Show then self.UI:Show("Wishlist") end
        return
    elseif cmd == "encounterdebug" then
        if rest == "on" then self.API.Encounter.debug = true; self:Print("Encounter debug on")
        elseif rest == "off" then self.API.Encounter.debug = false; self:Print("Encounter debug off")
        elseif rest == "show" then self.UI:Report("Encounter debug", self.API.Encounter:Lines())
        else self:Print("/dj encounterdebug on|off|show") end
    elseif cmd == "position" then
        self.db.position = nil
        self.db.scale = 1
        self.db.lootFilterPos = nil
        self.db.lootFilterScale = nil
        self.db.mapPos = nil
        self.db.mapScale = nil
        self.UI:ResetPosition()
    elseif cmd == "mapprobe" then
        local lines = self.ZoneMap:ProbeLines()
        if rest == "copy" then self.UI:Report("Map probe", lines)
        else for _, line in ipairs(lines) do self:Print(line) end end
    elseif cmd == "setloc" then
        if rest == "" then self:Print("/dj setloc <questID>"); return end
        local ok, text = self.QuestLocationRecorder:Record(rest)
        self:Print(text)
        if ok then self.MapPins:Refresh() end
    else
        self:Print("/dj [toggle|show|hide] | wishlist | minimap | options | lang [auto|enUS|ruRU] | filter | compat | legacy [copy] | position | debug")
    end
    self:Refresh()
end

SLASH_DUNGEONJOURNEY1 = "/dj"
SLASH_DUNGEONJOURNEY2 = "/dungeonjourney"
SLASH_DUNGEONJOURNEY3 = "/djourney"
SlashCmdList.DUNGEONJOURNEY = function(message) DJ:Command(message) end

DJ.frame:SetScript("OnEvent", function(_, event, ...)
    if event == "ADDON_LOADED" then
        if (...) == addonName then DJ:Initialize() end
        return
    end
    if event == "COMBAT_LOG_EVENT_UNFILTERED" then
        if DJ.db then DJ.API.Encounter:OnCombatLog(...) end
        return
    end
    if event == "ACHIEVEMENT_EARNED" then
        if DJ.progress then DJ.Legacy:Schedule() end
        return
    end
    if event == "QUEST_QUERY_COMPLETE" then
        DJ.API.Quest:OnHistoryReceived()
        DJ:ScheduleRefresh(0.05)
        if DJ.MapPins then DJ.MapPins:Refresh() end
        if DJ.DungeonMapPins then DJ.DungeonMapPins:Refresh() end
        return
    end
    if not DJ.db then return end
    if event == "PLAYER_LOGIN" or event == "PLAYER_ENTERING_WORLD" then
        -- Update the character key once UnitGUID("player") is available, keeping legacy tables
        local characterKey = DJ.API.Player:GetCharacterKey()
        local dataset = DJ.Client:GetDataset()
        DJ.global.characters[characterKey] = type(DJ.global.characters[characterKey]) == "table" and DJ.global.characters[characterKey] or {}
        local prog = DJ.global.characters[characterKey][dataset]
        if type(prog) ~= "table" then
            prog = {dungeonCompletion = {}, observedTurnIns = {}, legacyCleared = {}, legacyOverride = {}}
            DJ.global.characters[characterKey][dataset] = prog
        else
            prog.dungeonCompletion = type(prog.dungeonCompletion) == "table" and prog.dungeonCompletion or {}
            prog.observedTurnIns = type(prog.observedTurnIns) == "table" and prog.observedTurnIns or {}
            prog.legacyCleared = type(prog.legacyCleared) == "table" and prog.legacyCleared or {}
            prog.legacyOverride = type(prog.legacyOverride) == "table" and prog.legacyOverride or {}
        end
        DJ.progress = prog
        -- Query the server quest history once per session (not on every portal, zone change or battleground)
        if event == "PLAYER_LOGIN" or not DJ.API.Quest.historyLoaded then
            DJ.API.Quest:RequestHistory(event == "PLAYER_LOGIN")
        end
        if event == "PLAYER_LOGIN" then
            DJ.Legacy:Schedule()
        end
        DJ:ScheduleRefresh(0.2)
        return
    end
    if event == "BAG_UPDATE" or event == "PLAYERBANKSLOTS_CHANGED" then
        -- Bag changes never alter the quest log; only refresh if the UI is actually open
        if DJ.UI and DJ.UI.frame and DJ.UI.frame:IsShown() then
            DJ:ScheduleRefresh(0.25)
        end
        return
    end
    if event == "QUEST_LOG_UPDATE" or event == "UNIT_QUEST_LOG_CHANGED" then
        DJ.Tracker.dirty = true
        if DJ.UI and DJ.UI.frame and DJ.UI.frame:IsShown() then
            DJ:ScheduleRefresh(0.15)
        end
        if DJ.UI and DJ.UI.mapWindow and DJ.UI.mapWindow:IsShown() then
            DJ:ScheduleMapRefresh(0.25)
        end
        return
    end
    local first, second = ...
    local id = nil
    if event == "QUEST_ACCEPTED" then
        -- In WotLK 3.3.5a, QUEST_ACCEPTED passes only (questLogIndex); return #9 of GetQuestLogTitle is questID
        id = tonumber(second) or (first and GetQuestLogTitle and tonumber(select(9, GetQuestLogTitle(first)))) or nil
    end
    DJ.events[#DJ.events + 1] = event .. " id=" .. tostring(id or "-")
    if #DJ.events > 12 then table.remove(DJ.events, 1) end
    DJ.Discovery:Record(event, id)
    DJ.Tracker.dirty = true
    if DJ.UI and DJ.UI.frame and DJ.UI.frame:IsShown() then
        DJ:ScheduleRefresh(0.1)
    end
end)

for _, event in ipairs({
    "ADDON_LOADED",
    "PLAYER_LOGIN",
    "PLAYER_ENTERING_WORLD",
    "QUEST_LOG_UPDATE",
    "UNIT_QUEST_LOG_CHANGED",
    "QUEST_ACCEPTED",
    "QUEST_QUERY_COMPLETE",
    "QUEST_DETAIL",
    "QUEST_COMPLETE",
    "PLAYER_LEVEL_UP",
    "BAG_UPDATE",
    "PLAYERBANKSLOTS_CHANGED",
    "ACHIEVEMENT_EARNED",
    "COMBAT_LOG_EVENT_UNFILTERED",
}) do
    pcall(DJ.frame.RegisterEvent, DJ.frame, event)
end
