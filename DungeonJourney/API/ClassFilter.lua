local _, DJ = ...
-- WotLK 3.3.5a Class Suitability Filter (including Death Knight):
--  * NEVER calls SetHyperlink on uncached items (zero Warmane server packet spam / zero disconnect risk).
--  * Evaluates static item metadata (`armorType`, `weaponType`, `equipLoc`, `classes`) first so even
--    completely uncached items filter accurately out of the box!
--  * Refines with GetItemInfo + GetItemStats when the item is already in the client's local cache.

DJ.ClassFilter = {}
local F = DJ.ClassFilter

local function set(words)
    local result = {}
    for word in words:gmatch("%S+") do result[word] = true end
    return result
end

local known = set("WARRIOR PALADIN HUNTER ROGUE PRIEST DEATHKNIGHT SHAMAN MAGE WARLOCK DRUID")
local casters = set("PRIEST MAGE WARLOCK")

-- Weapon proficiency in WotLK 3.3.5a
local weaponByKey = {
    AXE_1H   = set("WARRIOR PALADIN HUNTER ROGUE DEATHKNIGHT SHAMAN"),
    AXE_2H   = set("WARRIOR PALADIN HUNTER DEATHKNIGHT SHAMAN"),
    BOW      = set("WARRIOR HUNTER ROGUE"),
    GUN      = set("WARRIOR HUNTER ROGUE"),
    CROSSBOW = set("WARRIOR HUNTER ROGUE"),
    THROWN   = set("WARRIOR HUNTER ROGUE"),
    MACE_1H  = set("WARRIOR PALADIN ROGUE PRIEST DEATHKNIGHT SHAMAN DRUID"),
    MACE_2H  = set("WARRIOR PALADIN DEATHKNIGHT SHAMAN DRUID"),
    POLEARM  = set("WARRIOR PALADIN HUNTER DEATHKNIGHT DRUID"),
    SWORD_1H = set("WARRIOR PALADIN HUNTER ROGUE DEATHKNIGHT MAGE WARLOCK"),
    SWORD_2H = set("WARRIOR PALADIN HUNTER DEATHKNIGHT"),
    STAFF    = set("WARRIOR HUNTER PRIEST SHAMAN MAGE WARLOCK DRUID"),
    FIST     = set("WARRIOR HUNTER ROGUE SHAMAN DRUID"),
    DAGGER   = set("WARRIOR HUNTER ROGUE PRIEST SHAMAN MAGE WARLOCK DRUID"),
    WAND     = set("PRIEST MAGE WARLOCK"),
}

-- Armor proficiency in WotLK 3.3.5a (preferred armor tier; below lvl 40 mail->plate / leather->mail)
local armorByKey = {
    CLOTH   = set("PRIEST MAGE WARLOCK"),
    LEATHER = set("ROGUE DRUID"),
    MAIL    = set("HUNTER SHAMAN"),
    PLATE   = set("WARRIOR PALADIN DEATHKNIGHT"),
    SHIELD  = set("WARRIOR PALADIN SHAMAN"),
    LIBRAM  = set("PALADIN"),
    IDOL    = set("DRUID"),
    TOTEM   = set("SHAMAN"),
    SIGIL   = set("DEATHKNIGHT"),
}

function F:ArmorSuitable(armorKey, class, level)
    if not armorKey or not armorByKey[armorKey] then return true end
    local checkKey = armorKey
    if level < 40 then
        if (class == "WARRIOR" or class == "PALADIN") and armorKey == "MAIL" then checkKey = "PLATE" end
        if (class == "HUNTER" or class == "SHAMAN") and armorKey == "LEATHER" then checkKey = "MAIL" end
    end
    return armorByKey[checkKey] and armorByKey[checkKey][class] or false
end

-- Static check using AtlasLoot/Questie tags stored on the item entry
function F:SuitableMeta(meta, class, level)
    if type(meta) ~= "table" then return nil end
    if meta.classes and not meta.classes[class] then return false end
    if meta.armorKey and meta.equipLoc ~= "INVTYPE_CLOAK" then
        if not self:ArmorSuitable(meta.armorKey, class, level) then return false end
    end
    if meta.weaponKey and weaponByKey[meta.weaponKey] then
        if not weaponByKey[meta.weaponKey][class] then return false end
    end
    return nil
