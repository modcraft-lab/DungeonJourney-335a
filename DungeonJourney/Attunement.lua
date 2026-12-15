local _, DJ = ...
-- Status evaluation for Dungeon Keys and Raid Attunements (Classic + TBC + WotLK 3.3.5a).
local A = DJ.Attunements
local E = DJ.Engine

function A:HideUnverified() return false end
function A:IsUnverified() return false end
function A:IsAvailable() return DJ.Client:IsWotLK335() end
function A:ShowTabs() return self:IsAvailable() end
function A:KeysVisible() return self:IsAvailable() end
function A:PageVisible() return self:IsAvailable() end

function A:DefAvailable(def)
    if not def then return false end
    if def.dataset and def.dataset ~= "wotlk_335" then return false end
    local expFilter = DJ.db and DJ.db.filters and DJ.db.filters.expansion
    if expFilter and expFilter ~= "all" and def.expansion and def.expansion ~= expFilter then
        return false
    end
    return true
end

function A:Path(def)
    local faction = E:Faction()
    return def.paths[faction] or def.paths.Both, (def.paths[faction] and faction) or (def.paths.Both and "Both") or nil
end

function A:KeyItem(def)
    if not def then return nil end
    if def.keyItemByFaction then
        local faction = E:Faction()
        if faction and def.keyItemByFaction[faction] then
            return def.keyItemByFaction[faction]
        end
    end
    return def.keyItem
end

function A:Reputation(def)
    if not def then return nil end
    if def.reputationByFaction then
        local faction = E:Faction()
        if faction and def.reputationByFaction[faction] then
            return def.reputationByFaction[faction]
        end
    end
    return def.reputation
end

function A:MinLevel(def, path)
    if path and path.minLevel then return path.minLevel end
    if def.minLevel then return def.minLevel end
    local d = def.dungeonKey and DJ.Data and DJ.Data:GetDungeon(def.dungeonKey)
    return d and d.entryLevel or nil
end

function A:SortKey(def)
    local d = def.dungeonKey and DJ.Data and DJ.Data:GetDungeon(def.dungeonKey)
    return (d and d.minLevel) or def.minLevel or 99, (d and d.entryLevel) or def.minLevel or 99
end

function A:Raw(id) return E:Raw(id) end

function A:ItemCount(id)
    if type(GetItemCount) ~= "function" then return nil end
    local ok, count = pcall(GetItemCount, id, true)
    if not ok or type(count) ~= "number" then return nil end
    return count
end

-- WotLK 3.3.5a GetFactionInfoByID returns: 1:name, 2:desc, 3:standingID (4=Neutral..8=Exalted)
function A:Standing(factionID)
    if type(GetFactionInfoByID) ~= "function" then return nil end
    local ok, name, _, standing = pcall(GetFactionInfoByID, factionID)
    if not ok or not name or type(standing) ~= "number" then return nil end
    return standing
end

local function done(id)
    local raw = A:Raw(id)
    if raw == "completed" then return true end
    if raw == "unknown" then return nil end
    return false
end

