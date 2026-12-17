local _, DJ = ...
-- Zero-taint 3.3.5a (Interface 30300) compatibility helpers:
--  * DJ.Timer: C_Timer-compatible After() and NewTicker() driven by a single OnUpdate frame
--    that hides itself when no timers are active (zero idle CPU).
--  * DJ.Compat: safe 3.3.5a UI helpers + Warmane-safe item tooltips (never calls SetHyperlink
--    on uncached items automatically; Right-Click queries server on demand).

DJ.Compat = {}
local Compat = DJ.Compat

-- Lightweight timer scheduler
local timers = {}
local timerFrame = CreateFrame("Frame")
timerFrame:Hide()

timerFrame:SetScript("OnUpdate", function(self, elapsed)
    local count = #timers
    if count == 0 then
        self:Hide()
        return
    end
    local i = 1
    while i <= #timers do
        local t = timers[i]
        if t.cancelled then
            table.remove(timers, i)
        else
            t.remaining = t.remaining - elapsed
            if t.remaining <= 0 then
                if t.iterations then
                    t.iterations = t.iterations - 1
                end
                if t.iterations and t.iterations <= 0 then
                    t.cancelled = true
                    table.remove(timers, i)
                else
                    t.remaining = t.duration
                    i = i + 1
                end
                pcall(t.callback, t)
            else
                i = i + 1
            end
        end
    end
    if #timers == 0 then
        self:Hide()
    end
end)

