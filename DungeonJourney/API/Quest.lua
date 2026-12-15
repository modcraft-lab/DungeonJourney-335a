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
            log[id] = {title = title, index = index, state = state, isDaily = isDaily}
        end
    end
    return log, "3.3.5a GetQuestLogTitle (return #9)"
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
