local _, DJ = ...
DJ.Engine = {}
local E = DJ.Engine
local L = DJ.L
local Tr = function(...) return DJ:Tr(...) end
local F  = function(...) return DJ:F(...) end

local labelKeys = {
    completed = "Handed in",
    objective_complete = "Completed",
    accepted = "Picked up",
    available = "Not picked up",
    locked = "Prerequisites incomplete",
    level = "Level too low",
    faction = "Other faction",
    unknown = "Status unknown",
    failed = "Failed",
    skipped = "Unavailable",
}
E.labels = setmetatable({}, {__index = function(_, state)
    local key = labelKeys[state]
    return key and L[key] or nil
end})

function E:Level() return (DJ.db and DJ.db.demo and DJ.db.demo.enabled) and (DJ.db.demo.level or 80) or DJ.API.Player:GetLevel() end
function E:Faction() return (DJ.db and DJ.db.demo and DJ.db.demo.enabled) and (DJ.db.demo.faction or "Alliance") or DJ.API.Player:GetFaction() end

function E:IsRelevant(id)
    local q = DJ.Data:GetQuest(id)
    if not q or not DJ.Client:IsQuestAvailable(id) then return false end
    local faction = self:Faction()
    if q.faction ~= "Neutral" and q.faction ~= "Unknown" and q.faction ~= faction then return false end
    if q.class then
        if not UnitClass then return false end
        local _, class = UnitClass("player")
        if class ~= q.class then return false end
    end
    if q.classes then
        if not UnitClass then return false end
        local _, class = UnitClass("player")
        if not q.classes[class] then return false end
    end
    if q.races then
        if not UnitRace then return false end
        local _, race = UnitRace("player")
        if not q.races[race] then return false end
    end
    return true
end

function E:Raw(id)
    if DJ.db and DJ.db.demo and DJ.db.demo.enabled then
        return DJ.db.demo.quests[id] or "not_started"
    end
    return DJ.Tracker:Get(id)
end

function E:GetRequirementQuestID(r)
    if not r.anyOf then return r.id end
    local fallback, firstKnown
    for _, id in ipairs(r.anyOf) do
        if DJ.Data:GetQuest(id) then
            firstKnown = firstKnown or id
            if self:GetRequirementState({id = id, condition = r.condition}) then return id end
        end
    end
    for _, id in ipairs(r.anyOf) do
        if self:IsRelevant(id) then
            local raw = self:Raw(id)
            if raw == "accepted" or raw == "objective_complete" then return id end
            fallback = fallback or id
        end
    end
    return fallback or firstKnown or r.id
end

function E:GetRequirementState(r)
    if r and r.anyOf then
        local unknown = false
        for _, id in ipairs(r.anyOf) do
            -- An alternative that DungeonJourney does not list (other class/faction variant, removed duplicate)
            -- still counts when the server's completed-quest history has it.
            local satisfied, raw = self:GetRequirementState({id = id, condition = r.condition, external = not DJ.Data:GetQuest(id)})
            if satisfied then return true, raw end
            if raw == "unknown" then unknown = true end
        end
        return false, unknown and "unknown" or "not_started"
    end
    if not r or not (r.external or DJ.Client:IsQuestAvailable(r.id)) then return false, "unknown" end
    local raw = self:Raw(r.id)
    local condition = r.condition or "completed"
    if condition == "completed" then return raw == "completed", raw end
    if condition == "active" then return raw == "accepted" or raw == "objective_complete", raw end
    if condition == "accepted" then return raw == "accepted" or raw == "objective_complete" or raw == "completed", raw end
    if condition == "objective_complete" then return raw == "objective_complete" or raw == "completed", raw end
    return false, "unknown"
end

function E:HasPrerequisiteChain(id)
    local q = DJ.Data:GetQuest(id)
    return q and #(q.requirements or {}) > 0 or false
end