function A:Dependency(dep)
    if not dep then return true, {} end
    if dep.type == "NEXT" then
        local d = done(dep.id)
        return d, (d == false) and {dep.id} or {}
    elseif dep.type == "ALL_OF" then
        local unmet, unknown = {}, false
        for _, id in ipairs(dep.ids) do
            local d = done(id)
            if d == nil then unknown = true elseif not d then unmet[#unmet + 1] = id end
        end
        if #unmet > 0 then return false, unmet end
        return (not unknown) and true or nil, {}
    elseif dep.type == "ANY_OF" then
        local unknown = false
        for _, id in ipairs(dep.ids) do
            local d = done(id)
            if d then return true, {} end
            if d == nil then unknown = true end
        end
        if unknown then return nil, {} end
        local all = {}
        for i, id in ipairs(dep.ids) do all[i] = id end
        return false, all
    end
    return nil, {}
end

function A:ApplicableAlt(def, path)
    local alts = {}
    for _, n in ipairs(path.nodes) do if n.alt then alts[#alts + 1] = n end end
    if #alts == 0 then return nil end
    for _, n in ipairs(alts) do if done(n.id) then return n end end
    local repDef = self:Reputation(def)
    local rep = repDef and self:Standing(repDef.factionID)
    if not rep then return nil, alts end
    local best = alts[1]
    for _, n in ipairs(alts) do if rep >= n.standing then best = n end end
    return best, alts, rep
end

function A:DisplayNodes(def, path)
    local list = {}
    local applicable, alts = self:ApplicableAlt(def, path)
    for _, n in ipairs(path.nodes) do
        if not n.alt or applicable == n or (not applicable and alts) then
            list[#list + 1] = n
        end
    end
    return list, applicable
end

function A:NodeStatus(def, path, node)
    local raw = self:Raw(node.id)
    if raw == "completed" then return "completed", nil, raw end
    if raw == "unknown" then return "unknown", "Quest history unavailable", raw end
    if node.alt then
        local repDef = self:Reputation(def)
        local rep = repDef and self:Standing(repDef.factionID)
        if not rep then return "unknown", "Reputation status unavailable", raw end
        if rep < node.standing then
            return "locked", DJ:F("Requires {1} with {2}", DJ:Tr(node.standingName), DJ:Tr(repDef.name)), raw
        end
        return "available", nil, raw
    end
    local ok, unmet = self:Dependency(node.dep)
    if ok == nil then return "unknown", "Quest history unavailable", raw end
    if not ok then return "locked", unmet, raw end
    return "available", nil, raw
end

function A:Progress(def, path)
    local total, completed, altSeen, altDone = 0, 0, false, false
    for _, n in ipairs(path.nodes) do
        if n.optional then
        elseif n.alt then
            altSeen = true
            if done(n.id) then altDone = true end
        else
            total = total + 1
            if done(n.id) then completed = completed + 1 end
        end
    end
    if altSeen then total = total + 1; if altDone then completed = completed + 1 end end
    return completed, total
end

function A:EntryStatus(def)
    local path = self:Path(def)
    if not path then return "unknown", "Status unknown", nil end
    local owned
    local keyItem = self:KeyItem(def)
    if keyItem then
        local count = self:ItemCount(keyItem)
        if count then owned = count > 0 end
    end
    -- Reputation-bought keys (e.g. TBC Heroic Keys)
    local repDef = self:Reputation(def)
    if repDef and #path.nodes == 0 then
        local rep = self:Standing(repDef.factionID)
        if owned then return "completed", "Attuned (key in possession)", owned end
        if rep and repDef.standing and rep >= repDef.standing then
            return "available", "Eligible to purchase key", owned
        elseif rep then
            return "locked", DJ:F("Requires {1} with {2}", DJ:Tr(repDef.standingName or "Honored"), DJ:Tr(repDef.name)), owned
        end
    end
    local completionState, unknown = false, false
    for _, id in ipairs(path.completion and path.completion.ids or {}) do
        local d = done(id)
        if d then completionState = true elseif d == nil then unknown = true end
    end
    if completionState then return "completed", "Attuned", owned end
    if owned then return "completed", (#path.nodes == 0) and "" or "Attuned (key in possession)", owned end
    if unknown then return "unknown", "Status unknown", owned end
    if #path.nodes == 0 then
        if owned == nil then return "unknown", "Status unknown", owned end
        return "available", "", owned
    end
    local completed = self:Progress(def, path)
    local started = completed > 0
    if not started then
        for _, n in ipairs(path.nodes) do
            local raw = self:Raw(n.id)
            if raw == "accepted" or raw == "objective_complete" then started = true; break end
        end
    end
    return "available", started and "In progress" or "Not started", owned
end

function A:NextStep(def, path)
    local nodes = self:DisplayNodes(def, path)
    for _, n in ipairs(nodes) do
        if not n.optional then
            local state = self:NodeStatus(def, path, n)
            if state == "available" then return n end
        end
    end
end
