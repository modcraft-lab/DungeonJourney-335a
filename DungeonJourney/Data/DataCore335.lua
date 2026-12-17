local _, DJ = ...
local D = {
    revision = "3.3.5a-wotlk",
    quests = {},
    order = {},
    dungeons = {},
    dungeonOrder = {},
    companion = {},
    itemMeta = {},
    bossToDungeon = {},
    datasets = {},
}
DJ.Data = D
DJ.QuestLocations = {
    seed = {},
    Get = function(self, name, zone)
        if not name or not zone then return nil end
        local key = name .. "@" .. zone
        if DJ.global and DJ.global.locationOverrides and DJ.global.locationOverrides[key] then
            return DJ.global.locationOverrides[key]
        end
        return self.seed[key]
    end,
}

function D:GetQuest(id)
    return self.quests[id]
end

function D:GetDungeon(key)
    return self.dungeons[key]
end

function D:GetDungeonOrder()
    return self.dungeonOrder
end

function D:GetQuestOrder()
    return self.order
end

function D:IsAvailable(content, dataset)
    if type(content) ~= "table" then return false end
    return content.dataset == (dataset or "wotlk_335")
end

function D:IsQuestAvailable(id)
    return self.quests[id] ~= nil
end

function D:SelectDataset(id)
    self.activeDataset = self.datasets[id]
    self.datasetStatus = self.activeDataset and "loaded" or "not_registered"
    return self.activeDataset
end

function D:Finalize335()
    table.sort(self.order)
    for _, q in pairs(self.quests) do
        q.followups = {}
        q.breadcrumbs = q.breadcrumbs or {}
        q.acquire = q.acquire or ("Accept from " .. tostring(q.start) .. " in " .. tostring(q.startZone) .. ".")
        if q.startCoords and q.start and q.startZone then
            DJ.QuestLocations.seed[q.start .. "@" .. q.startZone] = q.startCoords
        end
        if q.finishCoords and q.finish and q.finishZone then
            DJ.QuestLocations.seed[q.finish .. "@" .. q.finishZone] = q.finishCoords
        end
    end
    for _, q in pairs(self.quests) do
        -- Breadcrumb (optional lead-in): listed under the quest it leads to; skipped once that quest is taken
        if q.optionalFor and self.quests[q.optionalFor] then
            local crumbs = self.quests[q.optionalFor].breadcrumbs
            crumbs[#crumbs + 1] = {id = q.id}
        end
        for _, r in ipairs(q.requirements or {}) do
            for _, pre in ipairs(r.anyOf or {r.id}) do
                if self.quests[pre] then
                    self.quests[pre].followups[#self.quests[pre].followups + 1] = q.id
                end
            end
        end
    end
    local ds = {id = "wotlk_335", content = {}, order = {}, count = 0}
    for _, key in ipairs(self.dungeonOrder) do
        local d = self.dungeons[key]
        if d then
            d.members = {}
            d.journey = {}
            local seen = {}
            local function visit(qid)
                if seen[qid] or not self.quests[qid] then return end
                seen[qid] = true
                for _, r in ipairs(self.quests[qid].requirements or {}) do
                    for _, pre in ipairs(r.anyOf or {r.id}) do visit(pre) end
                end
                d.members[qid] = true
                d.journey[#d.journey + 1] = qid
            end
            for _, qid in ipairs(d.targets or {}) do visit(qid) end
            for _, qid in ipairs(d.during or {}) do visit(qid) end
            d.questDataAvailable = (#(d.targets or {}) + #(d.during or {})) > 0
            -- Every difficulty entry of the final boss (Heroic / 10H / 25N / 25H report their own creature entry in UNIT_DIED)
            for _, npcID in ipairs(d.finalBossNpcs or {d.finalBossNpc}) do
                self.bossToDungeon[npcID] = self.bossToDungeon[npcID] or {}
                table.insert(self.bossToDungeon[npcID], key)
            end
            ds.content[key] = d
            ds.order[#ds.order + 1] = key
            ds.count = ds.count + 1
        end
    end
    self.datasets["wotlk_335"] = ds
    self:SelectDataset("wotlk_335")
end
