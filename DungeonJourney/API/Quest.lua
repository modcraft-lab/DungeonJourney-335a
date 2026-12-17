local _, DJ = ...
DJ.API = DJ.API or {}
DJ.API.Quest = {
    completed = {},
    historyLoaded = false,
    lastQueryAt = 0,
}
local Q = DJ.API.Quest

-- WotLK 3.3.5a GetQuestLogTitle returns:
--   1:title, 2:level, 3:questTag, 4:suggestedGroup, 5:isHeader,
--   6:isCollapsed, 7:isComplete, 8:isDaily, 9:questID
function Q:ScanLog()
    local log = {}
    if not GetNumQuestLogEntries or not GetQuestLogTitle then return log, "unavailable" end
    local numEntries = GetNumQuestLogEntries() or 0
    for index = 1, numEntries do
        local title, _, _, _, isHeader, _, isComplete, isDaily, questID = GetQuestLogTitle(index)
        local id = tonumber(questID)
        if not isHeader and id and id > 0 then
            local state = (isComplete == 1 and "objective_complete")
                or (isComplete == -1 and "failed")
                or "accepted"
            log[id] = {title = title, index = index, state = state, isDaily = isDaily, objectives = self:ScanObjectives(index)}
        end
    end
    return log, "3.3.5a GetQuestLogTitle (return #9)"
end

-- 3.3.5a quest-log leaderboards: GetQuestLogLeaderBoard(boardIndex, questLogIndex) -> text, objType, finished.
-- objectives[i] = { text, type ("monster"/"item"/"object"/"event"/...), done, progress = "3/4" }
function Q:ScanObjectives(index)
    local objectives = {}
    if not (GetNumQuestLeaderBoards and GetQuestLogLeaderBoard) then return objectives end
    local n = tonumber(GetNumQuestLeaderBoards(index)) or 0
    for bIdx = 1, n do
        local text, objType, finished = GetQuestLogLeaderBoard(bIdx, index)
        objectives[bIdx] = {
            text = text,
            type = objType,
            done = (finished == 1 or finished == true),
            progress = type(text) == "string" and text:match("(%d+%s*/%s*%d+)") or nil,
        }
    end
    return objectives
end

local OBJ_TYPE = { m = "monster", o = "object", i = "item" }

local function textHas(text, name)
    if type(text) ~= "string" or type(name) ~= "string" or name == "" then return false end
    if text:find(name, 1, true) ~= nil then return true end
    if DJ.Lower then
        return DJ:Lower(text):find(DJ:Lower(name), 1, true) ~= nil
    end
    return false
end

