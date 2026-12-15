local _, DJ = ...
DJ.API = DJ.API or {}
DJ.API.Encounter = {debug = false, log = {}}
local E = DJ.API.Encounter

-- WotLK 3.3.5a creature GUID format: "0xF130008EF5000001" -> NPC ID is hex chars 8..12
function E:GetNpcIDFromGUID(guid)
    if type(guid) ~= "string" or #guid < 12 then return nil end
    local unitType = tonumber(guid:sub(5, 5), 16)
    if not unitType then return nil end
    local masked = unitType % 8
    if masked ~= 3 and masked ~= 5 then return nil end -- 3 = Creature, 5 = Vehicle
    return tonumber(guid:sub(8, 12), 16)
end

function E:OnCombatLog(_, subEvent, _, _, _, destGUID, destName)
    if subEvent ~= "UNIT_DIED" or not destGUID then return end
    local npcID = self:GetNpcIDFromGUID(destGUID)
    if not npcID or npcID <= 0 then return end
    if not DJ.Data or not DJ.Data.bossToDungeon then return end
    local dungeonKeys = DJ.Data.bossToDungeon[npcID]
    if not dungeonKeys then return end

    local now = time()
    local instName, instType, difficultyID = nil, nil, nil
    if GetInstanceInfo then
        instName, instType, difficultyID = GetInstanceInfo()
    end
    local record = {
        event = "UNIT_DIED",
        npcID = npcID,
        encounterID = npcID,
        name = destName or ("NPC " .. npcID),
        success = true,
        timestamp = now,
        instance = instName or (GetRealZoneText and GetRealZoneText()) or "Unknown",
        difficultyID = difficultyID,
    }
    if self.debug then
        self.log[#self.log + 1] = record
        if #self.log > 30 then table.remove(self.log, 1) end
        DJ:Print("Boss kill | npc=" .. tostring(npcID) .. " | " .. tostring(record.name) .. " | " .. tostring(record.instance))
    end
    if DJ.progress then
        local log = DJ.progress.encounterLog
        if type(log) ~= "table" then log = {}; DJ.progress.encounterLog = log end
        local last = log[#log]
        if not (last and last.npcID == npcID and now - last.timestamp < 5) then
            log[#log + 1] = record
            if #log > 150 then table.remove(log, 1) end
        end
    end
    if DJ.Completion then
        for _, key in ipairs(dungeonKeys) do
            DJ.Completion:RecordNpcKill(key, npcID, record.name, now)
        end
    end
    if DJ.Legacy then DJ.Legacy:Schedule() end
end

function E:Lines()
    local lines = {"Encounter debug (3.3.5a UNIT_DIED): " .. tostring(self.debug), "== Saved boss kills (this character) =="}
    for _, r in ipairs(DJ.progress and DJ.progress.encounterLog or {}) do
        lines[#lines + 1] = date("%Y-%m-%d %H:%M", r.timestamp) .. " | npc=" .. tostring(r.npcID) .. " | " .. tostring(r.name) .. " | " .. tostring(r.instance) .. " | diff=" .. tostring(r.difficultyID)
    end
    return lines
end
