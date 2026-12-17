local _, DJ = ...
-- Per-character Item Wishlist & Recursive Dungeon Favourites for WotLK 3.3.5a:
--  * Stores wishlisted items per character in DungeonJourneyCharacterDB.wishlist
--  * Zero startup RAM: resolves dungeon & catalog sources lazily ONLY for wishlisted itemIDs
--  * Recursively stars source dungeons in DungeonJourneyCharacterDB.favourites (and tracks
--    auto-starred instances in autoFavourites so removing the last wishlisted item cleanly
--    unstars auto-starred dungeons without ever touching manually starred favourites)
--  * 100% Warmane-safe: local GetItemCount / IsEquippedItem ownership detection, zero auto queries

DJ.Wishlist = {}
local WL = DJ.Wishlist

local function ensureTables()
    if not DJ.db then return nil, nil, nil end
    if type(DJ.db.wishlist) ~= "table" then DJ.db.wishlist = {} end
    if type(DJ.db.favourites) ~= "table" then DJ.db.favourites = {} end
    if type(DJ.db.autoFavourites) ~= "table" then DJ.db.autoFavourites = {} end
    return DJ.db.wishlist, DJ.db.favourites, DJ.db.autoFavourites
end

function WL:Invalidate()
    self._resolvedSig = nil
    self._resolved = nil
    self._dungeonItems = nil
    self._catalogCounts = nil
    self._count = nil
end

function WL:Has(itemID)
    if not itemID or itemID <= 0 or not DJ.db or type(DJ.db.wishlist) ~= "table" then
        return false
    end
    return DJ.db.wishlist[itemID] ~= nil
end

function WL:Count()
    if not DJ.db or type(DJ.db.wishlist) ~= "table" then return 0 end
    if self._count ~= nil then return self._count end
    local n = 0
    for id, v in pairs(DJ.db.wishlist) do
        if type(id) == "number" and id > 0 and v then
            n = n + 1
        end
    end
    self._count = n
    return n
end

-- 100% local ownership check (never sends a server packet on Warmane!)
function WL:IsOwned(itemID)
    if not itemID or itemID <= 0 then return false, nil end
    if IsEquippedItem and IsEquippedItem(itemID) then
        return true, "equipped"
    end
    if GetItemCount then
        local total = GetItemCount(itemID, true) or 0
        if total > 0 then
            return true, "bag"
        end
    end
    return false, nil
end