-- Resolve a database objective (1-based leaderboard slot `oi`, kind "m"/"o"/"i", English target name,
-- optional itemID, optional secondary target name) to the live leaderboard of quest `qid`.
-- The localized target name is verified first so custom ObjectiveText or reordered slots never hide
-- the wrong pin; slot + type (including scripted "event" triggers) is the fallback.
function Q:FindObjective(qid, oi, kind, nameEn, itemID, altNameEn)
    local entry = DJ.Tracker and DJ.Tracker.log and DJ.Tracker.log[qid]
    local objs = entry and entry.objectives
    if not objs or #objs == 0 then return nil end
    local names = {}
    if itemID and GetItemInfo then
        local cached = GetItemInfo(itemID)
        if cached then names[#names + 1] = cached end
    end
    if itemID and DJ.ItemName then names[#names + 1] = DJ:ItemName(itemID, nameEn) end
    -- Leaderboard text comes in the client's language, which may differ from the addon language
    -- (ruRU client + English addon), so match the client translation as well as the displayed one.
    if nameEn and nameEn ~= "" then
        names[#names + 1] = DJ:ClientTr(nameEn)
        names[#names + 1] = DJ:Tr(nameEn)
        names[#names + 1] = nameEn
    end
    if altNameEn and altNameEn ~= "" and altNameEn ~= nameEn then
        names[#names + 1] = DJ:ClientTr(altNameEn)
        names[#names + 1] = DJ:Tr(altNameEn)
        names[#names + 1] = altNameEn
    end
    local function matches(o)
        for _, nm in ipairs(names) do
            if textHas(o.text, nm) then return true end
        end
        return false
    end
    oi = tonumber(oi)
    if oi and objs[oi] and matches(objs[oi]) then return objs[oi] end
    for _, o in ipairs(objs) do
        if matches(o) then return o end
    end
    local want = OBJ_TYPE[kind or "m"]
    if oi and objs[oi] and want then
        local t = objs[oi].type
        if t == want or (t == "event" and want ~= "item") then return objs[oi] end
    end
    return nil
end

function Q:RequestHistory(force)
    if type(QueryQuestsCompleted) ~= "function" then return false end
    local now = GetTime and GetTime() or 0
    local minGap = force and 5 or 10
    if self.lastQueryAt > 0 and (now - self.lastQueryAt) < minGap then return false end
    self.lastQueryAt = now
    pcall(QueryQuestsCompleted)
    return true
end

function Q:OnHistoryReceived()
    if type(GetQuestsCompleted) ~= "function" then return end
    wipe(self.completed)
    GetQuestsCompleted(self.completed)
    -- Repeatable/daily quests remain in GetQuestsCompleted after first turn-in;
    -- strip repeatable ones so they show as available again when not in the log.
    if DJ.Data and DJ.Data.quests then
        for qid in pairs(self.completed) do
            local q = DJ.Data.quests[qid]
            if q and q.repeatable then
                self.completed[qid] = nil
            end
        end
    end
    self.historyLoaded = true
end

function Q:Availability()
    return (type(GetQuestsCompleted) == "function" or type(IsQuestFlaggedCompleted) == "function") and "OK" or "Unavailable"
end

function Q:HistorySource()
    if type(GetQuestsCompleted) == "function" then
        return self.historyLoaded and "3.3.5a GetQuestsCompleted (loaded)" or "3.3.5a GetQuestsCompleted (pending)"
    end
    if type(IsQuestFlaggedCompleted) == "function" then return "IsQuestFlaggedCompleted" end
    return "unavailable"
end

function Q:IsHandedIn(id)
    if type(GetQuestsCompleted) == "function" then
        if self.completed[id] then return true, "GetQuestsCompleted" end
        return false, self.historyLoaded and "GetQuestsCompleted" or "history pending"
    end
    if type(IsQuestFlaggedCompleted) == "function" then
        return IsQuestFlaggedCompleted(id) == true, "IsQuestFlaggedCompleted"
    end
    return false, "no completion API"
end

function Q:GetState(id, log, observed)
    if log and log[id] then
        return log[id].state, "Quest log"
    end
    local handed, source = self:IsHandedIn(id)
    if handed then return "completed", source end
    if observed and observed[id] then
        local q = DJ.Data and DJ.Data:GetQuest(id)
        if not (q and q.repeatable) then
            return "completed", "observed turn-in"
        end
    end
    if source == "no completion API" then return "unknown", source end
    return "not_started", "not in quest log / not completed"
end

-- Hook 3.3.5a GetQuestReward so turning in a quest marks it completed immediately
-- and refreshes server history 1s later.
if type(GetQuestReward) == "function" and type(hooksecurefunc) == "function" then
    hooksecurefunc("GetQuestReward", function()
        local rewardTitle = GetTitleText and GetTitleText()
        if rewardTitle and rewardTitle ~= "" and DJ.Tracker and DJ.Tracker.log then
            for qid, entry in pairs(DJ.Tracker.log) do
                if entry.title == rewardTitle then
                    if DJ.db and DJ.db.observedTurnIns then
                        DJ.db.observedTurnIns[qid] = true
                    end
                    if DJ.Discovery then DJ.Discovery:Record("QUEST_TURNED_IN", qid) end
                    break
                end
            end
        end
        DJ.Timer.After(0.2, function() DJ:Refresh() end)
        DJ.Timer.After(1.5, function() Q:RequestHistory(false) end)
    end)
end