end

function F:Suitable(itemID, itemEntry)
    if DJ.LootFilter then
        local db = DJ.LootFilter:Settings()
        if db.enabled then
            return DJ.LootFilter:Matches(itemID, itemEntry)
        end
    end
    local _, class = UnitClass("player")
    if not class or not known[class] then return true end
    local level = UnitLevel("player") or 80

    if itemEntry then
        local staticRes = self:SuitableMeta(itemEntry, class, level)
        if staticRes == false then return false end
    end
    if not itemID or itemID <= 0 then return true end

    local meta = DJ.Data and DJ.Data.itemMeta and DJ.Data.itemMeta[itemID]
    if meta and DJ.LootFilter then
        local cDef = DJ.LootFilter.CLASS_BY_KEY and DJ.LootFilter.CLASS_BY_KEY[class]
        local clsMask = meta[6] or 0
        if cDef and clsMask > 0 and math.floor(clsMask / cDef.bit) % 2 == 0 then return false end
        local armorKey = meta[2] and DJ.LootFilter.ARMOR_FROM_CODE and DJ.LootFilter.ARMOR_FROM_CODE[meta[2]]
        if armorKey and armorByKey[armorKey] then
            if armorKey == "PLATE" and level < 40 and class ~= "DEATHKNIGHT" then return false end
            if armorKey == "MAIL" and level < 40 and (class == "HUNTER" or class == "SHAMAN") then return false end
            if not armorByKey[armorKey][class] then return false end
        end
        local weaponKey = meta[3] and DJ.LootFilter.WEAPON_FROM_CODE and DJ.LootFilter.WEAPON_FROM_CODE[meta[3]]
        if weaponKey and weaponByKey[weaponKey] and not weaponByKey[weaponKey][class] then return false end
    end

    -- Check client item cache WITHOUT querying the server
    local name, link, _, _, _, _, _, _, equipLoc = GetItemInfo(itemID)
    if not name or not link then return true end

    if equipLoc == "INVTYPE_SHIELD" and not armorByKey.SHIELD[class] then return false end
    if equipLoc == "INVTYPE_RANGEDRIGHT" and class ~= "PRIEST" and class ~= "MAGE" and class ~= "WARLOCK" and class ~= "HUNTER" and class ~= "ROGUE" and class ~= "WARRIOR" then
        return false
    end

    if type(GetItemStats) == "function" then
        local ok, stats = pcall(GetItemStats, link)
        if ok and type(stats) == "table" then
            for stat, value in pairs(stats) do
                if type(value) == "number" and value > 0 then
                    if (class == "WARRIOR" or class == "ROGUE" or class == "DEATHKNIGHT") and (stat:find("INTELLECT", 1, true) or stat:find("SPELL_POWER", 1, true) or stat:find("SPIRIT", 1, true)) then
                        if equipLoc ~= "INVTYPE_TRINKET" and equipLoc ~= "INVTYPE_NECK" and equipLoc ~= "INVTYPE_FINGER" and equipLoc ~= "INVTYPE_CLOAK" or stat:find("SPELL_POWER", 1, true) then
                            return false
                        end
                    end
                    if casters[class] and (stat:find("STRENGTH", 1, true) or stat:find("AGILITY", 1, true)
                        or stat:find("ATTACK_POWER", 1, true) or stat:find("DEFENSE_SKILL", 1, true)
                        or stat:find("PARRY", 1, true) or stat:find("DODGE", 1, true) or stat:find("ARMOR_PENETRATION", 1, true)) then
                        return false
                    end
                end
            end
        end
    end
    return true
end

function F:Apply(icon, itemID, itemEntry)
    local lf = DJ.LootFilter and DJ.LootFilter:Settings()
    local enabled = (lf and lf.enabled) or (DJ.db and DJ.db.filters and DJ.db.filters.classFilter)
    local dim = enabled and (not lf or lf.mode == "dim") and not self:Suitable(itemID, itemEntry) or false
    icon:SetDesaturated(dim)
    local shade = dim and 0.35 or 1
    icon:SetVertexColor(shade, shade, shade, 1)
end