-- Single-pass targeted resolver: scans dungeon & catalog tables ONLY for itemIDs in DJ.db.wishlist
function WL:EnsureResolved()
    local wl = ensureTables()
    if not wl then return {}, {}, {} end
    local faction = DJ.Engine and DJ.Engine.Faction and DJ.Engine:Faction() or ""
    local lang = DJ.activeLanguage or ""
    local sig = faction .. "|" .. lang
    if self._resolved and self._resolvedSig == sig then
        return self._resolved, self._dungeonItems, self._catalogCounts
    end

    local resolved = {}
    local dungeonItems = {}
    local catalogCounts = {}
    local anyWish = false

    for id, saved in pairs(wl) do
        if type(id) == "number" and id > 0 and saved then
            anyWish = true
            resolved[id] = {
                itemID = id,
                saved = (type(saved) == "table") and saved or {},
                dungeonSources = {},
                catalogSources = {},
                seenDungeons = {},
                seenCatalog = {},
                quality = nil,
                name = nil,
                slotText = nil,
                item = nil,
            }
        end
    end

    if not anyWish then
        self._resolvedSig = sig
        self._resolved = resolved
        self._dungeonItems = dungeonItems
        self._catalogCounts = catalogCounts
        self._count = 0
        return resolved, dungeonItems, catalogCounts
    end

    -- 1. Scan all 81 dungeons/raids for wishlisted itemIDs
    local compMap = DJ.Data and DJ.Data.companion
    local order = DJ.Data and DJ.Data.GetDungeonOrder and DJ.Data:GetDungeonOrder() or {}
    for _, dKey in ipairs(order) do
        local d = DJ.Data:GetDungeon(dKey)
        local comp = compMap and compMap[dKey]
        if d and comp and comp.bosses then
            local modes = d.modes or {"normal"}
            for _, mode in ipairs(modes) do
                for bi, boss in ipairs(comp.bosses) do
                    local list = (boss.lootByMode and boss.lootByMode[mode]) or (mode == "normal" and boss.loot)
                    if list then
                        for i = 1, #list do
                            local item = list[i]
                            local id = item and item.itemID
                            local slot = id and resolved[id]
                            if slot then
                                local facOk = not (item.faction and faction ~= "" and item.faction ~= faction)
                                if facOk then
                                    local srcKey = dKey .. "|" .. mode .. "|" .. bi
                                    if not slot.seenDungeons[srcKey] then
                                        slot.seenDungeons[srcKey] = true
                                        slot.dungeonSources[#slot.dungeonSources + 1] = {
                                            dungeonKey = dKey,
                                            dungeonName = d.name,
                                            minLevel = d.minLevel or 0,
                                            maxLevel = d.maxLevel or 0,
                                            mode = mode,
                                            bossIndex = bi,
                                            bossName = boss.name,
                                            dropRate = item.dropRate or "",
                                            item = item,
                                        }
                                    end
                                    if not slot.item then
                                        slot.item = item
                                        slot.quality = item.quality or 3
                                        slot.name = item.name
                                        slot.slotText = item.slot or ""
                                    end
                                    dungeonItems[dKey] = dungeonItems[dKey] or {}
                                    local exists = false
                                    for _, existingID in ipairs(dungeonItems[dKey]) do
                                        if existingID == id then exists = true; break end
                                    end
                                    if not exists then
                                        dungeonItems[dKey][#dungeonItems[dKey] + 1] = id
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    -- 2. Scan all 6 Catalog categories (Reputations, PvP, Sets, Professions, Collections, Events)
    local cats = DJ.Catalog and DJ.Catalog.categories
    local pFacCode = (faction == "Alliance") and "A" or ((faction == "Horde") and "H" or nil)
    if cats then
        for _, cat in ipairs(cats) do
            for _, entry in ipairs(cat.entries or {}) do
                for pi, page in ipairs(entry.pages or {}) do
                    local facOk = (not page.f or page.f == "") or (not pFacCode) or (page.f == pFacCode)
                    if facOk and page.items then
                        local rows = page.items
                        for ri = 1, #rows do
                            local row = rows[ri]
                            local id = row[1]
                            local slot = (type(id) == "number") and resolved[id] or nil
                            if slot then
                                local cKey = cat.key .. "|" .. entry.id .. "|" .. pi
                                if not slot.seenCatalog[cKey] then
                                    slot.seenCatalog[cKey] = true
                                    local itemObj = {
                                        itemID = id,
                                        quality = row[2] or 3,
                                        name = row[3],
                                        note = row[4],
                                        catalogSource = entry.n .. " — " .. page.l,
                                    }
                                    slot.catalogSources[#slot.catalogSources + 1] = {
                                        catKey = cat.key,
                                        catName = cat.n,
                                        entryId = entry.id,
                                        entryName = entry.n,
                                        fid = entry.fid,
                                        pageIdx = pi,
                                        pageLabel = page.l,
                                        note = row[4] or "",
                                        item = itemObj,
                                    }
                                    if not slot.item then
                                        slot.item = itemObj
                                        slot.quality = row[2] or 3
                                        slot.name = row[3]
                                    end
                                end
                                local eKey = cat.key .. ":" .. entry.id
                                catalogCounts[eKey] = catalogCounts[eKey] or {}
                                catalogCounts[eKey][id] = true
                            end
                        end
                    end
                end
            end
        end
    end

    -- Also count any dungeonKey explicitly saved on hint (defensive fallback)
    for id, slot in pairs(resolved) do
        local hint = slot.saved
        if hint and hint.dungeonKey and #slot.dungeonSources == 0 then
            local d = DJ.Data and DJ.Data:GetDungeon(hint.dungeonKey)
            if d then
                dungeonItems[hint.dungeonKey] = dungeonItems[hint.dungeonKey] or {}
                local exists = false
                for _, existingID in ipairs(dungeonItems[hint.dungeonKey]) do
                    if existingID == id then exists = true; break end
                end
                if not exists then
                    dungeonItems[hint.dungeonKey][#dungeonItems[hint.dungeonKey] + 1] = id
                end
            end
        end
    end

    local count = 0
    for _ in pairs(resolved) do count = count + 1 end
    self._resolvedSig = sig
    self._resolved = resolved
    self._dungeonItems = dungeonItems
    self._catalogCounts = catalogCounts
    self._count = count
    return resolved, dungeonItems, catalogCounts
end

function WL:GetDungeonItems(dungeonKey)
    if not dungeonKey then return nil end
    local _, dItems = self:EnsureResolved()
    return dItems[dungeonKey]
end

function WL:GetDungeonCount(dungeonKey)
    local list = self:GetDungeonItems(dungeonKey)
    return list and #list or 0
end

function WL:GetCatalogEntryCount(catKey, entryId)
    if not catKey or not entryId then return 0 end
    local _, _, cCounts = self:EnsureResolved()
    local set = cCounts[catKey .. ":" .. entryId]
    if not set then return 0 end
    local n = 0
    for _ in pairs(set) do n = n + 1 end
    return n
end

-- Choose the best primary source for an item, honoring the user's saved hint first
function WL:PrimarySource(slot)
    if not slot then return nil end
    local hint = slot.saved or {}

    if hint.isCatalog and #slot.catalogSources > 0 then
        for _, cs in ipairs(slot.catalogSources) do
            if cs.catKey == hint.catKey and cs.entryId == hint.entryId and (not hint.pageIdx or cs.pageIdx == hint.pageIdx) then
                return cs, true
            end
        end
        return slot.catalogSources[1], true
    end

    if hint.dungeonKey and #slot.dungeonSources > 0 then
        for _, ds in ipairs(slot.dungeonSources) do
            if ds.dungeonKey == hint.dungeonKey and (not hint.mode or ds.mode == hint.mode) then
                return ds, false
            end
        end
        for _, ds in ipairs(slot.dungeonSources) do
            if ds.dungeonKey == hint.dungeonKey then
                return ds, false
            end
        end
    end

    if #slot.dungeonSources > 0 then
        return slot.dungeonSources[1], false
    end
    if #slot.catalogSources > 0 then
        return slot.catalogSources[1], true
    end
    return nil, false
end

local function refreshAfterChange()
    if DJ.LootFilter and DJ.LootFilter.InvalidateItemCache then
        DJ.LootFilter._cachedSearchSig = nil
    end
    if DJ.UI and DJ.UI.frame and DJ.UI.frame:IsShown() then
        DJ.UI:Refresh()
    elseif DJ.UI and DJ.UI.UpdateTabs then
        DJ.UI:UpdateTabs()
    end
    if DJ.DungeonMapPins and WorldMapFrame and WorldMapFrame:IsShown() then
        DJ.DungeonMapPins:Refresh()
    end
end

-- Add item to wishlist and recursively mark its source dungeon(s) as Favourite!
function WL:Add(itemID, hint, silent)
    itemID = tonumber(itemID)
    if not itemID or itemID <= 0 then return false end
    local wl, favs, autoFavs = ensureTables()
    if not wl then return false end

    hint = (type(hint) == "table") and hint or {}
    wl[itemID] = {
        addedAt = (time and time()) or 0,
        dungeonKey = hint.dungeonKey,
        mode = hint.mode,
        bossName = hint.bossName,
        isCatalog = hint.isCatalog == true or nil,
        catKey = hint.catKey,
        entryId = hint.entryId,
        pageIdx = hint.pageIdx,
    }
    self:Invalidate()

    local resolved = self:EnsureResolved()
    local slot = resolved[itemID]
    local starredDungeons = {}

    if not hint.isCatalog then
        if hint.dungeonKey and DJ.Data and DJ.Data:GetDungeon(hint.dungeonKey) then
            starredDungeons[hint.dungeonKey] = true
        elseif slot and #slot.dungeonSources > 0 then
            for _, ds in ipairs(slot.dungeonSources) do
                starredDungeons[ds.dungeonKey] = true
            end
        end
    end

    for dKey in pairs(starredDungeons) do
        if not favs[dKey] then
            favs[dKey] = true
            autoFavs[dKey] = true
        end
    end

    if not silent then refreshAfterChange() end
    return true
end

-- Remove item from wishlist and recursively clean up auto-starred dungeons that have 0 wishlisted items left
function WL:Remove(itemID, silent)
    itemID = tonumber(itemID)
    if not itemID or itemID <= 0 then return false end
    local wl, favs, autoFavs = ensureTables()
    if not wl or not wl[itemID] then return false end

    -- Remember candidate dungeons before removal
    local affected = {}
    local saved = wl[itemID]
    if type(saved) == "table" and saved.dungeonKey then
        affected[saved.dungeonKey] = true
    end
    local resolved = self:EnsureResolved()
    local slot = resolved[itemID]
    if slot then
        for _, ds in ipairs(slot.dungeonSources or {}) do
            affected[ds.dungeonKey] = true
        end
    end

    wl[itemID] = nil
    self:Invalidate()

    -- Re-check affected auto-favourited dungeons
    for dKey in pairs(affected) do
        if autoFavs[dKey] and self:GetDungeonCount(dKey) == 0 then
            favs[dKey] = nil
            autoFavs[dKey] = nil
        end
    end

    if not silent then refreshAfterChange() end
    return true
end

function WL:Toggle(itemID, hint)
    if self:Has(itemID) then
        self:Remove(itemID)
        return false
    else
        self:Add(itemID, hint)
        return true
    end
end

function WL:ToggleFromSearchResult(r)
    if not r or not r.itemID then return false end
    if r.isCatalog then
        return self:Toggle(r.itemID, {
            isCatalog = true,
            catKey = r.catKey,
            entryId = r.entryId,
            pageIdx = r.pageIdx,
        })
    end
    return self:Toggle(r.itemID, {
        dungeonKey = r.dungeonKey,
        mode = r.mode,
        bossName = r.bossName,
    })
end

function WL:RemoveObtained()
    local wl = ensureTables()
    if not wl then return 0 end
    local toRemove = {}
    for id, v in pairs(wl) do
        if type(id) == "number" and id > 0 and v and self:IsOwned(id) then
            toRemove[#toRemove + 1] = id
        end
    end
    for _, id in ipairs(toRemove) do
        self:Remove(id, true)
    end
    if #toRemove > 0 then refreshAfterChange() end
    return #toRemove
end

function WL:ClearAll()
    local wl, favs, autoFavs = ensureTables()
    if not wl then return 0 end
    local n = 0
    for id in pairs(wl) do
        wl[id] = nil
        n = n + 1
    end
    for dKey in pairs(autoFavs) do
        favs[dKey] = nil
        autoFavs[dKey] = nil
    end
    self:Invalidate()
    refreshAfterChange()
    return n
end

-- Build sorted rows + quick-jump dungeon strip for the dedicated Wishlist tab
function WL:CollectEntries(filterMode, searchText)
    local resolved = self:EnsureResolved()
    local LF = DJ.LootFilter
    local ruItems = DJ.ruItems
    local q = DJ:Lower(searchText or ""):gsub("^%s+", ""):gsub("%s+$", "")
    local hasQuery = (q ~= "")

    local results = {}
    local dungeonMap = {}
    local stats = { total = 0, obtained = 0, dungeonCount = 0, catalogCount = 0 }

    for id, slot in pairs(resolved) do
        stats.total = stats.total + 1
        local owned, ownedWhere = self:IsOwned(id)
        if owned then stats.obtained = stats.obtained + 1 end

        local primary, isCatalog = self:PrimarySource(slot)
        local hasDungeon = (#slot.dungeonSources > 0)
        local hasCatalog = (#slot.catalogSources > 0)
        if hasDungeon then
            local seenD = {}
            for _, ds in ipairs(slot.dungeonSources) do
                if not seenD[ds.dungeonKey] then
                    seenD[ds.dungeonKey] = true
                    local de = dungeonMap[ds.dungeonKey]
                    if not de then
                        de = {
                            key = ds.dungeonKey,
                            name = ds.dungeonName,
                            minLevel = ds.minLevel or 0,
                            mode = ds.mode,
                            count = 0,
                            neededCount = 0,
                        }
                        dungeonMap[ds.dungeonKey] = de
                    end
                    de.count = de.count + 1
                    if not owned then de.neededCount = de.neededCount + 1 end
                end
            end
        end
        if isCatalog or (not hasDungeon and hasCatalog) then
            stats.catalogCount = stats.catalogCount + 1
        end

        local passFilter = true
        if filterMode == "dungeon" then
            passFilter = hasDungeon and not isCatalog
        elseif filterMode == "catalog" then
            passFilter = isCatalog or (not hasDungeon and hasCatalog)
        elseif filterMode == "needed" then
            passFilter = not owned
        end

        if passFilter then
            local rawItem = (primary and primary.item) or slot.item or { itemID = id, quality = 3 }
            local dispName = DJ:ItemName(id, slot.name or rawItem.name)
            local info = LF and LF:InspectItem(id, rawItem) or nil
            local isBiS = LF and LF:IsItemBiSForActiveFilter(id) or false

            local nameMatch = true
            if hasQuery then
                nameMatch = DJ:Lower(dispName):find(q, 1, true) ~= nil
                    or (rawItem.name and rawItem.name ~= dispName and DJ:Lower(rawItem.name):find(q, 1, true) ~= nil)
                    or (ruItems and ruItems[id] and DJ:Lower(ruItems[id]):find(q, 1, true) ~= nil)
                if not nameMatch and primary then
                    if isCatalog then
                        local en = primary.entryName or ""
                        nameMatch = DJ:Lower(en):find(q, 1, true) ~= nil
                            or DJ:Lower(DJ:CatalogText(en)):find(q, 1, true) ~= nil
                    else
                        local dn = primary.dungeonName or ""
                        local bn = primary.bossName or ""
                        nameMatch = DJ:Lower(dn):find(q, 1, true) ~= nil
                            or DJ:Lower(DJ:Tr(dn)):find(q, 1, true) ~= nil
                            or DJ:Lower(bn):find(q, 1, true) ~= nil
                            or DJ:Lower(DJ:Tr(bn)):find(q, 1, true) ~= nil
                    end
                end
            end

            if nameMatch then
                local extraSources = (#slot.dungeonSources + #slot.catalogSources) - 1
                results[#results + 1] = {
                    itemID = id,
                    item = rawItem,
                    displayName = dispName,
                    quality = slot.quality or rawItem.quality or 3,
                    ilvl = info and info.ilvl or 0,
                    req = info and info.effReq or 0,
                    slotText = slot.slotText or rawItem.slot or "",
                    isBiS = isBiS,
                    owned = owned,
                    ownedWhere = ownedWhere,
                    isCatalog = isCatalog,
                    primary = primary,
                    extraSources = math.max(0, extraSources),
                    dungeonSources = slot.dungeonSources,
                    catalogSources = slot.catalogSources,
                    addedAt = slot.saved and slot.saved.addedAt or 0,
                }
            end
        end
    end

    local dungeonStrip = {}
    for _, de in pairs(dungeonMap) do
        dungeonStrip[#dungeonStrip + 1] = de
    end
    stats.dungeonCount = #dungeonStrip
    table.sort(dungeonStrip, function(a, b)
        if a.neededCount ~= b.neededCount then return a.neededCount > b.neededCount end
        if a.count ~= b.count then return a.count > b.count end
        return a.minLevel < b.minLevel
    end)

    -- Needed items first, then BiS, then equip level / item level descending, then name
    table.sort(results, function(a, b)
        if a.owned ~= b.owned then return not a.owned end
        if a.isBiS ~= b.isBiS then return a.isBiS end
        if a.ilvl ~= b.ilvl then return a.ilvl > b.ilvl end
        if a.quality ~= b.quality then return a.quality > b.quality end
        return a.displayName < b.displayName
    end)

    return results, dungeonStrip, stats
end