DJ.Timer = {}
function DJ.Timer.NewTicker(duration, callback, iterations)
    local t = {
        duration = math.max(0.01, tonumber(duration) or 0),
        remaining = math.max(0.01, tonumber(duration) or 0),
        callback = callback,
        iterations = iterations,
        cancelled = false,
    }
    function t:Cancel()
        self.cancelled = true
    end
    function t:IsCancelled()
        return self.cancelled == true
    end
    timers[#timers + 1] = t
    timerFrame:Show()
    return t
end

function DJ.Timer.After(duration, callback)
    return DJ.Timer.NewTicker(duration, callback, 1)
end

-- Safe UI widget helpers for 3.3.5a (where SetShown / SetEnabled / SetColorTexture do not exist)
function Compat.SetShown(region, shown)
    if not region then return end
    if shown then region:Show() else region:Hide() end
end

function Compat.SetEnabled(button, enabled)
    if not button then return end
    if enabled then button:Enable() else button:Disable() end
end

function Compat.SetColorTexture(tex, r, g, b, a)
    if not tex then return end
    if tex.SetColorTexture then
        tex:SetColorTexture(r, g, b, a or 1)
    else
        tex:SetTexture(r, g, b, a or 1)
    end
end

-- Quality colors matching standard WotLK ITEM_QUALITY_COLORS
local QUALITY_RGB = {
    [0] = {0.62, 0.62, 0.62},
    [1] = {1.00, 1.00, 1.00},
    [2] = {0.12, 1.00, 0.00},
    [3] = {0.00, 0.44, 0.87},
    [4] = {0.64, 0.21, 0.93},
    [5] = {1.00, 0.50, 0.00},
    [6] = {0.90, 0.80, 0.50},
    [7] = {0.00, 0.80, 1.00},
}

local QUALITY_HEX = {
    [0] = "|cff9d9d9d",
    [1] = "|cffffffff",
    [2] = "|cff1eff00",
    [3] = "|cff0070dd",
    [4] = "|cffa335ee",
    [5] = "|cffff8000",
    [6] = "|cffe6cc80",
    [7] = "|cff00ccff",
}

-- Unified Warmane-safe server item query queue:
--  * Single global >=0.35s throttle across ALL callers (Right-click, Hover Query, Dungeon Warmer)
--  * Session negative-cache: items still nil after querying are never re-queried in the same session
local queryTip
local HOVER_QUERY_INTERVAL = 0.35
local HOVER_QUEUE_LIMIT = 60
local hoverQueue = {}
local hoverQueuedSet = {}
local hoverCallbacks = {}
local queriedThisSession = {}
local failedQuerySession = {}
local lastGlobalQueryTime = 0
local hoverTicker

local function fireSingleServerQuery(itemID, onLoaded)
    if not itemID or itemID <= 0 then return false end
    if GetItemInfo and GetItemInfo(itemID) then
        if onLoaded then onLoaded() end
        return false
    end
    if failedQuerySession[itemID] then return false end
    if not queryTip then
        queryTip = CreateFrame("GameTooltip", "DungeonJourneyQueryTooltip", UIParent, "GameTooltipTemplate")
    end
    local now = GetTime and GetTime() or 0
    lastGlobalQueryTime = now
    queriedThisSession[itemID] = now
    queryTip:SetOwner(UIParent, "ANCHOR_NONE")
    pcall(queryTip.SetHyperlink, queryTip, "item:" .. itemID .. ":0:0:0:0:0:0:0")
    queryTip:Hide()
    DJ.Timer.After(0.4, function()
        if GetItemInfo and GetItemInfo(itemID) then
            failedQuerySession[itemID] = nil
            if onLoaded then onLoaded() end
        end
    end)
    DJ.Timer.After(1.4, function()
        if GetItemInfo and GetItemInfo(itemID) then
            failedQuerySession[itemID] = nil
            if onLoaded then onLoaded() end
        else
            -- Realm returned not-found (or timed out): blacklist for this session so Warmane never sees repeat misses!
            failedQuerySession[itemID] = true
        end
    end)
    return true
end

function Compat.IsQueryFailed(itemID)
    return failedQuerySession[itemID] == true
end

function Compat.ClearHoverQueryQueue()
    for i = #hoverQueue, 1, -1 do hoverQueue[i] = nil end
    for k in pairs(hoverQueuedSet) do hoverQueuedSet[k] = nil end
    for k in pairs(hoverCallbacks) do hoverCallbacks[k] = nil end
    if hoverTicker then
        hoverTicker:Cancel()
        hoverTicker = nil
    end
end

local function drainQueryQueue()
    if #hoverQueue == 0 then
        Compat.ClearHoverQueryQueue()
        return
    end
    local now = GetTime and GetTime() or 0
    if (now - lastGlobalQueryTime) < HOVER_QUERY_INTERVAL then return end
    while #hoverQueue > 0 do
        local nextID = table.remove(hoverQueue, 1)
        hoverQueuedSet[nextID] = nil
        local cb = hoverCallbacks[nextID]
        hoverCallbacks[nextID] = nil
        if nextID and nextID > 0 and not failedQuerySession[nextID] and not (GetItemInfo and GetItemInfo(nextID)) then
            fireSingleServerQuery(nextID, cb)
            break
        end
    end
    if #hoverQueue == 0 and hoverTicker then
        hoverTicker:Cancel()
        hoverTicker = nil
    end
end

-- Unified throttled query entry point (used by Right-Click, Hover Query, AND Dungeon Warmer!)
function Compat.QueueQuery(itemID, onLoaded, priority)
    if not itemID or itemID <= 0 then return false end
    if GetItemInfo and GetItemInfo(itemID) then
        if onLoaded then onLoaded() end
        return false
    end
    if failedQuerySession[itemID] then return false end
    local now = GetTime and GetTime() or 0
    if queriedThisSession[itemID] and (now - queriedThisSession[itemID]) < 2.0 then
        return false
    end
    if #hoverQueue == 0 and (now - lastGlobalQueryTime) >= HOVER_QUERY_INTERVAL then
        return fireSingleServerQuery(itemID, onLoaded)
    end
    hoverCallbacks[itemID] = onLoaded
    if not hoverQueuedSet[itemID] then
        if #hoverQueue >= HOVER_QUEUE_LIMIT then
            local dropped = table.remove(hoverQueue, 1)
            if dropped then
                hoverQueuedSet[dropped] = nil
                hoverCallbacks[dropped] = nil
            end
        end
        if priority then
            table.insert(hoverQueue, 1, itemID)
        else
            hoverQueue[#hoverQueue + 1] = itemID
        end
        hoverQueuedSet[itemID] = true
    end
    if not hoverTicker then
        hoverTicker = DJ.Timer.NewTicker(HOVER_QUERY_INTERVAL, drainQueryQueue)
    end
    return true
end

function Compat.QueryItemFromServer(itemID, onLoaded)
    return Compat.QueueQuery(itemID, onLoaded, true)
end

function Compat.IsAutoQueryEnabled()
    return DJ.global and DJ.global.filters and DJ.global.filters.autoQueryServer == true or false
end

function Compat.SetAutoQueryEnabled(enabled)
    if DJ.global and DJ.global.filters then
        DJ.global.filters.autoQueryServer = enabled and true or false
    end
    if not enabled then
        Compat.ClearHoverQueryQueue()
    end
end

function Compat.ToggleAutoQueryServer()
    Compat.SetAutoQueryEnabled(not Compat.IsAutoQueryEnabled())
    if DJ.UI and DJ.UI.frame and DJ.UI.frame:IsShown() then
        DJ.UI:Refresh()
    end
end

function Compat.QueueHoverQuery(itemID, onLoaded)
    if not Compat.IsAutoQueryEnabled() then return false end
    return Compat.QueueQuery(itemID, onLoaded, false)
end

-- Full Blizzard-style WotLK 3.3.5a offline item tooltip tables (zero server queries on hover!)
local BONDING_KEYS = {
    [1] = "Binds when picked up",
    [2] = "Binds when equipped",
    [3] = "Binds when used",
    [4] = "Quest Item",
}

local INVTYPE_KEYS = {
    [1]  = "Head",
    [2]  = "Neck",
    [3]  = "Shoulder",
    [4]  = "Shirt",
    [5]  = "Chest",
    [6]  = "Waist",
    [7]  = "Legs",
    [8]  = "Feet",
    [9]  = "Wrist",
    [10] = "Hands",
    [11] = "Finger",
    [12] = "Trinket",
    [13] = "One-Hand",
    [14] = "Off Hand",
    [15] = "Ranged",
    [16] = "Cloak",
    [17] = "Two-Hand",
    [19] = "Tabard",
    [20] = "Chest",
    [21] = "Main Hand",
    [22] = "Off Hand",
    [23] = "Held In Off-Hand",
    [24] = "Ammo",
    [25] = "Thrown",
    [26] = "Ranged",
    [28] = "Relic",
}

local ARMOR_SUBCLASS_KEYS = {
    [1]  = "Cloth",
    [2]  = "Leather",
    [3]  = "Mail",
    [4]  = "Plate",
    [6]  = "Shield",
    [7]  = "Libram",
    [8]  = "Idol",
    [9]  = "Totem",
    [10] = "Sigil",
}

local WEAPON_SUBCLASS_KEYS = {
    [0]  = "Axe",
    [1]  = "Axe",
    [2]  = "Bow",
    [3]  = "Gun",
    [4]  = "Mace",
    [5]  = "Mace",
    [6]  = "Polearm",
    [7]  = "Sword",
    [8]  = "Sword",
    [10] = "Staff",
    [13] = "Fist Weapon",
    [15] = "Dagger",
    [16] = "Thrown",
    [18] = "Crossbow",
    [19] = "Wand",
}

local PRIMARY_STAT_FMT = {
    [0] = "+{1} Mana",
    [1] = "+{1} Health",
    [3] = "+{1} Agility",
    [4] = "+{1} Strength",
    [5] = "+{1} Intellect",
    [6] = "+{1} Spirit",
    [7] = "+{1} Stamina",
}

local EQUIP_STAT_FMT = {
    [12] = "Equip: Increases defense rating by {1}.",
    [13] = "Equip: Increases your dodge rating by {1}.",
    [14] = "Equip: Increases your parry rating by {1}.",
    [15] = "Equip: Increases your shield block rating by {1}.",
    [16] = "Equip: Improves hit rating by {1}.",
    [17] = "Equip: Improves hit rating by {1}.",
    [18] = "Equip: Improves hit rating by {1}.",
    [19] = "Equip: Improves critical strike rating by {1}.",
    [20] = "Equip: Improves critical strike rating by {1}.",
    [21] = "Equip: Improves critical strike rating by {1}.",
    [28] = "Equip: Improves haste rating by {1}.",
    [29] = "Equip: Improves haste rating by {1}.",
    [30] = "Equip: Improves haste rating by {1}.",
    [31] = "Equip: Improves hit rating by {1}.",
    [32] = "Equip: Improves critical strike rating by {1}.",
    [35] = "Equip: Improves your resilience rating by {1}.",
    [36] = "Equip: Improves haste rating by {1}.",
    [37] = "Equip: Increases your expertise rating by {1}.",
    [38] = "Equip: Increases attack power by {1}.",
    [39] = "Equip: Increases ranged attack power by {1}.",
    [43] = "Equip: Restores {1} mana per 5 sec.",
    [44] = "Equip: Increases your armor penetration rating by {1}.",
    [45] = "Equip: Increases spell power by {1}.",
    [46] = "Equip: Restores {1} health per 5 sec.",
    [47] = "Equip: Increases your spell penetration by {1}.",
    [48] = "Equip: Increases the block value of your shield by {1}.",
}

local RESIST_FMT = {
    [1] = "+{1} Holy Resistance",
    [2] = "+{1} Fire Resistance",
    [3] = "+{1} Nature Resistance",
    [4] = "+{1} Frost Resistance",
    [5] = "+{1} Shadow Resistance",
    [6] = "+{1} Arcane Resistance",
}

local ELEM_DMG_FMT = {
    [1] = "+{1} - {2} Holy Damage",
    [2] = "+{1} - {2} Fire Damage",
    [3] = "+{1} - {2} Nature Damage",
    [4] = "+{1} - {2} Frost Damage",
    [5] = "+{1} - {2} Shadow Damage",
    [6] = "+{1} - {2} Arcane Damage",
}

local SOCKET_INFO = {
    [1] = {key = "Meta Socket",   icon = "Interface\\ItemSocketingFrame\\UI-EmptySocket-Meta"},
    [2] = {key = "Red Socket",    icon = "Interface\\ItemSocketingFrame\\UI-EmptySocket-Red"},
    [4] = {key = "Yellow Socket", icon = "Interface\\ItemSocketingFrame\\UI-EmptySocket-Yellow"},
    [8] = {key = "Blue Socket",   icon = "Interface\\ItemSocketingFrame\\UI-EmptySocket-Blue"},
}

local SPELL_TRIG_FMT = {
    [0] = "Use: {1}",
    [1] = "Equip: {1}",
    [2] = "Chance on hit: {1}",
}

local function hasBitMask(mask, bitVal)
    if not mask or mask <= 0 or not bitVal or bitVal <= 0 then return false end
    return math.floor(mask / bitVal) % 2 == 1
end

-- Lightweight on-hover parser for string-packed ItemTooltips335.lua (saves ~6.1 MB 32-bit Lua RAM!)
local tipDecodeCache = {}
local tipDecodeOrder = {}
local function parseNumList(str)
    local out = {}
    for n in str:gmatch("[^,]+") do
        out[#out + 1] = tonumber(n)
    end
    return out
end

local function decodeTip(raw)
    if type(raw) == "table" then return raw end
    if type(raw) ~= "string" then return nil end
    local cached = tipDecodeCache[raw]
    if cached then return cached end
    local t = {}
    for k, v in raw:gmatch("([a-z0-9]+)=([^;]+)") do
        if k == "d" or k == "d2" or k == "st" or k == "r" or k == "sk" or k == "sp" then
            t[k] = parseNumList(v)
        else
            t[k] = tonumber(v) or v
        end
    end
    if #tipDecodeOrder >= 250 then
        local old = table.remove(tipDecodeOrder, 1)
        if old then tipDecodeCache[old] = nil end
    end
    tipDecodeCache[raw] = t
    tipDecodeOrder[#tipDecodeOrder + 1] = raw
    return t
end

local function renderOfflineTooltip(id, item, extras)
    local displayName = DJ:ItemName(id, item.name)
    local qColor = QUALITY_RGB[item.quality or 1] or QUALITY_RGB[1]
    GameTooltip:SetText(displayName, qColor[1], qColor[2], qColor[3])

    local rawTip = (id and id > 0 and DJ.Data and DJ.Data.itemTips) and DJ.Data.itemTips[id] or nil
    local tip = rawTip and decodeTip(rawTip) or nil
    local tuple = (id and id > 0 and DJ.Data and DJ.Data.itemMeta) and DJ.Data.itemMeta[id] or nil
    if not tip then
        if extras and extras.ilvlLine then
            GameTooltip:AddLine(extras.ilvlLine, 1, 0.82, 0)
        end
        if item.slot and item.slot ~= "" then
            GameTooltip:AddLine(DJ:Tr(item.slot), 0.9, 0.88, 0.8, true)
        end
        if extras and extras.statsLine then
            GameTooltip:AddLine(extras.statsLine, 0.25, 0.95, 0.25, true)
        end
        return
    end

    local L = DJ.L

    -- 1. Heroic tag (green)
    if tip.h == 1 then
        GameTooltip:AddLine(DJ.activeLanguage == "ruRU" and L["HeroicTooltip"] or "Heroic", 0.0, 1.0, 0.0)
    end

    -- 2. Bonding & Unique (white)
    if tip.b and BONDING_KEYS[tip.b] then
        GameTooltip:AddLine(L[BONDING_KEYS[tip.b]], 1, 1, 1)
    end
    if tip.u == 2 then
        GameTooltip:AddLine(L["Unique-Equipped"], 1, 1, 1)
    elseif tip.u == 1 then
        GameTooltip:AddLine(L["Unique"], 1, 1, 1)
    end

    -- 3. Bag slots or Slot + Armor/Weapon Subtype (AddDoubleLine)
    local slotText = tip.i and INVTYPE_KEYS[tip.i] and L[INVTYPE_KEYS[tip.i]] or nil
    local subText = nil
    if tip.c == 4 and tip.sc and ARMOR_SUBCLASS_KEYS[tip.sc] then
        subText = L[ARMOR_SUBCLASS_KEYS[tip.sc]]
    elseif tip.c == 2 and tip.sc and WEAPON_SUBCLASS_KEYS[tip.sc] then
        subText = L[WEAPON_SUBCLASS_KEYS[tip.sc]]
    end
    if tip.bg and tip.bg > 0 then
        GameTooltip:AddLine(DJ:F("{1} Slot Bag", tip.bg), 1, 1, 1)
    elseif slotText and subText and slotText ~= subText then
        GameTooltip:AddDoubleLine(slotText, subText, 1, 1, 1, 1, 1, 1)
    elseif slotText then
        GameTooltip:AddLine(slotText, 1, 1, 1)
    elseif subText then
        GameTooltip:AddLine(subText, 1, 1, 1)
    elseif item.slot and item.slot ~= "" and not (tip.b == 4 and item.slot == "Quest Item") then
        GameTooltip:AddLine(DJ:Tr(item.slot), 0.9, 0.88, 0.8, true)
    end

    -- 4. Weapon Damage, Speed, Bonus Elemental Damage & DPS
    if tip.d then
        local dMin, dMax, delayMs = tip.d[1] or 0, tip.d[2] or 0, tip.d[3] or 0
        local dmgLine = DJ:F("{1} - {2} Damage", dMin, dMax)
        if delayMs > 0 then
            local spdStr = string.format("%.2f", delayMs / 1000)
            GameTooltip:AddDoubleLine(dmgLine, DJ:F("Speed {1}", spdStr), 1, 1, 1, 1, 1, 1)
        else
            GameTooltip:AddLine(dmgLine, 1, 1, 1)
        end
        local extraAvg = 0
        if tip.d2 and tip.d2[3] and ELEM_DMG_FMT[tip.d2[3]] then
            GameTooltip:AddLine(DJ:F(ELEM_DMG_FMT[tip.d2[3]], tip.d2[1] or 0, tip.d2[2] or 0), 1, 1, 1)
            extraAvg = ((tip.d2[1] or 0) + (tip.d2[2] or 0)) * 0.5
        end
        if delayMs > 0 then
            local dps = (((dMin + dMax) * 0.5) + extraAvg) / (delayMs / 1000)
            GameTooltip:AddLine(DJ:F("({1} damage per second)", string.format("%.1f", dps)), 1, 1, 1)
        end
    end

    -- 5. Armor & Shield Block
    if tip.a and tip.a > 0 then
        GameTooltip:AddLine(DJ:F("Armor: {1}", tip.a), 1, 1, 1)
    end
    if tip.bl and tip.bl > 0 then
        GameTooltip:AddLine(DJ:F("{1} Block", tip.bl), 1, 1, 1)
    end

    -- 6. Primary White Stats (Strength, Agility, Stamina, Intellect, Spirit)
    if tip.st then
        for i = 1, #tip.st, 2 do
            local st, sv = tip.st[i], tip.st[i + 1]
            local fmtKey = st and PRIMARY_STAT_FMT[st]
            if fmtKey and sv and sv ~= 0 then
                local line = DJ:F(fmtKey, math.abs(sv))
                if sv < 0 then line = line:gsub("^%+", "-") end
                GameTooltip:AddLine(line, 1, 1, 1)
            end
        end
    end

    -- 7. Magic Resistances (white)
    if tip.r then
        for i = 1, #tip.r, 2 do
            local rt, rv = tip.r[i], tip.r[i + 1]
            local fmtKey = rt and RESIST_FMT[rt]
            if fmtKey and rv and rv > 0 then
                GameTooltip:AddLine(DJ:F(fmtKey, rv), 1, 1, 1)
            end
        end
    end

    -- 8. Random Enchantment (green)
    if tip.re == 1 then
        GameTooltip:AddLine(L["<Random enchantment>"], 0.0, 1.0, 0.0)
    end

    -- 9. Gem Sockets + Socket Bonus (gray with native Blizzard socket icons)
    if tip.sk then
        for _, col in ipairs(tip.sk) do
            local info = SOCKET_INFO[col]
            if info then
                GameTooltip:AddLine("|T" .. info.icon .. ":14:14:0:0|t " .. L[info.key], 0.62, 0.62, 0.62)
            end
        end
        local bonusPool = (DJ.activeLanguage == "ruRU") and DJ.Data.itemTipBonuses or (DJ.Data.itemTipBonusesEn or DJ.Data.itemTipBonuses)
        if tip.sb and bonusPool and bonusPool[tip.sb] and bonusPool[tip.sb] ~= "" then
            GameTooltip:AddLine(DJ:F("Socket Bonus: {1}", bonusPool[tip.sb]), 0.62, 0.62, 0.62)
        end
    end

    -- 10. Class Restrictions (white if usable, red if unusable)
    local classMask = tuple and tuple[6] or 0
    if classMask > 0 and classMask < 1023 and DJ.LootFilter and DJ.LootFilter.CLASSES then
        local _, playerClass = UnitClass and UnitClass("player")
        local canUse = false
        local names = {}
        for _, cDef in ipairs(DJ.LootFilter.CLASSES) do
            if hasBitMask(classMask, cDef.bit) then
                names[#names + 1] = L[cDef.label]
                if playerClass and cDef.key == playerClass then canUse = true end
            end
        end
        if #names > 0 then
            if canUse or not playerClass then
                GameTooltip:AddLine(DJ:F("Classes: {1}", table.concat(names, ", ")), 1, 1, 1, true)
            else
                GameTooltip:AddLine(DJ:F("Classes: {1}", table.concat(names, ", ")), 1, 0.15, 0.15, true)
            end
        end
    end

    -- 11. Required Level (white if player meets level, red if too low)
    local reqLvl = tuple and tuple[5] or 0
    if reqLvl > 0 then
        local pLvl = (UnitLevel and tonumber(UnitLevel("player"))) or 80
        if pLvl >= reqLvl then
            GameTooltip:AddLine(DJ:F("Requires Level {1}", reqLvl), 1, 1, 1)
        else
            GameTooltip:AddLine(DJ:F("Requires Level {1}", reqLvl), 1, 0.15, 0.15)
        end
    end

    -- 12. Item Level (gold)
    local ilvl = tuple and tuple[4] or 0
    if ilvl > 0 then
        GameTooltip:AddLine(DJ:F("Item Level {1}", ilvl), 1, 0.82, 0)
    end

    -- 13. Green Equip Rating & Secondary Stats
    if tip.st then
        for i = 1, #tip.st, 2 do
            local st, sv = tip.st[i], tip.st[i + 1]
            local fmtKey = st and EQUIP_STAT_FMT[st]
            if fmtKey and sv and sv ~= 0 then
                GameTooltip:AddLine(DJ:F(fmtKey, sv), 0.0, 1.0, 0.0, true)
            end
        end
    end

    -- 14. Jewelcrafting Gem Enchantment Stats (from GemProperties.dbc -> SpellItemEnchantment.dbc)
    if tip.g and tip.g > 0 then
        local bonusPool = (DJ.activeLanguage == "ruRU") and DJ.Data.itemTipBonuses or (DJ.Data.itemTipBonusesEn or DJ.Data.itemTipBonuses)
        local gTxt = bonusPool and bonusPool[tip.g]
        if gTxt and gTxt ~= "" then
            GameTooltip:AddLine(gTxt, 1, 1, 1, true)
        end
    end

    -- 15. Green Spell Effects (Use / Equip / Chance on hit from Spell.dbc)
    local spellPool = (DJ.activeLanguage == "ruRU") and DJ.Data.itemTipSpells or (DJ.Data.itemTipSpellsEn or DJ.Data.itemTipSpells)
    if tip.sp and spellPool then
        for i = 1, #tip.sp, 2 do
            local trig, sid = tip.sp[i], tip.sp[i + 1]
            local desc = sid and spellPool[sid]
            local fmtKey = SPELL_TRIG_FMT[trig] or "Equip: {1}"
            if desc and desc ~= "" then
                GameTooltip:AddLine(DJ:F(fmtKey, desc), 0.0, 1.0, 0.0, true)
            end
        end
    end
end

-- Module-level reusable handlers for BindItemButton & BindSpellButton (ZERO SetScript / closure churn on virtual scroll!)
local function showBoundItemTip(btn)
    local item = btn._djItem
    if not item then return end
    GameTooltip:SetOwner(btn, "ANCHOR_RIGHT")
    local id = item.itemID
    local _, link = nil, nil
    if id and id > 0 then
        _, link = GetItemInfo(id)
    end
    local extras = (DJ.LootFilter and id and id > 0) and DJ.LootFilter:TooltipExtras(id) or nil
    -- The client's own item tooltip is in the game client's language. When the addon shows another language
    -- (ruRU client + English addon), use the bundled offline tooltip for that language if the item has one.
    local useClientTip = link and (DJ:ClientMatchesLanguage() or not (DJ.Data and DJ.Data.itemTips and DJ.Data.itemTips[id]))
    if useClientTip then
        GameTooltip:SetHyperlink("item:" .. id .. ":0:0:0:0:0:0:0")
    else
        renderOfflineTooltip(id, item, extras)
        if not link and id and id > 0 and Compat.IsAutoQueryEnabled() and not failedQuerySession[id] then
            Compat.QueueHoverQuery(id, function()
                if DJ.LootFilter then DJ.LootFilter:InvalidateItemCache(id) end
                -- Guard against stale callbacks on recycled virtual rows!
                if GameTooltip:GetOwner() == btn and btn._djItemID == id then
                    showBoundItemTip(btn)
                end
            end)
        end
    end
    if extras and extras.bisLine then
        GameTooltip:AddLine(extras.bisLine, 1, 1, 1, true)
    end
    if id and id > 0 and DJ.Wishlist and DJ.Wishlist:Has(id) then
        local owned, ownedWhere = DJ.Wishlist:IsOwned(id)
        local ownSuffix = ""
        if owned then
            local lbl = (ownedWhere == "equipped") and DJ.L["Equipped"] or DJ.L["In Bags/Bank"]
            ownSuffix = "  |cff58f078(" .. lbl .. ")|r"
        end
        GameTooltip:AddLine("|TInterface\\AddOns\\DungeonJourney\\Media\\FavouriteStar:12:12:0:0|t |cffffd100" .. DJ.L["In Wishlist"] .. "|r" .. ownSuffix, 1, 1, 1)
    end
    if item.dropRate and item.dropRate ~= "" then
        GameTooltip:AddLine(DJ:F("Drop chance: {1}", item.dropRate), 1, 0.82, 0)
    end
    if item.catalogSource and item.catalogSource ~= "" then
        GameTooltip:AddLine(DJ:F("Source: {1}", DJ:CatalogText(item.catalogSource)), 0.90, 0.82, 0.56, true)
    elseif item.source and item.source ~= "" then
        GameTooltip:AddLine(DJ:F("Dropped by {1}", DJ:Tr(item.source)), 1, 1, 1, true)
    end
    if item.note and item.note ~= "" then
        GameTooltip:AddLine(DJ:CatalogText(item.note), 0.85, 0.82, 0.72, true)
    end
    if id and id > 0 then
        GameTooltip:AddLine("ID: " .. id, 0.5, 0.65, 0.85)
        if not link then
            if failedQuerySession[id] then
                GameTooltip:AddLine(DJ.L["Item unavailable in realm cache"], 0.75, 0.55, 0.45, true)
            elseif Compat.IsAutoQueryEnabled() then
                GameTooltip:AddLine(DJ.L["Server query active (caching on hover) | Shift-click: Link in chat"], 0.45, 0.95, 0.55, true)
            else
                GameTooltip:AddLine(DJ.L["Right-click: Query item from server | Shift-click: Link in chat"], 0.65, 0.85, 0.65, true)
            end
        end
    end
    GameTooltip:Show()
end

local function onBoundItemClick(btn, mouseButton)
    local item = btn._djItem
    local id = item and item.itemID
    if not id or id <= 0 then return end
    local _, link = GetItemInfo(id)
    if mouseButton == "RightButton" then
        if not link and not failedQuerySession[id] then
            Compat.QueryItemFromServer(id, function()
                if GameTooltip:GetOwner() == btn and btn._djItemID == id then showBoundItemTip(btn) end
                if DJ.UI and DJ.UI.frame and DJ.UI.frame:IsShown() then DJ:Refresh() end
            end)
        end
        return
    end
    if IsModifiedClick and IsModifiedClick("CHATLINK") and ChatEdit_InsertLink then
        if link then
            ChatEdit_InsertLink(link)
        elseif not failedQuerySession[id] then
            -- Never fabricate a malformed 8-field link on Warmane; safely query once so next Shift-click inserts the authentic server link!
            Compat.QueryItemFromServer(id, function()
                if GameTooltip:GetOwner() == btn and btn._djItemID == id then showBoundItemTip(btn) end
            end)
            DJ:Print(DJ.L["Item not cached yet - querying server, Shift-click again in 1 sec to link."])
        end
    elseif IsModifiedClick and IsModifiedClick("DRESSUP") and DressUpItemLink then
        if link then
            DressUpItemLink(link)
        elseif not failedQuerySession[id] then
            -- Avoid unthrottled DressUpModel:TryOn server packet on uncached item; query safely first!
            Compat.QueryItemFromServer(id, function()
                local _, cachedLink = GetItemInfo(id)
                if cachedLink then DressUpItemLink(cachedLink) end
            end)
        end
    end
end

local function showBoundSpellTip(btn)
    local spellEntry = btn._djSpell
    if not spellEntry then return end
    GameTooltip:SetOwner(btn, "ANCHOR_RIGHT")
    local sid = spellEntry.spellID
    local ok = false
    if sid and sid > 0 and GameTooltip.SetHyperlink then
        ok = pcall(GameTooltip.SetHyperlink, GameTooltip, "spell:" .. sid)
    end
    if not ok or (GameTooltip.NumLines and GameTooltip:NumLines() == 0) then
        GameTooltip:SetText(DJ:SpellName(sid, spellEntry.name), 1, 0.82, 0)
    end
    if spellEntry.note and spellEntry.note ~= "" then
        GameTooltip:AddLine(DJ:CatalogText(spellEntry.note), 0.85, 0.82, 0.72, true)
    end
    if sid and sid > 0 then
        GameTooltip:AddLine("Spell ID: " .. sid, 0.5, 0.65, 0.85)
        GameTooltip:AddLine(DJ.L["Shift-click: Link in chat"], 0.65, 0.85, 0.65, true)
    end
    GameTooltip:Show()
end

local function onBoundSpellClick(btn)
    local spellEntry = btn._djSpell
    local sid = spellEntry and spellEntry.spellID
    if not sid or sid <= 0 then return end
    if IsModifiedClick and IsModifiedClick("CHATLINK") and ChatEdit_InsertLink then
        local link = GetSpellLink and GetSpellLink(sid)
        if link then
            ChatEdit_InsertLink(link)
        else
            local nm = DJ:SpellName(sid, spellEntry.name)
            ChatEdit_InsertLink("|cff71d5ff|Hspell:" .. sid .. "|h[" .. nm .. "]|h|r")
        end
    end
end

local function onBoundEnter(btn)
    if btn._djBindMode == "item" then
        showBoundItemTip(btn)
    elseif btn._djBindMode == "spell" then
        showBoundSpellTip(btn)
    end
end

local function onBoundClick(btn, mouseButton)
    if btn._djBindMode == "item" then
        onBoundItemClick(btn, mouseButton)
    elseif btn._djBindMode == "spell" then
        onBoundSpellClick(btn, mouseButton)
    end
end

local function onBoundLeave(btn)
    if btn._djBindMode ~= nil then
        GameTooltip:Hide()
    end
end

local function ensureBoundHandlers(btn)
    if btn._djHandlersWired then return end
    btn._djHandlersWired = true
    btn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    btn:SetScript("OnEnter", onBoundEnter)
    btn:SetScript("OnLeave", onBoundLeave)
    btn:SetScript("OnClick", onBoundClick)
end

-- Warmane-safe item tooltip + Shift-click chat link + Ctrl-click dressing room + Right-click server query
function Compat.BindItemButton(btn, item)
    if not btn or not item then return end
    btn._djItem = item
    btn._djItemID = item.itemID
    btn._djSpell = nil
    btn._djSpellID = nil
    btn._djBindMode = "item"
    ensureBoundHandlers(btn)
end

-- 100% local Spell.dbc tooltip + Shift-click spell link (for Enchanting & pure profession spells; zero server queries!)
function Compat.BindSpellButton(btn, spellEntry)
    if not btn or not spellEntry then return end
    btn._djSpell = spellEntry
    btn._djSpellID = spellEntry.spellID
    btn._djItem = nil
    btn._djItemID = nil
    btn._djBindMode = "spell"
    ensureBoundHandlers(btn)
end

function Compat.ClearBindButton(btn)
    if not btn then return end
    btn._djItem = nil
    btn._djItemID = nil
    btn._djSpell = nil
    btn._djSpellID = nil
    btn._djBindMode = nil
end
