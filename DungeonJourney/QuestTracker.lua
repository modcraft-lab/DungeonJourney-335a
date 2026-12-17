local _, DJ = ...
DJ.Tracker = {log = {}}
local T = DJ.Tracker

function T:Refresh()
    self.log, self.logAPI = DJ.API.Quest:ScanLog()
    self.historyAPI = DJ.API.Quest:HistorySource()
    self.dirty = false
end

function T:EnsureFresh()
    if self.dirty then self:Refresh() end
end

function T:Get(id)
    return DJ.API.Quest:GetState(id, self.log, DJ.db and DJ.db.observedTurnIns)
end

function T:Title(id)
    -- The live quest log title is in the game client's language: use it only when the addon shows that language
    if DJ:ClientMatchesLanguage() and self.log[id] and self.log[id].title and self.log[id].title ~= "" then
        return self.log[id].title
    end
    local locTitle = DJ:QuestTitle(id)
    if locTitle then return locTitle end
    local q = DJ.Data:GetQuest(id)
    if q and q.name then return DJ:Tr(q.name) end
    return tostring(id)
end

function T:Objective(id)
    local locObj = DJ:QuestObjective(id)
    if locObj and locObj ~= "" then return locObj end
    local q = DJ.Data:GetQuest(id)
    if q and q.objective then return DJ:Tr(q.objective) end
    return ""
end

function T:ItemLocation(id)
    if DJ.db and DJ.db.demo and DJ.db.demo.enabled then
        return (DJ.db.demo.items or {})[id] or "none"
    end
    if type(GetItemCount) ~= "function" then return "unknown" end
    if (GetItemCount(id, false) or 0) > 0 then return "bags" end
    if (GetItemCount(id, true) or 0) > 0 then return "bank" end
    return "none"
end