function E:GetPrerequisiteChain(id)
    local result, visiting, added = {}, {}, {}
    local function visit(qid, depth)
        if depth > 40 or visiting[qid] or added[qid] then return end
        local q = DJ.Data:GetQuest(qid)
        if not q then return end
        visiting[qid] = true
        for _, r in ipairs(q.requirements or {}) do
            visit(self:GetRequirementQuestID(r), depth + 1)
        end
        visiting[qid] = nil
        added[qid] = true
        result[#result + 1] = qid
    end
    visit(id, 0)
    return result
end

function E:GetPrerequisiteProgress(id)
    local edges, seen = {}, {}
    local function visit(qid, depth)
        if depth > 40 or seen[qid] then return end
        seen[qid] = true
        local q = DJ.Data:GetQuest(qid)
        if not q then return end
        for _, r in ipairs(q.requirements or {}) do
            local pre = self:GetRequirementQuestID(r)
            edges[pre] = {id = pre, condition = r.condition}
            visit(pre, depth + 1)
        end
    end
    visit(id, 0)
    local completed, required = 0, 0
    for _, r in pairs(edges) do
        required = required + 1
        if self:GetRequirementState(r) then completed = completed + 1 end
    end
    return {completed = completed, required = required}
end

function E:Status(id, seen)
    local q = DJ.Data:GetQuest(id)
    if not q or not DJ.Client:IsQuestAvailable(id) then return "unknown", L["Quest data unavailable"] end
    local raw = self:Raw(id)
    if raw == "completed" or raw == "accepted" or raw == "objective_complete" or raw == "failed" then
        return raw, self.labels[raw]
    end
    if not self:IsRelevant(id) then return "faction", F("{1} only", L[q.faction]) end
    -- not needed any more beats every other reason
    for _, other in ipairs(q.exclusiveTo or {}) do
        local state = self:Raw(other)
        if state == "accepted" or state == "objective_complete" or state == "completed" then
            return "skipped", L["Alternative quest already chosen"]
        end
    end
    if q.optionalFor then
        local target = self:Raw(q.optionalFor)
        if target == "accepted" or target == "objective_complete" or target == "completed" then
            return "skipped", L["Follow-up already picked up"]
        end
    end
    if q.maxLevel and q.maxLevel > 0 and self:Level() > q.maxLevel then
        return "skipped", L["Maximum level exceeded"]
    end
    if q.minLevel and q.minLevel > 0 and self:Level() < q.minLevel then
        return "level", F("Requires level {1}", q.minLevel), "level"
    end
    -- third value says why a quest is locked: "condition" (reputation, quest giver, profession, item) or "chain"
    local eligible, restriction, kind = DJ.API.Player:QuestRestrictionState(q)
    if eligible == nil then return "unknown", restriction
    elseif not eligible then return kind == "skipped" and "skipped" or "locked", restriction, "condition" end
    seen = seen or {}
    if seen[id] then return "unknown", L["Invalid quest chain"] end
    seen[id] = true
    for _, r in ipairs(q.requirements or {}) do
        if not self:GetRequirementState(r) then
            seen[id] = nil
            return "locked", L["Complete the prerequisite chain"], "chain"
        end
    end
    seen[id] = nil
    if raw == "unknown" then return "unknown", L["Quest history unavailable"] end
    return "available", L["Not picked up"]
end

function E:Chain(id) return self:GetPrerequisiteChain(id) end

-- All prerequisite quests done (level, reputation and other conditions not checked)
function E:PrerequisitesMet(id)
    local q = DJ.Data:GetQuest(id)
    if not q then return false end
    for _, r in ipairs(q.requirements or {}) do
        if not self:GetRequirementState(r) then return false end
    end
    return true
end

function E:FirstStep(id, seen)
    seen = seen or {}
    if seen[id] then return id end
    seen[id] = true
    local raw = self:Raw(id)
    if raw == "completed" then return nil end
    if raw == "accepted" or raw == "objective_complete" or raw == "failed" then return id end
    local q = DJ.Data:GetQuest(id)
    if not q then return id end
    for _, r in ipairs(q.requirements or {}) do
        if not self:GetRequirementState(r) then
            return self:FirstStep(self:GetRequirementQuestID(r), seen)
        end
    end
    return id
end

function E:Action(id)
    local q = DJ.Data:GetQuest(id)
    local state, reason = self:Status(id)
    local title, text, rank = F("Pick up: {1}", DJ.Tracker:Title(id)), DJ:Acquire(q), 4
    if state == "objective_complete" then
        title = F("Turn in: {1}", DJ.Tracker:Title(id))
        text = Tr(q.finish) .. " | " .. Tr(q.finishZone)
        rank = 1
    elseif state == "accepted" then
        title = DJ.Tracker:Title(id)
        text = DJ.Tracker:Objective(id)
        rank = 2
    elseif state == "failed" then
        title = F("Restart: {1}", DJ.Tracker:Title(id))
        text = Tr(q.start) .. " | " .. Tr(q.startZone)
        rank = 2
    elseif state == "available" and q.startItem then
        local location = DJ.Tracker:ItemLocation(q.startItem)
        if location == "bags" then
            title = F("Use {1}", DJ:ItemName(q.startItem, q.itemName) or DJ.Tracker:Title(id))
            text = L["The quest item is in your bags."]
            rank = 2
        elseif location == "bank" then
            title = F("Retrieve {1} from the bank", DJ:ItemName(q.startItem, q.itemName) or DJ.Tracker:Title(id))
            text = L["Retrieve the quest item and use it."]
            rank = 2
        elseif q.lootTitle then
            title = Tr(q.lootTitle)
            text = DJ:Acquire(q)
            rank = 5
        end
    elseif state ~= "available" then
        title = reason
        text = DJ.Tracker:Title(id)
        rank = 9
    end
    return {id = id, state = state, title = title, text = text, rank = rank}
end

function E:Next(key, target)
    local d = DJ.Data:GetDungeon(key)
    if not d or not DJ.Client:IsContentAvailable(d) then return {title = L["Choose a dungeon"], text = "", state = "unknown"} end
    if not d.questDataAvailable then return {title = L["No quests for your faction"], text = "", state = "unknown"} end
    if target and (not d.members[target] or not DJ.Client:IsQuestAvailable(target)) then
        return {title = L["Quest data unavailable"], text = "", state = "unknown"}
    end
    if #self:DungeonQuestIDs(key) == 0 then return {title = L["No quests for your faction"], text = "", state = "unknown"} end
    if target then
        local id = self:FirstStep(target)
        return id and self:Action(id) or {title = L["Quest chain completed"], text = "", state = "completed"}
    end
    local best
    for _, id in ipairs(d.targets or {}) do
        if self:IsRelevant(id) then
            local nextID = self:FirstStep(id)
            if nextID then
                local a = self:Action(nextID)
                if not best or a.rank < best.rank then best = a end
            end
        end
    end
    return best or {title = L["All quests completed"], text = "", state = "completed"}
end

function E:DungeonQuestIDs(key)
    local result = {}
    local d = DJ.Data:GetDungeon(key)
    if not d then return result end
    for _, list in ipairs({d.targets or {}, d.during or {}}) do
        for _, id in ipairs(list) do
            local q = DJ.Data:GetQuest(id)
            if q and q.countsForDungeon ~= false and self:IsRelevant(id) then
                result[#result + 1] = id
            end
        end
    end
    return result
end

function E:Summary(key)
    local s = {total = 0, ready = 0, completed = 0, turnin = 0, available = 0, locked = 0, level = 0, unknown = 0, failed = 0}
    for _, id in ipairs(self:DungeonQuestIDs(key)) do
        s.total = s.total + 1
        local state = self:Status(id)
        local field = ({accepted = "ready", objective_complete = "turnin"})[state] or state
        s[field] = (s[field] or 0) + 1
    end
    s.chain = s.locked
    s.pickedUp = s.ready + s.turnin + s.completed + s.failed
    s.objectivesCompleted = s.turnin + s.completed
    s.handedIn = s.completed
    return s
end

function E:QuestSummaryText(key, summary)
    local d = DJ.Data:GetDungeon(key)
    if not d or not d.questDataAvailable then return L["No quests for your faction"] end
    local s = summary or self:Summary(key)
    if s.total == 0 then return L["No quests for your faction"] end
    return F("{1}/{2} picked up | {3}/{2} completed | {4}/{2} handed in", s.pickedUp, s.total, s.objectivesCompleted, s.handedIn)
end

function E:SummaryText(key, summary)
    return self:QuestSummaryText(key, summary)
end

function E:DungeonState(key, summary)
    local s = summary or self:Summary(key)
    if s.total > 0 and s.handedIn == s.total then return "completed" end
    if s.total == 0 and DJ.Completion and DJ.Completion:IsComplete(key) then return "completed" end
    local d = DJ.Data:GetDungeon(key)
    if self:Level() < d.minLevel or self:Level() > d.maxLevel then return "out_of_range" end
    if s.handedIn > 0 then return "partial" end
    return "available"
end

function E:Group(id)
    local q = DJ.Data:GetQuest(id)
    if q and q.pickedUpInDungeon and self:Raw(id) == "not_started" then return "picked_up_in_dungeon" end
    local raw = self:Raw(id)
    if raw == "completed" then return "handed_in"
    elseif raw == "objective_complete" then return "completed"
    elseif raw == "accepted" or raw == "failed" then return "picked_up" end
    return q and q.pickedUpInDungeon and "picked_up_in_dungeon" or "not_picked_up"
end

function E:IsChainQuest(id) return self:HasPrerequisiteChain(id) end
function E:NeedsChain(id) local p = self:GetPrerequisiteProgress(id); return p.completed < p.required end

function E:QuestLine(id)
    local q = DJ.Data:GetQuest(id)
    local state, reason = self:Status(id)
    if self:HasPrerequisiteChain(id) then
        local p = self:GetPrerequisiteProgress(id)
        return F("{1}/{2} pre-quests completed", p.completed, p.required)
    end
    local start, startZone = Tr(q.start), Tr(q.startZone)
    if state == "completed" then return L["Handed in"] .. " | " .. start .. " | " .. startZone end
    if state == "accepted" then return L["Picked up"] .. " | " .. start .. " | " .. startZone end
    if state == "objective_complete" then return L["Completed"] .. " | " .. F("Turn in to {1}", Tr(q.finish)) .. " | " .. Tr(q.finishZone) end
    if state == "available" then return start .. " | " .. startZone end
    return reason .. " | " .. start .. " | " .. startZone
end
