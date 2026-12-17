local _, DJ = ...
-- WotLK 3.3.5a Achievement & Boss-Kill Statistics scanner:
--  * In 3.3.5a, achievements and statistics are PER-CHARACTER natively.
--  * Every Dungeon & Raid clear achievement and "<Boss> kills" statistic has criteria whose
--    assetID (return #8 of GetAchievementCriteriaInfo in 3.3.5a!) equals the boss's npcID.
--  * Indexing both Dungeons & Raids achievements and Statistics once lazily gives us:
--      1. Automatic per-character clear status for every Classic, TBC, and WotLK dungeon & raid;
--      2. Real 3.3.5a boss/dungeon icon paths straight from Achievement.dbc (return #10 of GetAchievementInfo).

DJ.Legacy = {
    known = false,
    indexed = false,
    achByAsset = {},
    statByAsset = {},
    iconByAsset = {},
}
local L = DJ.Legacy

function L:Available()
    return type(GetAchievementInfo) == "function" and type(GetAchievementCriteriaInfo) == "function"
end

local function isPureBossPortraitIcon(icon, cCount)
    if cCount ~= 1 or type(icon) ~= "string" or icon == "" then return false end
    return icon:lower():find("interface\\icons\\achievement_boss_", 1, true) == 1
end

function L:BuildIndex()
    if self.indexed or not self:Available() then return end
    self.indexed = true

    -- 1. Index Dungeons & Raids achievement categories (root category 168 and all its children)
    if type(GetCategoryList) == "function" and type(GetCategoryInfo) == "function" and type(GetCategoryNumAchievements) == "function" then
        local okCats, cats = pcall(GetCategoryList)
        local drCats = {[168] = true}
        if okCats and type(cats) == "table" then
            -- Multi-pass parent resolution (168 -> Classic/TBC/WotLK -> 10/25 sub-categories)
            for _ = 1, 3 do
                for _, cid in ipairs(cats) do
                    local okI, _, parentID = pcall(GetCategoryInfo, cid)
                    if okI and parentID and drCats[parentID] then
                        drCats[cid] = true
                    end
                end
            end
            for cid in pairs(drCats) do
                local okN, total = pcall(GetCategoryNumAchievements, cid)
                for idx = 1, (okN and tonumber(total) or 0) do
                    local okA, achID, _, _, _, _, _, _, _, _, icon = pcall(GetAchievementInfo, cid, idx)
                    if okA and type(achID) == "number" then
                        local okCNum, numCrit = pcall(GetAchievementNumCriteria, achID)
                        local cCount = okCNum and tonumber(numCrit) or 0
                        for cIdx = 1, cCount do
                            local okCrit, _, critType, _, _, _, _, _, assetID = pcall(GetAchievementCriteriaInfo, achID, cIdx)
                            -- critType == 0 is "Kill Creature"; ignoring other critTypes prevents NPC ID vs Achievement/Item ID collisions (e.g. 639)
                            if okCrit and critType == 0 and type(assetID) == "number" and assetID > 0 then
                                -- Prefer single-dungeon clear achievements (small criteria count) over meta-achievements
                                local prev = self.achByAsset[assetID]
                                if not prev or cCount < prev.numCriteria then
                                    self.achByAsset[assetID] = {achID = achID, critIndex = cIdx, numCriteria = cCount, icon = icon}
                                end
                                if isPureBossPortraitIcon(icon, cCount) and not self.iconByAsset[assetID] then
                                    self.iconByAsset[assetID] = icon
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    -- 2. Index Boss-Kill Statistics (GetStatisticsCategoryList)
    if type(GetStatisticsCategoryList) == "function" and type(GetCategoryNumAchievements) == "function" then
        local okList, statCats = pcall(GetStatisticsCategoryList)
        for _, cid in ipairs(okList and statCats or {}) do
            local okN, total = pcall(GetCategoryNumAchievements, cid)
            for idx = 1, (okN and tonumber(total) or 0) do
                local okA, statID, _, _, _, _, _, _, _, _, icon = pcall(GetAchievementInfo, cid, idx)
                if okA and type(statID) == "number" then
                    local okCrit, _, critType, _, _, _, _, _, assetID = pcall(GetAchievementCriteriaInfo, statID, 1)
                    if okCrit and critType == 0 and type(assetID) == "number" and assetID > 0 then
                        if not self.statByAsset[assetID] then
                            self.statByAsset[assetID] = statID
                        end
                    end
                end
            end
        end
    end
end

function L:IconForNpc(npcID)
    if not npcID then return nil end
    self:BuildIndex()
    return self.iconByAsset[npcID]
end

function L:StatKills(statID)
    if not statID or type(GetStatistic) ~= "function" then return nil end
    local ok, val = pcall(GetStatistic, statID)
    if not ok then return nil end
    return tonumber(val) or 0
end

function L:IsCleared(key)
    local d = DJ.Data and DJ.Data:GetDungeon(key)
    if not d then return nil, "unknown" end
    local override = DJ.progress and DJ.progress.legacyOverride and DJ.progress.legacyOverride[key]
    if override == "cleared" then return true, "manual"
    elseif override == "open" then return false, "manual" end

    local row = DJ.progress and DJ.progress.dungeonCompletion and DJ.progress.dungeonCompletion[key]
    if row and row.completed == true then return true, "recorded_kill" end

    if not self:Available() then return nil, "unavailable" end
    self:BuildIndex()

    -- Direct achievement ID on the dungeon record if present
    if d.achievementID then
        local ok, _, _, _, completed = pcall(GetAchievementInfo, d.achievementID)
        if ok and completed == true then return true, "achievement" end
    end

    if d.finalBossNpc then
        -- Heroic / 10H / 25N / 25H statistics and criteria reference the difficulty entry of the boss
        local kills, anyAch
        for _, npcID in ipairs(d.finalBossNpcs or {d.finalBossNpc}) do
            local statID = self.statByAsset[npcID]
            local k = statID and self:StatKills(statID)
            if k and k > 0 then return true, "statistic" end
            if k ~= nil then kills = k end
            local ach = self.achByAsset[npcID]
            if ach then
                anyAch = true
                local ok, _, _, done = pcall(GetAchievementCriteriaInfo, ach.achID, ach.critIndex)
                if ok and done == true then return true, "achievement_criteria" end
                local okA, _, _, _, fullDone = pcall(GetAchievementInfo, ach.achID)
                if okA and fullDone == true and ach.numCriteria <= 4 then return true, "achievement" end
            end
        end
        if anyAch then return false, "achievement" end
        if kills ~= nil then return false, "statistic" end
    end
    return false, "open"
end

function L:Sync()
    if not self:Available() or not DJ.progress then return end
    self:BuildIndex()
    if type(DJ.progress.legacyCleared) ~= "table" then DJ.progress.legacyCleared = {} end
    if type(DJ.progress.legacyOverride) ~= "table" then DJ.progress.legacyOverride = {} end
    local seen = DJ.progress.legacyCleared
    local newly = {}
    for _, key in ipairs(DJ.Data:GetDungeonOrder()) do
        local state = self:IsCleared(key)
        if state == true and not seen[key] then
            seen[key] = time()
            if self.known then newly[#newly + 1] = key end
        elseif state == false then
            seen[key] = nil
        end
    end
    self.known = true
    for _, key in ipairs(newly) do self:OnCleared(key) end
    if #newly > 0 then DJ:Refresh() end
end

function L:OnCleared(key)
    local d = DJ.Data:GetDungeon(key)
    DJ:Print("|cff40ff40" .. DJ.L["Dungeon cleared:"] .. "|r " .. (d and DJ:Tr(d.name) or key))
end

function L:Initialize()
    for _, field in ipairs({"legacyCleared", "legacyOverride"}) do
        DJ.progress[field] = type(DJ.progress[field]) == "table" and DJ.progress[field] or {}
    end
    DJ.Timer.After(2.0, function() L:Sync() end)
end

function L:Schedule()
    if self.pending then return end
    self.pending = true
    local delay = (InCombatLockdown and InCombatLockdown()) and 5.0 or 0.5
    DJ.Timer.After(delay, function() L.pending = nil; L:Sync() end)
end

function L:SetOverride(key, value)
    if not (DJ.Data and DJ.Data:GetDungeon(key)) then
        return false, "Unknown dungeon key. Keys are listed in /dj legacy."
    end
    if value ~= "cleared" and value ~= "open" and value ~= "auto" then
        return false, "/dj legacy set <key> cleared|open|auto"
    end
    if DJ.progress then
        DJ.progress.legacyOverride = type(DJ.progress.legacyOverride) == "table" and DJ.progress.legacyOverride or {}
        DJ.progress.legacyOverride[key] = value ~= "auto" and value or nil
    end
    self:Sync()
    DJ:Refresh()
    return true
end

function L:Lines()
    local me = UnitName and UnitName("player") or "?"
    local lines = {"3.3.5a Dungeon/Raid Clear Status | Character: " .. tostring(me)}
    for _, key in ipairs(DJ.Data:GetDungeonOrder()) do
        local d = DJ.Data:GetDungeon(key)
        local state, source = self:IsCleared(key)
        lines[#lines + 1] = string.format("%s [%s] | %s (%s)", d and d.name or key, key, state and "CLEARED" or "open", tostring(source))
    end
    return lines
end
