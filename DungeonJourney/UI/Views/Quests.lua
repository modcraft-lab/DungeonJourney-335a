local _, DJ = ...
local UI = DJ.UI
local L = DJ.L
local function Tr(text) return DJ:Tr(text) end

local filters = {"all", "available", "accepted", "objective_complete", "completed", "locked", "level", "failed"}

function UI:RenderQuests(page)
    self:Text(page, L["Quest list"], "GameFontNormalLarge")
    if not page.search then
        page.search = CreateFrame("EditBox", "DungeonJourneyQuestsSearchBox", page.content, "InputBoxTemplate")
        page.search:SetSize(300, 26)
        page.search:SetAutoFocus(false)
        page.search:SetMaxLetters(80)
        page.search:SetScript("OnEnterPressed", function(edit) UI.search = edit:GetText(); edit:ClearFocus(); UI:Refresh() end)
        page.search:SetScript("OnEscapePressed", function(edit) edit:ClearFocus() end)
    end
    page.search:ClearAllPoints()
    page.search:SetPoint("TOPLEFT", 14, -page.y)
    page.search:Show()
    page.y = page.y + 34

    self:Buttons(page, {
        {text = L["Search"], width = 100, click = function() UI.search = page.search:GetText(); page.search:ClearFocus(); UI:Refresh() end},
        {text = DJ.Engine.labels[filters[self.filter or 1]] or L["All statuses"], width = 170, click = function() UI.filter = (UI.filter or 1) % #filters + 1; UI:Refresh() end},
        {text = (self.questDungeon and Tr(DJ.Data:GetDungeon(self.questDungeon).name) or L["All dungeons"]), width = 220, click = function()
            local nextKey = nil
            local found = (UI.questDungeon == nil)
            for _, key in ipairs(self.GetSortedDungeonOrder and self:GetSortedDungeonOrder() or DJ.Data:GetDungeonOrder()) do
                if self:IsDungeonVisible(key) then
                    if found then nextKey = key; break end
                    if key == UI.questDungeon then found = true end
                end
            end
            UI.questDungeon = nextKey
            UI:Refresh()
        end},
        {text = L["Reset"], width = 110, click = function() UI.search = ""; page.search:SetText(""); UI.filter = 1; UI.questDungeon = nil; UI:Refresh() end},
    })

    local count = 0
    local needle = DJ:Lower(self.search or "")
    local filter = filters[self.filter or 1]
    local expFilter = DJ.db and DJ.db.filters and DJ.db.filters.expansion

    local filterDungeon = self.questDungeon and DJ.Data:GetDungeon(self.questDungeon) or nil
    for _, id in ipairs(DJ.Data:GetQuestOrder()) do
        local q = DJ.Data:GetQuest(id)
        local d = q and DJ.Data:GetDungeon(q.dungeon)
        if q and d and (not expFilter or expFilter == "all" or d.expansion == expFilter) then
            local inSelectedDungeon = (not filterDungeon) or (filterDungeon.members and filterDungeon.members[id]) or (q.dungeon == self.questDungeon)
            if DJ.Engine:IsRelevant(id) and inSelectedDungeon then
                local state = DJ.Engine:Status(id)
                if filter == "all" or filter == state then
                    local title = DJ.Tracker:Title(id)
                    local match = (needle == "") or DJ:Lower(title .. " " .. q.name .. " " .. id):find(needle, 1, true)
                    if match then
                        self:Row(page, id, DJ.Engine.labels[state] .. " | " .. Tr(d.name) .. " | " .. Tr(q.startZone))
                        count = count + 1
                        if count >= 200 and needle == "" then break end
                    end
                end
            end
        end
    end
    if count == 0 then self:Text(page, L["No quests found."]) end
end

function UI:RenderQuestDetails(page)
    page.questDetails = true
    local id = self.selectedQuest
    local q = DJ.Data:GetQuest(id)
    if not q or not DJ.Client:IsQuestAvailable(id) then
        self:Text(page, L["Quest data unavailable"])
        return
    end
    self:Text(page, DJ.Tracker:Title(id), "GameFontNormalLarge")
    if q.step then self:Text(page, Tr(q.step), "GameFontNormal") end

    local state, reason = DJ.Engine:Status(id)
    local statusText = (state == "level" or state == "locked") and reason or DJ.Engine.labels[state]
    self:Text(page, "|T" .. (UI.textures[state] or UI.textures.unknown) .. ":20|t " .. statusText, nil, UI.colors[state])
    self:Text(page, DJ.Tracker:Objective(id))

    self:Text(page, L["Start"], "GameFontNormal")
    local sCoord = q.startCoords and string.format(" (%.1f, %.1f)", q.startCoords.x, q.startCoords.y) or ""
    self:Text(page, Tr(q.start) .. " | " .. Tr(q.startZone) .. sCoord)

    self:Text(page, L["Turn in"], "GameFontNormal")
    local fCoord = q.finishCoords and string.format(" (%.1f, %.1f)", q.finishCoords.x, q.finishCoords.y) or ""
    self:Text(page, Tr(q.finish) .. " | " .. Tr(q.finishZone) .. fCoord)

    self:Text(page, DJ:F("Minimum level {1} | Quest level {2} | Quest ID {3}", tostring(q.minLevel or L["Unknown"]), tostring(q.level or L["Unknown"]), id), "GameFontHighlightSmall")

    if q.rewardXP or q.rewardMoney or q.rewardChoices or q.rewardItems then
        self:Text(page, L["Rewards"], "GameFontNormal")
        if q.rewardChoices then self:Text(page, L["Choose one:"]); self:RewardIcons(page, q.rewardChoices) end
        if q.rewardItems then self:Text(page, L["Also receive:"]); self:RewardIcons(page, q.rewardItems) end
        local extras = {}
        if q.rewardXP then extras[#extras + 1] = DJ:F("{1} XP", q.rewardXP) end
        if q.rewardMoney then extras[#extras + 1] = UI:Money(q.rewardMoney) end
        if #extras > 0 then self:Text(page, table.concat(extras, " | ")) end
    end

    for _, requirement in ipairs(q.requirements or {}) do
        if requirement.anyOf then
            local choices, seenTitle = {}, {}
            for _, pre in ipairs(requirement.anyOf) do
                if DJ.Data:GetQuest(pre) then
                    local title = DJ.Tracker:Title(pre)
                    if not seenTitle[title] then
                        seenTitle[title] = true
                        choices[#choices + 1] = title .. " (" .. pre .. ")"
                    end
                end
            end
            -- one listed choice left (the others are variants the addon does not list): the chain view already shows it
            if #choices > 1 then self:Text(page, DJ:F("Requires one of: {1}", table.concat(choices, " / "))) end
        end
    end

    if #(q.followups or {}) > 0 then
        self:Text(page, L["Follow-up"], "GameFontNormal")
        for _, follow in ipairs(q.followups) do
            if DJ.Engine:IsRelevant(follow) then self:Row(page, follow) end
        end
    end
end
