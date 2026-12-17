local _, DJ = ...
DJ.Completion = {recent = {}}
local C = DJ.Completion
local L = DJ.L

function C:Get(key)
    return DJ.progress and DJ.progress.dungeonCompletion and DJ.progress.dungeonCompletion[key]
end

function C:IsComplete(key)
    if DJ.Legacy and DJ.Legacy:IsCleared(key) == true then return true end
    local row = self:Get(key)
    return row and row.completed == true or false
end

-- true when npcID is the final boss of d on any difficulty (finalBossNpcs holds the difficulty_entry_1..3 ids)
function C:IsFinalBoss(d, npcID)
    if not d.finalBossNpc then return true end
    for _, id in ipairs(d.finalBossNpcs or {d.finalBossNpc}) do
        if id == npcID then return true end
    end
    return false
end

function C:RecordNpcKill(key, npcID, name, stamp)
    if not DJ.Features.bossCompletion or not DJ.progress then return false end
    local d = DJ.Data:GetDungeon(key)
    if not d or not C:IsFinalBoss(d, npcID) then return false end
    stamp = stamp or time()
    local recent = self.recent[key]
    if recent and stamp - recent < 5 then return false end
    self.recent[key] = stamp
    local rows = DJ.progress.dungeonCompletion
    local row = rows[key] or {}
    row.completed = true
    row.npcID = npcID
    row.name = name
    row.firstCompleted = row.firstCompleted or stamp
    row.lastCompleted = stamp
    row.completionCount = (row.completionCount or 0) + 1
    rows[key] = row
    DJ:Refresh()
    return true
end

function C:Text(key)
    local d = DJ.Data:GetDungeon(key)
    if not d or not DJ.Client:IsContentAvailable(d) then return nil end
    if self:IsComplete(key) then
        return L["Dungeon cleared"], "completed"
    end
    return L["Not cleared yet"], "available"
end

function C:IsPrimaryJourneyComplete(key, summary)
    summary = summary or DJ.Engine:Summary(key)
    if summary.total > 0 then
        return summary.handedIn == summary.total
    end
    return self:IsComplete(key)
end
