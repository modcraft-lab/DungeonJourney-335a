local _, DJ = ...
-- Full WotLK 3.3.5a Loot Filter Engine for DungeonJourney:
--  * Filters by Class (all 10 WotLK classes + Auto Player Class)
--  * Filters by Specialization (all 32 WotLK specs, with BiS & ClassLoot curation + role stat rules)
--  * Filters by Armor Type, Equipment Slot, Weapon Type, 18 WotLK Stats (AND / OR), Min iLvl, Recipes, BiS-only
--  * 100% Warmane-safe: uses pre-extracted Data/ItemMeta335.lua + cache-only GetItemStats(link),
--    plus an optional user-triggered throttled (3 items/sec) cache warmer via DungeonJourneyQueryTooltip.

DJ.LootFilter = {}
local LF = DJ.LootFilter

-- Exact powers of 2 up to 2^32 (safe in IEEE-754 double without 32-bit signed bitlib issues)
local POW2 = {}
for i = 0, 35 do POW2[i] = 2 ^ i end

local function hasBit(mask, bitVal)
    if not mask or mask <= 0 or not bitVal or bitVal <= 0 then return false end
    return math.floor(mask / bitVal) % 2 == 1
end

local function addBit(mask, bitVal)
    mask = mask or 0
    if not bitVal or bitVal <= 0 then return mask end
    if not hasBit(mask, bitVal) then return mask + bitVal end
    return mask
end

local function sumBits(keys, bitTable)
    local m = 0
    for _, k in ipairs(keys or {}) do
        if bitTable[k] then m = addBit(m, bitTable[k]) end
    end
    return m
end

-- ---------------------------------------------------------------------------
-- 1. Canonical Codes & Bitmasks (must match Data/ItemMeta335.lua)
-- ---------------------------------------------------------------------------
LF.SLOT_FROM_CODE = {
    [1] = "HEAD", [2] = "NECK", [3] = "SHOULDER", [4] = "CLOAK", [5] = "CHEST",
    [6] = "WRIST", [7] = "HANDS", [8] = "WAIST", [9] = "LEGS", [10] = "FEET",
    [11] = "RING", [12] = "TRINKET", [13] = "OFFHAND", [14] = "RELIC",
    [15] = "WEAPON", [16] = "RANGED", [17] = "BAG", [18] = "RECIPE",
    [19] = "TOKEN", [20] = "SHIRT", [21] = "TABARD",
}

LF.ARMOR_FROM_CODE = {
    [1] = "CLOTH", [2] = "LEATHER", [3] = "MAIL", [4] = "PLATE",
    [5] = "SHIELD", [6] = "LIBRAM", [7] = "IDOL", [8] = "TOTEM", [9] = "SIGIL",
}

LF.WEAPON_FROM_CODE = {
    [1] = "SWORD_1H", [2] = "SWORD_2H", [3] = "AXE_1H", [4] = "AXE_2H",
    [5] = "MACE_1H", [6] = "MACE_2H", [7] = "DAGGER", [8] = "FIST",
    [9] = "POLEARM", [10] = "STAFF", [11] = "BOW", [12] = "GUN",
    [13] = "CROSSBOW", [14] = "WAND", [15] = "THROWN",
}

LF.STAT_BITS = {
    STR   = POW2[0],  -- 1
    AGI   = POW2[1],  -- 2
    STA   = POW2[2],  -- 4
    INT   = POW2[3],  -- 8
    SPI   = POW2[4],  -- 16
    SP    = POW2[5],  -- 32
    AP    = POW2[6],  -- 64
    CRIT  = POW2[7],  -- 128
    HIT   = POW2[8],  -- 256
    HASTE = POW2[9],  -- 512
    ARP   = POW2[10], -- 1024
    EXP   = POW2[11], -- 2048
    MP5   = POW2[12], -- 4096
    DEF   = POW2[13], -- 8192
    DODGE = POW2[14], -- 16384
    PARRY = POW2[15], -- 32768
    BLOCK = POW2[16], -- 65536
    RESIL = POW2[17], -- 131072
}

LF.STATS_ORDER = {
    {key = "STR",   label = "Strength"},
    {key = "AGI",   label = "Agility"},
    {key = "STA",   label = "Stamina"},
    {key = "INT",   label = "Intellect"},
    {key = "SPI",   label = "Spirit"},
    {key = "SP",    label = "Spell Power"},
    {key = "AP",    label = "Attack Power"},
    {key = "CRIT",  label = "Critical Strike"},
    {key = "HIT",   label = "Hit Rating"},
    {key = "HASTE", label = "Haste Rating"},
    {key = "ARP",   label = "Armor Penetration"},
    {key = "EXP",   label = "Expertise"},
    {key = "MP5",   label = "Mana per 5 sec"},
    {key = "DEF",   label = "Defense"},
    {key = "DODGE", label = "Dodge"},
    {key = "PARRY", label = "Parry"},
    {key = "BLOCK", label = "Block"},
    {key = "RESIL", label = "Resilience"},
}

LF.ARMOR_CHOICES = {
    {key = "CLOTH",   label = "Cloth"},
    {key = "LEATHER", label = "Leather"},
    {key = "MAIL",    label = "Mail"},
    {key = "PLATE",   label = "Plate"},
    {key = "SHIELD",  label = "Shield"},
    {key = "RELIC",   label = "Relic"},
}

LF.SLOT_CHOICES = {
    {key = "HEAD",     label = "Head"},
    {key = "NECK",     label = "Neck"},
    {key = "SHOULDER", label = "Shoulder"},
    {key = "CLOAK",    label = "Back"},
    {key = "CHEST",    label = "Chest"},
    {key = "WRIST",    label = "Wrist"},
    {key = "HANDS",    label = "Hands"},
    {key = "WAIST",    label = "Waist"},
    {key = "LEGS",     label = "Legs"},
    {key = "FEET",     label = "Feet"},
    {key = "RING",     label = "Ring"},
    {key = "TRINKET",  label = "Trinket"},
    {key = "OFFHAND",  label = "Held in Off-Hand"},
}

LF.WEAPON_CHOICES = {
    {key = "SWORD_1H", label = "1H Sword"},
    {key = "SWORD_2H", label = "2H Sword"},
    {key = "AXE_1H",   label = "1H Axe"},
    {key = "AXE_2H",   label = "2H Axe"},
    {key = "MACE_1H",  label = "1H Mace"},
    {key = "MACE_2H",  label = "2H Mace"},
    {key = "DAGGER",   label = "Dagger"},
    {key = "FIST",     label = "Fist Weapon"},
    {key = "POLEARM",  label = "Polearm"},
    {key = "STAFF",    label = "Staff"},
    {key = "BOW",      label = "Bow"},
    {key = "GUN",      label = "Gun"},
    {key = "CROSSBOW", label = "Crossbow"},
    {key = "WAND",     label = "Wand"},
    {key = "THROWN",   label = "Thrown"},
}

local CLASS_SHEET = "Interface\\Glues\\CharacterCreate\\UI-CharacterCreate-Classes"
local function classCoords(key, l, r, t, b)
    local tc = CLASS_ICON_TCOORDS and CLASS_ICON_TCOORDS[key]
    if tc then
        return {tc[1] + 0.015, tc[2] - 0.015, tc[3] + 0.015, tc[4] - 0.015}
    end
    return {l + 0.015, r - 0.015, t + 0.015, b - 0.015}
end

LF.CLASSES = {
    {key = "WARRIOR",     label = "Warrior",      bit = POW2[0], color = "|cffc79c6e", icon = CLASS_SHEET, texCoord = classCoords("WARRIOR",     0.00, 0.25, 0.00, 0.25)},
    {key = "PALADIN",     label = "Paladin",      bit = POW2[1], color = "|cfff58cba", icon = CLASS_SHEET, texCoord = classCoords("PALADIN",     0.00, 0.25, 0.50, 0.75)},
    {key = "HUNTER",      label = "Hunter",       bit = POW2[2], color = "|cffabd473", icon = CLASS_SHEET, texCoord = classCoords("HUNTER",      0.00, 0.25, 0.25, 0.50)},
    {key = "ROGUE",       label = "Rogue",        bit = POW2[3], color = "|cfffff569", icon = CLASS_SHEET, texCoord = classCoords("ROGUE",       0.49609375, 0.7421875, 0.00, 0.25)},
    {key = "PRIEST",      label = "Priest",       bit = POW2[4], color = "|cffffffff", icon = CLASS_SHEET, texCoord = classCoords("PRIEST",      0.49609375, 0.7421875, 0.25, 0.50)},
    {key = "DEATHKNIGHT", label = "Death Knight", bit = POW2[5], color = "|cffc41f3b", icon = CLASS_SHEET, texCoord = classCoords("DEATHKNIGHT", 0.25, 0.50, 0.50, 0.75)},
    {key = "SHAMAN",      label = "Shaman",       bit = POW2[6], color = "|cff0070de", icon = CLASS_SHEET, texCoord = classCoords("SHAMAN",      0.25, 0.49609375, 0.25, 0.50)},
    {key = "MAGE",        label = "Mage",         bit = POW2[7], color = "|cff69ccf0", icon = CLASS_SHEET, texCoord = classCoords("MAGE",        0.25, 0.49609375, 0.00, 0.25)},
    {key = "WARLOCK",     label = "Warlock",      bit = POW2[8], color = "|cff9482c9", icon = CLASS_SHEET, texCoord = classCoords("WARLOCK",     0.7421875, 0.98828125, 0.25, 0.50)},
    {key = "DRUID",       label = "Druid",        bit = POW2[9], color = "|cffff7d0a", icon = CLASS_SHEET, texCoord = classCoords("DRUID",       0.7421875, 0.98828125, 0.00, 0.25)},
}

LF.CLASS_BY_KEY = {}
for _, c in ipairs(LF.CLASSES) do LF.CLASS_BY_KEY[c.key] = c end

local function setOf(str)
    local t = {}
    for w in (str or ""):gmatch("%S+") do t[w] = true end
    return t
end

-- Class-wide weapon & armor proficiencies (used when Spec = Any)
LF.CLASS_WEAPONS = {
    WARRIOR     = setOf("AXE_1H AXE_2H SWORD_1H SWORD_2H MACE_1H MACE_2H POLEARM STAFF DAGGER FIST BOW GUN CROSSBOW THROWN"),
    PALADIN     = setOf("AXE_1H AXE_2H SWORD_1H SWORD_2H MACE_1H MACE_2H POLEARM"),
    HUNTER      = setOf("AXE_1H AXE_2H SWORD_1H SWORD_2H POLEARM STAFF DAGGER FIST BOW GUN CROSSBOW THROWN"),
    ROGUE       = setOf("AXE_1H SWORD_1H MACE_1H DAGGER FIST BOW GUN CROSSBOW THROWN"),
    PRIEST      = setOf("MACE_1H DAGGER STAFF WAND"),
    DEATHKNIGHT = setOf("AXE_1H AXE_2H SWORD_1H SWORD_2H MACE_1H MACE_2H POLEARM"),
    SHAMAN      = setOf("AXE_1H AXE_2H MACE_1H MACE_2H STAFF DAGGER FIST"),
    MAGE        = setOf("SWORD_1H DAGGER STAFF WAND"),
    WARLOCK     = setOf("SWORD_1H DAGGER STAFF WAND"),
    DRUID       = setOf("MACE_1H MACE_2H POLEARM STAFF DAGGER FIST"),
}

LF.CLASS_PRIMARY_ARMOR = {
    WARRIOR = "PLATE", PALADIN = "PLATE", DEATHKNIGHT = "PLATE",
    HUNTER = "MAIL", SHAMAN = "MAIL",
    ROGUE = "LEATHER", DRUID = "LEATHER",
    PRIEST = "CLOTH", MAGE = "CLOTH", WARLOCK = "CLOTH",
}

LF.CLASS_RELIC = {
    PALADIN = "LIBRAM", DRUID = "IDOL", SHAMAN = "TOTEM", DEATHKNIGHT = "SIGIL",
}

LF.CLASS_CAN_SHIELD = {WARRIOR = true, PALADIN = true, SHAMAN = true}

local ARMOR_RANK = {CLOTH = 1, LEATHER = 2, MAIL = 3, PLATE = 4}

-- ---------------------------------------------------------------------------
-- 2. All 32 WotLK 3.3.5a Specializations (exact bit indices 0..31!)
-- ---------------------------------------------------------------------------
local SB = LF.STAT_BITS
local FORBID_MELEE  = sumBits({"INT", "SPI", "SP", "MP5", "DEF", "PARRY", "BLOCK"}, SB)
local FORBID_HYB_MD = sumBits({"SPI", "SP", "DEF", "PARRY", "BLOCK"}, SB)
local FORBID_TANK   = sumBits({"INT", "SPI", "SP", "MP5"}, SB)
local FORBID_CASTER = sumBits({"STR", "AGI", "AP", "ARP", "EXP", "DEF", "DODGE", "PARRY", "BLOCK"}, SB)
local FORBID_HEALER = sumBits({"STR", "AGI", "AP", "ARP", "EXP", "HIT", "DEF", "DODGE", "PARRY", "BLOCK"}, SB)

local RAW_SPECS = {
    -- 0..2 Warrior
    {idx = 0,  key = "WARRIOR_ARMS",     class = "WARRIOR",     label = "Arms",               icon = "Interface\\Icons\\Ability_Warrior_SavageBlow",
     armor = "PLATE", weapons = setOf("SWORD_2H AXE_2H MACE_2H POLEARM BOW GUN CROSSBOW THROWN"),
     want = sumBits({"STR", "ARP", "CRIT", "HIT", "EXP", "AP"}, SB), forbid = FORBID_MELEE},
    {idx = 1,  key = "WARRIOR_FURY",     class = "WARRIOR",     label = "Fury",               icon = "Interface\\Icons\\Ability_Warrior_InnerRage",
     armor = "PLATE", weapons = setOf("SWORD_2H AXE_2H MACE_2H POLEARM SWORD_1H AXE_1H MACE_1H BOW GUN CROSSBOW THROWN"),
     want = sumBits({"STR", "ARP", "CRIT", "HIT", "EXP", "AGI", "AP", "HASTE"}, SB), forbid = FORBID_MELEE},
    {idx = 2,  key = "WARRIOR_PROT",     class = "WARRIOR",     label = "Protection",         icon = "Interface\\Icons\\Ability_Warrior_DefensiveStance",
     armor = "PLATE", shield = true, tank = true, weapons = setOf("SWORD_1H AXE_1H MACE_1H DAGGER FIST BOW GUN CROSSBOW THROWN"),
     want = sumBits({"DEF", "DODGE", "PARRY", "BLOCK", "STA"}, SB), forbid = FORBID_TANK},

    -- 3..5 Paladin
    {idx = 3,  key = "PALADIN_HOLY",     class = "PALADIN",     label = "Holy",               icon = "Interface\\Icons\\Spell_Holy_HolyBolt",
     armor = "PLATE", shield = true, offhand = true, relic = "LIBRAM", healer = true,
     weapons = setOf("MACE_1H SWORD_1H AXE_1H"),
     want = sumBits({"INT", "SP", "HASTE", "CRIT", "MP5"}, SB), forbid = FORBID_HEALER},
    {idx = 4,  key = "PALADIN_PROT",     class = "PALADIN",     label = "Protection",         icon = "Interface\\Icons\\Ability_Paladin_ShieldoftheTemplar",
     armor = "PLATE", shield = true, relic = "LIBRAM", tank = true,
     weapons = setOf("MACE_1H SWORD_1H AXE_1H"),
     want = sumBits({"DEF", "DODGE", "PARRY", "BLOCK", "STA"}, SB), forbid = FORBID_TANK},
    {idx = 5,  key = "PALADIN_RET",      class = "PALADIN",     label = "Retribution",        icon = "Interface\\Icons\\Spell_Holy_AuraOfLight",
     armor = "PLATE", relic = "LIBRAM",
     weapons = setOf("SWORD_2H AXE_2H MACE_2H POLEARM"),
     want = sumBits({"STR", "CRIT", "HIT", "EXP", "HASTE", "AP", "AGI", "ARP"}, SB), forbid = FORBID_HYB_MD},

    -- 6..8 Hunter
    {idx = 6,  key = "HUNTER_BM",        class = "HUNTER",      label = "Beast Mastery",      icon = "Interface\\Icons\\Ability_Hunter_BeastTaming",
     armor = "MAIL", weapons = setOf("BOW GUN CROSSBOW POLEARM STAFF SWORD_2H AXE_2H SWORD_1H AXE_1H DAGGER FIST"),
     want = sumBits({"AGI", "AP", "CRIT", "HIT", "ARP", "HASTE"}, SB), forbid = FORBID_HYB_MD},
    {idx = 7,  key = "HUNTER_MM",        class = "HUNTER",      label = "Marksmanship",       icon = "Interface\\Icons\\Ability_Marksmanship",
     armor = "MAIL", weapons = setOf("BOW GUN CROSSBOW POLEARM STAFF SWORD_2H AXE_2H SWORD_1H AXE_1H DAGGER FIST"),
     want = sumBits({"AGI", "ARP", "CRIT", "HIT", "AP", "HASTE"}, SB), forbid = FORBID_HYB_MD},
    {idx = 8,  key = "HUNTER_SURV",      class = "HUNTER",      label = "Survival",           icon = "Interface\\Icons\\Ability_Hunter_SurvivalInstincts",
     armor = "MAIL", weapons = setOf("BOW GUN CROSSBOW POLEARM STAFF SWORD_2H AXE_2H SWORD_1H AXE_1H DAGGER FIST"),
     want = sumBits({"AGI", "CRIT", "HIT", "AP", "ARP", "HASTE"}, SB), forbid = FORBID_HYB_MD},

    -- 9..11 Rogue
    {idx = 9,  key = "ROGUE_ASSA",       class = "ROGUE",       label = "Assassination",      icon = "Interface\\Icons\\Ability_Rogue_Eviscerate",
     armor = "LEATHER", weapons = setOf("DAGGER BOW GUN CROSSBOW THROWN"),
     want = sumBits({"AGI", "AP", "HIT", "HASTE", "CRIT", "EXP", "ARP"}, SB), forbid = FORBID_MELEE},
    {idx = 10, key = "ROGUE_COMBAT",     class = "ROGUE",       label = "Combat",             icon = "Interface\\Icons\\Ability_BackStab",
     armor = "LEATHER", weapons = setOf("SWORD_1H AXE_1H MACE_1H FIST DAGGER BOW GUN CROSSBOW THROWN"),
     want = sumBits({"AGI", "ARP", "AP", "HIT", "EXP", "CRIT", "HASTE"}, SB), forbid = FORBID_MELEE},
    {idx = 11, key = "ROGUE_SUB",        class = "ROGUE",       label = "Subtlety",           icon = "Interface\\Icons\\Ability_Ambush",
     armor = "LEATHER", weapons = setOf("DAGGER SWORD_1H AXE_1H MACE_1H FIST BOW GUN CROSSBOW THROWN"),
     want = sumBits({"AGI", "ARP", "AP", "CRIT", "HIT", "EXP", "HASTE"}, SB), forbid = FORBID_MELEE},

    -- 12..14 Priest
    {idx = 12, key = "PRIEST_DISC",      class = "PRIEST",      label = "Discipline",         icon = "Interface\\Icons\\Spell_Holy_PowerWordShield",
     armor = "CLOTH", offhand = true, healer = true, weapons = setOf("MACE_1H DAGGER STAFF WAND"),
     want = sumBits({"SP", "INT", "CRIT", "HASTE", "SPI", "MP5"}, SB), forbid = FORBID_HEALER},
    {idx = 13, key = "PRIEST_HOLY",      class = "PRIEST",      label = "Holy",               icon = "Interface\\Icons\\Spell_Holy_GuardianSpirit",
     armor = "CLOTH", offhand = true, healer = true, weapons = setOf("MACE_1H DAGGER STAFF WAND"),
     want = sumBits({"SP", "INT", "SPI", "HASTE", "CRIT", "MP5"}, SB), forbid = FORBID_HEALER},
    {idx = 14, key = "PRIEST_SHADOW",    class = "PRIEST",      label = "Shadow",             icon = "Interface\\Icons\\Spell_Shadow_ShadowWordPain",
     armor = "CLOTH", offhand = true, caster = true, weapons = setOf("MACE_1H DAGGER STAFF WAND"),
     want = sumBits({"SP", "HASTE", "CRIT", "HIT", "SPI", "INT"}, SB), forbid = FORBID_CASTER},

    -- 15..18 Death Knight
    {idx = 15, key = "DK_BLOOD_TANK",    class = "DEATHKNIGHT", label = "Blood (Tank)",       icon = "Interface\\Icons\\Spell_Deathknight_BloodPresence",
     armor = "PLATE", relic = "SIGIL", tank = true, weapons = setOf("SWORD_2H AXE_2H MACE_2H POLEARM SWORD_1H AXE_1H MACE_1H"),
     want = sumBits({"DEF", "DODGE", "PARRY", "STA"}, SB), forbid = addBit(FORBID_TANK, SB.BLOCK)},
    {idx = 16, key = "DK_FROST",         class = "DEATHKNIGHT", label = "Frost",              icon = "Interface\\Icons\\Spell_Deathknight_FrostPresence",
     armor = "PLATE", relic = "SIGIL", weapons = setOf("SWORD_1H AXE_1H MACE_1H"),
     want = sumBits({"STR", "ARP", "CRIT", "HIT", "EXP", "HASTE", "AP"}, SB), forbid = FORBID_MELEE},
    {idx = 17, key = "DK_UNHOLY",        class = "DEATHKNIGHT", label = "Unholy",             icon = "Interface\\Icons\\Spell_Deathknight_UnholyPresence",
     armor = "PLATE", relic = "SIGIL", weapons = setOf("SWORD_2H AXE_2H MACE_2H POLEARM"),
     want = sumBits({"STR", "HASTE", "CRIT", "HIT", "EXP", "ARP", "AP"}, SB), forbid = FORBID_MELEE},
    {idx = 18, key = "DK_BLOOD_DPS",     class = "DEATHKNIGHT", label = "Blood (DPS)",        icon = "Interface\\Icons\\Spell_Deathknight_BloodPresence",
     armor = "PLATE", relic = "SIGIL", weapons = setOf("SWORD_2H AXE_2H MACE_2H POLEARM"),
     want = sumBits({"STR", "ARP", "CRIT", "HIT", "EXP", "AP"}, SB), forbid = FORBID_MELEE},

    -- 19..21 Shaman
    {idx = 19, key = "SHAMAN_ELE",       class = "SHAMAN",      label = "Elemental",          icon = "Interface\\Icons\\Spell_Nature_Lightning",
     armor = "MAIL", shield = true, offhand = true, relic = "TOTEM", caster = true,
     weapons = setOf("MACE_1H DAGGER STAFF"),
     want = sumBits({"SP", "HASTE", "CRIT", "HIT", "INT", "MP5"}, SB), forbid = FORBID_CASTER},
    {idx = 20, key = "SHAMAN_ENH",       class = "SHAMAN",      label = "Enhancement",        icon = "Interface\\Icons\\Spell_Nature_LightningShield",
     armor = "MAIL", relic = "TOTEM", weapons = setOf("AXE_1H MACE_1H FIST"),
     want = sumBits({"AGI", "AP", "HIT", "EXP", "HASTE", "CRIT"}, SB), forbid = sumBits({"SPI", "DEF", "PARRY", "BLOCK"}, SB)},
    {idx = 21, key = "SHAMAN_RESTO",     class = "SHAMAN",      label = "Restoration",        icon = "Interface\\Icons\\Spell_Nature_MagicImmunity",
     armor = "MAIL", shield = true, offhand = true, relic = "TOTEM", healer = true,
     weapons = setOf("MACE_1H DAGGER STAFF"),
     want = sumBits({"SP", "HASTE", "MP5", "CRIT", "INT"}, SB), forbid = FORBID_HEALER},

    -- 22..24 Mage
    {idx = 22, key = "MAGE_ARCANE",      class = "MAGE",        label = "Arcane",             icon = "Interface\\Icons\\Spell_Holy_MagicalSentry",
     armor = "CLOTH", offhand = true, caster = true, weapons = setOf("SWORD_1H DAGGER STAFF WAND"),
     want = sumBits({"SP", "HASTE", "CRIT", "HIT", "INT", "SPI"}, SB), forbid = FORBID_CASTER},
    {idx = 23, key = "MAGE_FIRE",        class = "MAGE",        label = "Fire",               icon = "Interface\\Icons\\Spell_Fire_FireBolt02",
     armor = "CLOTH", offhand = true, caster = true, weapons = setOf("SWORD_1H DAGGER STAFF WAND"),
     want = sumBits({"SP", "CRIT", "HASTE", "HIT", "SPI", "INT"}, SB), forbid = FORBID_CASTER},
    {idx = 24, key = "MAGE_FROST",       class = "MAGE",        label = "Frost",              icon = "Interface\\Icons\\Spell_Frost_FrostBolt02",
     armor = "CLOTH", offhand = true, caster = true, weapons = setOf("SWORD_1H DAGGER STAFF WAND"),
     want = sumBits({"SP", "HASTE", "CRIT", "HIT", "INT", "SPI"}, SB), forbid = FORBID_CASTER},

    -- 25..27 Warlock
    {idx = 25, key = "WARLOCK_AFFLI",    class = "WARLOCK",     label = "Affliction",         icon = "Interface\\Icons\\Spell_Shadow_DeathCoil",
     armor = "CLOTH", offhand = true, caster = true, weapons = setOf("SWORD_1H DAGGER STAFF WAND"),
     want = sumBits({"SP", "HASTE", "CRIT", "HIT", "SPI", "INT"}, SB), forbid = FORBID_CASTER},
    {idx = 26, key = "WARLOCK_DEMO",     class = "WARLOCK",     label = "Demonology",         icon = "Interface\\Icons\\Spell_Shadow_Metamorphosis",
     armor = "CLOTH", offhand = true, caster = true, weapons = setOf("SWORD_1H DAGGER STAFF WAND"),
     want = sumBits({"SP", "HASTE", "CRIT", "HIT", "SPI", "INT"}, SB), forbid = FORBID_CASTER},
    {idx = 27, key = "WARLOCK_DESTRO",   class = "WARLOCK",     label = "Destruction",        icon = "Interface\\Icons\\Spell_Shadow_RainOfFire",
     armor = "CLOTH", offhand = true, caster = true, weapons = setOf("SWORD_1H DAGGER STAFF WAND"),
     want = sumBits({"SP", "HASTE", "CRIT", "HIT", "SPI", "INT"}, SB), forbid = FORBID_CASTER},

    -- 28..31 Druid
    {idx = 28, key = "DRUID_BALANCE",    class = "DRUID",       label = "Balance",            icon = "Interface\\Icons\\Spell_Nature_StarFall",
     armor = "LEATHER", offhand = true, relic = "IDOL", caster = true, weapons = setOf("MACE_1H DAGGER STAFF"),
     want = sumBits({"SP", "HASTE", "CRIT", "HIT", "SPI", "INT"}, SB), forbid = FORBID_CASTER},
    {idx = 29, key = "DRUID_FERAL_TANK", class = "DRUID",       label = "Feral (Tank)",       icon = "Interface\\Icons\\Ability_Racial_BearForm",
     armor = "LEATHER", relic = "IDOL", tank = true, weapons = setOf("STAFF POLEARM MACE_2H"),
     want = sumBits({"AGI", "STA", "DODGE", "DEF", "AP", "EXP", "HIT"}, SB),
     forbid = sumBits({"SP", "MP5", "PARRY", "BLOCK"}, SB)},
    {idx = 30, key = "DRUID_FERAL_DPS",  class = "DRUID",       label = "Feral (Cat)",        icon = "Interface\\Icons\\Ability_Druid_CatForm",
     armor = "LEATHER", relic = "IDOL", weapons = setOf("STAFF POLEARM MACE_2H"),
     want = sumBits({"AGI", "ARP", "CRIT", "HIT", "EXP", "STR", "AP", "HASTE"}, SB),
     forbid = sumBits({"SP", "MP5", "DEF", "PARRY", "BLOCK"}, SB)},
    {idx = 31, key = "DRUID_RESTO",      class = "DRUID",       label = "Restoration",        icon = "Interface\\Icons\\Spell_Nature_HealingTouch",
     armor = "LEATHER", offhand = true, relic = "IDOL", healer = true, weapons = setOf("MACE_1H DAGGER STAFF"),
     want = sumBits({"SP", "SPI", "HASTE", "INT", "CRIT", "MP5"}, SB), forbid = FORBID_HEALER},
}

LF.SPECS = RAW_SPECS
LF.SPEC_BY_KEY = {}
LF.SPECS_BY_CLASS = {}
for _, sp in ipairs(RAW_SPECS) do
    sp.bit = POW2[sp.idx]
    LF.SPEC_BY_KEY[sp.key] = sp
    LF.SPECS_BY_CLASS[sp.class] = LF.SPECS_BY_CLASS[sp.class] or {}
    table.insert(LF.SPECS_BY_CLASS[sp.class], sp)
end

-- Official 3.3.5a legendary weapon icons (verified in ItemDisplayInfo.dbc & MPQ)
LF.LEGENDARY_ICONS = {
    sm  = "|TInterface\\Icons\\inv_axe_113:13:13:0:-1|t",
    val = "|TInterface\\Icons\\INV_Mace_99:13:13:0:-1|t",
}

-- Per-(itemID, specKey) BiS variants where Warmane 3.3.5a endgame BiS diverges
-- between Legendary ("sm"/"val") and Non-Legendary ("no_sm"/"no_val") builds.
-- Unlisted items/specs are shared BiS in both builds.
LF.BIS_VARIANTS = {
    -- Shadowmourne (49623) itself
    [49623] = {
        WARRIOR_ARMS = "sm", WARRIOR_FURY = "sm", PALADIN_RET = "sm",
        DK_UNHOLY = "sm", DK_BLOOD_DPS = "sm",
    },
    -- Fury Warrior: SM vs No-SM off-pieces (Warmane Lordaeron sheet)
    [54578] = {WARRIOR_FURY = "sm"},    -- Apocalypse's Advance (SM build; Arms/Ret/DK use in both)
    [54580] = {WARRIOR_FURY = "sm"},    -- Umbrage Armbands (SM build; other specs use in both)
    [54577] = {WARRIOR_FURY = "no_sm"}, -- Returning Footfalls (No-SM boots paired with Cryptmaker)
    -- Non-SM 2H BiS weapons
    [50603] = {WARRIOR_FURY = "no_sm", DK_BLOOD_DPS = "no_sm"}, -- Cryptmaker
    [50730] = {WARRIOR_ARMS = "no_sm", DK_UNHOLY = "no_sm"},    -- Glorenzelg (Fury uses in both!)
    [50735] = {PALADIN_RET  = "no_sm"},                         -- Oathbinder

    -- Val'anyr, Hammer of Ancient Kings (46017) itself
    [46017] = {PRIEST_HOLY = "val", DRUID_RESTO = "val"},
    -- Non-Val'anyr healer alternatives (Holy Priest, Resto Druid)
    [50734] = {PRIEST_HOLY = "no_val", DRUID_RESTO = "no_val"}, -- Royal Scepter of Terenas II
    [50685] = {DRUID_RESTO = "no_val"},                         -- Trauma
    [50699] = {DRUID_RESTO = "no_val"},                         -- Plague Scientist's Boots (with Trauma)
}

function LF:GetBiSVariant(itemID, specKey)
    local vMap = itemID and LF.BIS_VARIANTS[itemID]
    return vMap and specKey and vMap[specKey] or nil
end

function LF:IsBiSVariantAllowed(itemID, specKey, noLegendaries)
    if not noLegendaries then return true end
    local v = self:GetBiSVariant(itemID, specKey)
    return v ~= "sm" and v ~= "val"
end

function LF:IsBisForSpec(itemID, bisMask, specDef, noLegendaries)
    if not bisMask or bisMask <= 0 or not specDef then return false end
    if not hasBit(bisMask, specDef.bit) then return false end
    return self:IsBiSVariantAllowed(itemID, specDef.key, noLegendaries)
end

function LF:HasAnyAllowedBiS(itemID, bisMask, noLegendaries)
    if not bisMask or bisMask <= 0 then return false end
    if not noLegendaries then return true end
    if not LF.BIS_VARIANTS[itemID] then return true end
    for i = 1, #LF.SPECS do
        if self:IsBisForSpec(itemID, bisMask, LF.SPECS[i], true) then
            return true
        end
    end
    return false
end

function LF:FormatBiSVariantTooltip(itemID, variant)
    if not variant then return "" end
    -- Avoid repeating "(with SM)" on Shadowmourne itself or "(with Val'anyr)" on Val'anyr itself
    if itemID == 49623 or itemID == 46017 then return "" end
    if variant == "sm" then
        return " — |cffff8000" .. DJ:F("with {1} SM", LF.LEGENDARY_ICONS.sm) .. "|r"
    elseif variant == "no_sm" then
        return " — |cffb8c4d0" .. DJ:F("no {1} SM", LF.LEGENDARY_ICONS.sm) .. "|r"
    elseif variant == "val" then
        return " — |cffff8000" .. DJ:F("with {1} Val'anyr", LF.LEGENDARY_ICONS.val) .. "|r"
    elseif variant == "no_val" then
        return " — |cffb8c4d0" .. DJ:F("no {1} Val'anyr", LF.LEGENDARY_ICONS.val) .. "|r"
    end
    return ""
end

-- Compact inline badge for item rows, search results, catalog rows & map tooltips.
-- Returns badge string (or nil if not BiS) and a boolean indicating whether a variant suffix is attached.
function LF:BiSBadgeText(itemID, bracketed)
    if not self:IsItemBiSForActiveFilter(itemID) then return nil, false end
    local db = self:Settings()
    local variant = (db.specKey and itemID ~= 49623 and itemID ~= 46017) and self:GetBiSVariant(itemID, db.specKey) or nil
    local L = DJ.L
    if variant == "sm" then
        if bracketed then
            return "|cffffd100[BiS|r " .. LF.LEGENDARY_ICONS.sm .. " |cffff8000" .. L["SM"] .. "|r|cffffd100]|r", true
        end
        return LF.LEGENDARY_ICONS.sm .. " |cffffd100BiS|r |cffff8000(" .. L["SM"] .. ")|r", true
    elseif variant == "no_sm" then
        if bracketed then
            return "|cffffd100[BiS|r |cffb8c4d0" .. L["no SM"] .. "|r|cffffd100]|r", true
        end
        return "|cffffd100BiS|r |cffb8c4d0(" .. L["no SM"] .. ")|r", true
    elseif variant == "val" then
        if bracketed then
            return "|cffffd100[BiS|r " .. LF.LEGENDARY_ICONS.val .. " |cffff8000" .. L["Val."] .. "|r|cffffd100]|r", true
        end
        return LF.LEGENDARY_ICONS.val .. " |cffffd100BiS|r |cffff8000(" .. L["Val."] .. ")|r", true
    elseif variant == "no_val" then
        if bracketed then
            return "|cffffd100[BiS|r |cffb8c4d0" .. L["no Val."] .. "|r|cffffd100]|r", true
        end
        return "|cffffd100BiS|r |cffb8c4d0(" .. L["no Val."] .. ")|r", true
    end
    return bracketed and "|cffffd100[BiS]|r" or "|cffffd100BiS|r", false
end

-- ---------------------------------------------------------------------------
-- 3. Saved Settings & Live GetItemStats Cache
-- ---------------------------------------------------------------------------
function LF:Settings()
    if type(DungeonJourneyDB) ~= "table" then DungeonJourneyDB = {} end
    if type(DungeonJourneyCharacterDB) ~= "table" then DungeonJourneyCharacterDB = {} end
    local charDB = DungeonJourneyCharacterDB
    local db = charDB.lootFilter
    if type(db) ~= "table" then
        db = {}
        charDB.lootFilter = db
        if charDB.filters and charDB.filters.classFilter then
            db.enabled = true
            db.classKey = "PLAYER"
        end
    end
    if db.enabled == nil then db.enabled = false end
    if db.mode ~= "hide" and db.mode ~= "dim" then db.mode = "hide" end
    if type(db.classKey) ~= "string" then db.classKey = "PLAYER" end
    if db.specKey ~= nil and not LF.SPEC_BY_KEY[db.specKey] then db.specKey = nil end
    if db.strictArmor == nil then db.strictArmor = true end
    if db.bisOnly == nil then db.bisOnly = false end
    if db.noLegendaries == nil then db.noLegendaries = false end
    if db.hideRecipes == nil then db.hideRecipes = false end
    if db.matchAllStats == nil then db.matchAllStats = false end
    db.minIlvl = tonumber(db.minIlvl) or 0
    if db.minIlvl < 0 then db.minIlvl = 0 end
    db.minReqLevel = math.max(0, math.min(80, math.floor(tonumber(db.minReqLevel) or 0)))
    db.maxReqLevel = math.max(0, math.min(80, math.floor(tonumber(db.maxReqLevel) or 0)))
    if db.minReqLevel > 0 and db.maxReqLevel > 0 and db.minReqLevel > db.maxReqLevel then
        db.minReqLevel, db.maxReqLevel = db.maxReqLevel, db.minReqLevel
    end
    if db.onlyMatchingDungeons == nil then db.onlyMatchingDungeons = false end
    if db.includeCatalog == nil then db.includeCatalog = true end
    if type(db.armorTypes) ~= "table" then db.armorTypes = {} end
    if type(db.slots) ~= "table" then db.slots = {} end
    if type(db.weaponTypes) ~= "table" then db.weaponTypes = {} end
    if type(db.stats) ~= "table" then db.stats = {} end
    DungeonJourneyDB.learnedStats = type(DungeonJourneyDB.learnedStats) == "table" and DungeonJourneyDB.learnedStats or {}
    -- Keep legacy checkbox synchronized (per-character)
    if charDB.filters then
        charDB.filters.classFilter = db.enabled
    end
    return db
end

function LF:Reset()
    local db = self:Settings()
    db.classKey = "PLAYER"
    db.specKey = nil
    db.strictArmor = true
    db.bisOnly = false
    db.noLegendaries = false
    db.hideRecipes = false
    db.matchAllStats = false
    db.minIlvl = 0
    db.minReqLevel = 0
    db.maxReqLevel = 0
    db.onlyMatchingDungeons = false
    wipe(db.armorTypes)
    wipe(db.slots)
    wipe(db.weaponTypes)
    wipe(db.stats)
end

-- Populate manual armor/weapon/stat checkboxes from a spec preset (optional helper button in UI)
function LF:ApplySpecToCheckboxes(specKey)
    local sp = LF.SPEC_BY_KEY[specKey]
    if not sp then return end
    local db = self:Settings()
    db.classKey = sp.class
    db.specKey = nil
    wipe(db.armorTypes)
    wipe(db.slots)
    wipe(db.weaponTypes)
    wipe(db.stats)
    if sp.armor then db.armorTypes[sp.armor] = true end
    if sp.shield then db.armorTypes.SHIELD = true end
    if sp.relic then db.armorTypes.RELIC = true end
    for wk in pairs(sp.weapons or {}) do db.weaponTypes[wk] = true end
    for _, st in ipairs(LF.STATS_ORDER) do
        if hasBit(sp.want, LF.STAT_BITS[st.key]) then
            db.stats[st.key] = true
        end
    end
    db.matchAllStats = false
end

function LF:ResolvedClass(db)
    db = db or self:Settings()
    if db.classKey == "ALL" then return nil end
    if db.classKey == "PLAYER" then
        local _, cls = UnitClass("player")
        return LF.CLASS_BY_KEY[cls] and cls or nil
    end
    return LF.CLASS_BY_KEY[db.classKey] and db.classKey or nil
end

-- ---------------------------------------------------------------------------
-- 4. Metadata & Cache-Only Live Stat Reader (Zero Warmane Uncached Queries!)
-- ---------------------------------------------------------------------------
local INVLOC_TO_SLOT = {
    INVTYPE_HEAD = "HEAD", INVTYPE_NECK = "NECK", INVTYPE_SHOULDER = "SHOULDER",
    INVTYPE_CLOAK = "CLOAK", INVTYPE_CHEST = "CHEST", INVTYPE_ROBE = "CHEST",
    INVTYPE_WRIST = "WRIST", INVTYPE_HAND = "HANDS", INVTYPE_WAIST = "WAIST",
    INVTYPE_LEGS = "LEGS", INVTYPE_FEET = "FEET", INVTYPE_FINGER = "RING",
    INVTYPE_TRINKET = "TRINKET", INVTYPE_HOLDABLE = "OFFHAND", INVTYPE_SHIELD = "OFFHAND",
    INVTYPE_RELIC = "RELIC", INVTYPE_WEAPON = "WEAPON", INVTYPE_2HWEAPON = "WEAPON",
    INVTYPE_WEAPONMAINHAND = "WEAPON", INVTYPE_WEAPONOFFHAND = "WEAPON",
    INVTYPE_RANGED = "RANGED", INVTYPE_RANGEDRIGHT = "RANGED", INVTYPE_THROWN = "RANGED",
    INVTYPE_BAG = "BAG",
}

local LIVE_STAT_SUBSTR = {
    {"STRENGTH",          SB.STR},
    {"AGILITY",           SB.AGI},
    {"STAMINA",           SB.STA},
    {"INTELLECT",         SB.INT},
    {"SPIRIT",            SB.SPI},
    {"SPELL_POWER",       SB.SP},
    {"SPELL_DAMAGE",      SB.SP},
    {"SPELL_HEALING",     SB.SP},
    {"ATTACK_POWER",      SB.AP},
    {"CRIT",              SB.CRIT},
    {"HIT",               SB.HIT},
    {"HASTE",             SB.HASTE},
    {"ARMOR_PENETRATION", SB.ARP},
    {"EXPERTISE",         SB.EXP},
    {"MANA_REGENERATION", SB.MP5},
    {"DEFENSE_SKILL",     SB.DEF},
    {"DODGE",             SB.DODGE},
    {"PARRY",             SB.PARRY},
    {"BLOCK",             SB.BLOCK},
    {"RESILIENCE",        SB.RESIL},
}

local liveStatSession = {}
function LF:GetItemStatMask(itemID, tuple)
    if not itemID or itemID <= 0 then return 0 end
    if liveStatSession[itemID] ~= nil then return liveStatSession[itemID] end

    local mask = (tuple and tuple[7]) or 0
    local learned = DungeonJourneyDB and DungeonJourneyDB.learnedStats and DungeonJourneyDB.learnedStats[itemID]
    if learned and learned > 0 then
        mask = learned
    end

    -- Check client local cache ONLY (GetItemInfo never sends a server packet!)
    local name, link = GetItemInfo(itemID)
    if name and link and type(GetItemStats) == "function" then
        local ok, stats = pcall(GetItemStats, link)
        if ok and type(stats) == "table" then
            local liveMask = mask
            for k, v in pairs(stats) do
                if type(v) == "number" and v > 0 and type(k) == "string" then
                    for _, pair in ipairs(LIVE_STAT_SUBSTR) do
                        if k:find(pair[1], 1, true) then
                            liveMask = addBit(liveMask, pair[2])
                        end
                    end
                end
            end
            mask = liveMask
            if mask > 0 and DungeonJourneyDB and DungeonJourneyDB.learnedStats then
                DungeonJourneyDB.learnedStats[itemID] = mask
            end
        end
    end

    liveStatSession[itemID] = mask
    return mask
end

function LF:HasReqLevelFilter(db)
    db = db or self:Settings()
    local lo = tonumber(db.minReqLevel) or 0
    local hi = tonumber(db.maxReqLevel) or 0
    if lo <= 0 and hi <= 0 then return false end
    if lo <= 1 and hi >= 80 then return false end
    return true
end

function LF:SetReqLevelRange(lo, hi)
    local db = self:Settings()
    lo = math.max(0, math.min(80, math.floor(tonumber(lo) or 0)))
    hi = math.max(0, math.min(80, math.floor(tonumber(hi) or 0)))
    if lo > 0 and hi > 0 and lo > hi then
        lo, hi = hi, lo
    end
    if lo <= 1 and hi >= 80 then
        lo, hi = 0, 0
    end
    db.minReqLevel = lo
    db.maxReqLevel = hi
    if self:HasReqLevelFilter(db) then
        db.enabled = true
    end
    self._cachedSearchSig = nil
    self._cachedCountsSig = nil
end

function LF:SetPlayerLevelBracket()
    local pLvl = (UnitLevel and tonumber(UnitLevel("player"))) or 80
    if pLvl >= 80 then
        self:SetReqLevelRange(80, 80)
    else
        local lo = math.max(1, pLvl - 5)
        local hi = math.min(80, pLvl + 4)
        self:SetReqLevelRange(lo, hi)
    end
end

function LF:FormatReqLevelRange(db)
    db = db or self:Settings()
    if not self:HasReqLevelFilter(db) then return nil end
    local lo = tonumber(db.minReqLevel) or 0
    local hi = tonumber(db.maxReqLevel) or 0
    if lo > 0 and hi > 0 then
        if lo == hi then return DJ:F("Lv {1}", lo) end
        return DJ:F("Lv {1}-{2}", lo, hi)
    elseif lo > 0 then
        return DJ:F("Lv {1}+", lo)
    else
        return DJ:F("Lv 1-{1}", hi)
    end
end

function LF:EstimateReqLevel(req, ilvl)
    if req and req > 0 then return req end
    if not ilvl or ilvl <= 0 then return 0 end
    if ilvl == 1 then return 1 end
    if ilvl <= 60 then return math.max(1, ilvl - 5) end
    if ilvl <= 83 then return 60 end
    if ilvl <= 114 then return math.min(70, math.max(58, math.floor(58 + (ilvl - 83) * 0.38))) end
    if ilvl <= 164 then return 70 end
    if ilvl <= 199 then return math.min(80, math.max(68, math.floor(68 + (ilvl - 138) * 0.20))) end
    return 80
end

function LF:InvalidateItemCache(itemID)
    self._cachedSearchSig = nil
    self._cachedCountsSig = nil
    if itemID then
        liveStatSession[itemID] = nil
    else
        wipe(liveStatSession)
    end
end

-- Resolve normalized item info from Data/ItemMeta335.lua + itemEntry + cache-only GetItemInfo
-- Pass an optional `out` table to avoid allocating per-item tables inside hot scan loops.
function LF:InspectItem(itemID, itemEntry, out)
    local metaTbl = DJ.Data and DJ.Data.itemMeta
    local tuple = itemID and metaTbl and metaTbl[itemID]
    local slot = (tuple and LF.SLOT_FROM_CODE[tuple[1]]) or nil
    local armor = (tuple and LF.ARMOR_FROM_CODE[tuple[2]]) or (itemEntry and itemEntry.armorKey) or nil
    local weapon = (tuple and LF.WEAPON_FROM_CODE[tuple[3]]) or (itemEntry and itemEntry.weaponKey) or nil
    local ilvl = (tuple and tuple[4]) or 0
    local req = (tuple and tuple[5]) or 0
    local clsMask = (tuple and tuple[6]) or 0
    local specMask = (tuple and tuple[8]) or 0
    local bisMask = (tuple and tuple[9]) or 0
    local flexMask = (tuple and tuple[10] and tuple[10] > 0) and tuple[10] or specMask

    if itemEntry then
        if not slot and itemEntry.equipLoc == "INVTYPE_CLOAK" then slot = "CLOAK" end
        if slot == "CLOAK" then armor = nil end
        if not slot and type(itemEntry.slot) == "string" then
            local sl = itemEntry.slot
            if sl:find("Quest", 1, true) then slot = "QUEST"
            elseif sl:find("Recipe", 1, true) or sl:find("Pattern", 1, true) or sl:find("Plans", 1, true) then slot = "RECIPE" end
        end
    end

    if itemID and itemID > 0 and GetItemInfo then
        local name, _, _, liveIlvl, liveReq, _, _, _, equipLoc = GetItemInfo(itemID)
        if name then
            if (not slot or slot == "") and equipLoc and INVLOC_TO_SLOT[equipLoc] then
                slot = INVLOC_TO_SLOT[equipLoc]
                if slot == "CLOAK" then armor = nil end
            end
            if liveIlvl and liveIlvl > 0 then ilvl = liveIlvl end
            if liveReq and liveReq > 0 then req = liveReq end
        end
    end

    local statMask = self:GetItemStatMask(itemID, tuple)
    local isRecipe = (slot == "RECIPE")
    if not isRecipe and itemEntry and type(itemEntry.name) == "string" then
        local nm = itemEntry.name
        if nm:find("^Recipe:") or nm:find("^Pattern:") or nm:find("^Plans:") or nm:find("^Formula:") or nm:find("^Schematic:") or nm:find("^Design:")
            or nm:find("^recipe:") or nm:find("^pattern:") or nm:find("^plans:") or nm:find("^formula:") or nm:find("^schematic:") or nm:find("^design:") then
            isRecipe = true
            slot = slot or "RECIPE"
        end
    end

    local effReq = self:EstimateReqLevel(req, ilvl)

    local res = out or {}
    res.hasMeta = tuple ~= nil
    res.slot = slot
    res.armor = armor
    res.weapon = weapon
    res.ilvl = ilvl
    res.req = req
    res.effReq = effReq
    res.clsMask = clsMask
    res.statMask = statMask
    res.specMask = specMask
    res.flexMask = flexMask
    res.bisMask = bisMask
    res.isRecipe = isRecipe
    return res
end

-- ---------------------------------------------------------------------------
-- 5. Core Matching Logic (Class, Spec, Armor, Slot, Weapon, Stats, iLvl, BiS)
-- ---------------------------------------------------------------------------
local function armorAllowedForClass(armor, classKey, strictArmor, itemReq, playerLevel)
    if not armor then return true end
    if armor == "SHIELD" then return LF.CLASS_CAN_SHIELD[classKey] == true end
    if armor == "LIBRAM" or armor == "IDOL" or armor == "TOTEM" or armor == "SIGIL" then
        return LF.CLASS_RELIC[classKey] == armor
    end
    local primary = LF.CLASS_PRIMARY_ARMOR[classKey]
    if not primary then return true end
    local itemRank = ARMOR_RANK[armor]
    local maxRank = ARMOR_RANK[primary]
    if not itemRank or not maxRank then return true end
    if itemRank > maxRank then return false end -- e.g. Mage can never wear Plate!

    -- Below lvl 40, Warriors/Paladins wear Mail and Hunters/Shamans wear Leather
    local effectiveTarget = primary
    local checkLvl = (itemReq and itemReq > 0) and itemReq or playerLevel or 80
    if checkLvl < 40 then
        if primary == "PLATE" and classKey ~= "DEATHKNIGHT" and armor == "MAIL" then
            effectiveTarget = "MAIL"
        elseif primary == "MAIL" and armor == "LEATHER" then
            effectiveTarget = "LEATHER"
        end
    end
    if strictArmor then
        return armor == effectiveTarget
    end
    return true -- non-strict allows lower armor tiers (e.g. Leather/Cloth BiS off-pieces)
end

local function hasAnyKey(tbl)
    return tbl and next(tbl) ~= nil
end

local scratchInfo = {}
local singleMatchCtx = {}

function LF:BuildMatchContext(db, forceEnabled, out)
    db = db or self:Settings()
    local ctx = out or {}
    ctx.db = db
    ctx.enabled = forceEnabled or (db.enabled == true)
    ctx.hasLvlRange = self:HasReqLevelFilter(db)
    local specDef = db.specKey and LF.SPEC_BY_KEY[db.specKey] or nil
    local classKey = specDef and specDef.class or self:ResolvedClass(db)
    ctx.specDef = specDef
    ctx.classKey = classKey
    ctx.classDef = classKey and LF.CLASS_BY_KEY[classKey] or nil
    ctx.classSpecs = classKey and LF.SPECS_BY_CLASS[classKey] or nil
    ctx.classWeapons = classKey and LF.CLASS_WEAPONS[classKey] or nil
    ctx.playerLevel = (db.classKey == "PLAYER" and UnitLevel and UnitLevel("player")) or 80
    ctx.anyArmor = hasAnyKey(db.armorTypes)
    ctx.anySlot = hasAnyKey(db.slots)
    ctx.anyWeapon = hasAnyKey(db.weaponTypes)
    ctx.anyStats = hasAnyKey(db.stats)
    ctx.hasGearConstraint = ctx.hasLvlRange or (specDef ~= nil) or db.bisOnly or ((db.minIlvl or 0) > 0)
        or ctx.anyArmor or ctx.anySlot or ctx.anyWeapon or ctx.anyStats
    return ctx
end

function LF:IsBisForContext(bisMask, ctx, itemID)
    if not bisMask or bisMask <= 0 then return false end
    local noLeg = ctx and ctx.db and ctx.db.noLegendaries == true
    if ctx.specDef then
        return self:IsBisForSpec(itemID, bisMask, ctx.specDef, noLeg)
    end
    if ctx.classSpecs then
        for i = 1, #ctx.classSpecs do
            if self:IsBisForSpec(itemID, bisMask, ctx.classSpecs[i], noLeg) then return true end
        end
    end
    return false
end

function LF:MatchesWithCtx(itemID, itemEntry, ctx, outInfo)
    if not ctx.enabled then return true, nil end
    local db = ctx.db
    local info = self:InspectItem(itemID, itemEntry, outInfo or scratchInfo)

    -- 1. Recipes & Quest items
    if db.hideRecipes and info.isRecipe then
        return false, info
    end
    if info.slot == "QUEST" and ctx.hasGearConstraint then
        return false, info
    end

    -- 2. Character Equipment Level Range (minReqLevel .. maxReqLevel)
    if ctx.hasLvlRange then
        if info.isRecipe or info.slot == "BAG" or info.slot == "SHIRT" or info.slot == "TABARD" then
            return false, info
        end
        local effReq = info.effReq or 0
        if effReq <= 0 then return false, info end
        if db.minReqLevel > 0 and effReq < db.minReqLevel then return false, info end
        if db.maxReqLevel > 0 and effReq > db.maxReqLevel then return false, info end
    end

    -- 2b. Min iLvl filter
    if db.minIlvl and db.minIlvl > 0 then
        if (info.ilvl or 0) < db.minIlvl then return false, info end
    end

    local classKey = ctx.classKey
    local specDef = ctx.specDef

    -- 3. Explicit class mask check (Tier tokens, class trinkets, class quests, etc.)
    if classKey then
        local cDef = ctx.classDef
        if cDef and info.clsMask and info.clsMask > 0 then
            if not hasBit(info.clsMask, cDef.bit) then return false, info end
        end
        if itemEntry and itemEntry.classes and not itemEntry.classes[classKey] then
            return false, info
        end
    end

    -- 4. BiS-only toggle (Warmane 3.3.5a Endgame Heroic BiS, with optional No-Legendaries mode)
    local noLeg = (db.noLegendaries == true)
    local isSpecBiS = specDef and self:IsBisForSpec(itemID, info.bisMask, specDef, noLeg) or false
    local isClassBiS = false
    if classKey and info.bisMask > 0 then
        if isSpecBiS then
            isClassBiS = true
        elseif ctx.classSpecs then
            for i = 1, #ctx.classSpecs do
                if self:IsBisForSpec(itemID, info.bisMask, ctx.classSpecs[i], noLeg) then isClassBiS = true; break end
            end
        end
    end
    if db.bisOnly then
        if specDef then
            if not isSpecBiS then return false, info end
        elseif classKey then
            if not isClassBiS then return false, info end
        else
            if not self:HasAnyAllowedBiS(itemID, info.bisMask, noLeg) then return false, info end
        end
    end

    -- 5. Spec or Class usability & role rules
    if specDef then
        if isSpecBiS then
            -- BiS always passes spec check (including off-tier Warmane BiS!)
        elseif info.hasMeta then
            local activeSpecMask = db.strictArmor and info.specMask or info.flexMask
            if not hasBit(activeSpecMask, specDef.bit) then
                return false, info
            end
        else
            if info.weapon and not specDef.weapons[info.weapon] then return false, info end
            if info.armor and not armorAllowedForClass(info.armor, classKey, db.strictArmor, info.req, ctx.playerLevel) then
                return false, info
            end
        end
    elseif classKey then
        if not isClassBiS then
            if info.weapon then
                local cw = ctx.classWeapons
                if cw and not cw[info.weapon] then return false, info end
            end
            if info.slot == "RANGED" and not info.weapon then
                if classKey == "PALADIN" or classKey == "DEATHKNIGHT" or classKey == "SHAMAN" or classKey == "DRUID" then
                    return false, info
                end
            end
            if info.armor then
                if not armorAllowedForClass(info.armor, classKey, db.strictArmor, info.req, ctx.playerLevel) then
                    return false, info
                end
            end
            if info.statMask > 0 then
                if (classKey == "WARRIOR" or classKey == "ROGUE" or classKey == "DEATHKNIGHT") then
                    if hasBit(info.statMask, SB.SP) or hasBit(info.statMask, SB.INT) or hasBit(info.statMask, SB.MP5) then
                        return false, info
                    end
                elseif (classKey == "PRIEST" or classKey == "MAGE" or classKey == "WARLOCK") then
                    if hasBit(info.statMask, SB.STR) or hasBit(info.statMask, SB.AGI) or hasBit(info.statMask, SB.AP)
                        or hasBit(info.statMask, SB.ARP) or hasBit(info.statMask, SB.EXP) or hasBit(info.statMask, SB.DEF)
                        or hasBit(info.statMask, SB.DODGE) or hasBit(info.statMask, SB.PARRY) or hasBit(info.statMask, SB.BLOCK) then
                        return false, info
                    end
                end
            end
        end
    end

    -- 6. Manual Armor / Slot / Weapon category checkboxes
    local anyArmor  = ctx.anyArmor
    local anySlot   = ctx.anySlot
    local anyWeapon = ctx.anyWeapon

    if anyArmor or anySlot or anyWeapon then
        if anySlot then
            local slotPass = (info.slot and db.slots[info.slot]) or (anyWeapon and info.weapon and db.weaponTypes[info.weapon])
            if not slotPass then return false, info end
        end

        if info.weapon then
            if anyWeapon then
                if not db.weaponTypes[info.weapon] then return false, info end
            elseif anyArmor and not (anySlot and info.slot and db.slots[info.slot]) then
                return false, info
            end
        else
            if anyWeapon and not anyArmor and not anySlot then
                return false, info
            end
            if anyArmor then
                local aKey = info.armor
                if aKey == "LIBRAM" or aKey == "IDOL" or aKey == "TOTEM" or aKey == "SIGIL" then
                    aKey = "RELIC"
                end
                if aKey and not db.armorTypes[aKey] then
                    return false, info
                end
            end
        end
    end

    -- 7. Manual Stat checkboxes (AND / OR)
    if ctx.anyStats then
        if info.statMask == 0 then
            return false, info
        end
        local foundAny = false
        for stKey, on in pairs(db.stats) do
            if on and LF.STAT_BITS[stKey] then
                local has = hasBit(info.statMask, LF.STAT_BITS[stKey])
                if has then
                    foundAny = true
                    if not db.matchAllStats then break end
                elseif db.matchAllStats then
                    return false, info
                end
            end
        end
        if not foundAny then return false, info end
    end

    return true, info
end

function LF:Matches(itemID, itemEntry)
    local db = self:Settings()
    if not db.enabled then return true end
    local ctx = self:BuildMatchContext(db, false, singleMatchCtx)
    local ok = self:MatchesWithCtx(itemID, itemEntry, ctx, scratchInfo)
    return ok
end

-- Check if item is BiS for the currently selected Spec (or any spec of the selected Class)
function LF:IsItemBiSForActiveFilter(itemID)
    if not itemID or itemID <= 0 then return false end
    local tuple = DJ.Data and DJ.Data.itemMeta and DJ.Data.itemMeta[itemID]
    local bisMask = tuple and tuple[9] or 0
    if bisMask <= 0 then return false end
    local db = self:Settings()
    local noLeg = (db.noLegendaries == true)
    if db.specKey and LF.SPEC_BY_KEY[db.specKey] then
        return self:IsBisForSpec(itemID, bisMask, LF.SPEC_BY_KEY[db.specKey], noLeg)
    end
    local classKey = self:ResolvedClass(db)
    if classKey then
        for _, sp in ipairs(LF.SPECS_BY_CLASS[classKey] or {}) do
            if self:IsBisForSpec(itemID, bisMask, sp, noLeg) then return true end
        end
    end
    return false
end

-- Human-readable localized tooltip extras (iLvl, offline stats when uncached, BiS specs)
function LF:TooltipExtras(itemID)
    if not itemID or itemID <= 0 then return nil end
    local tuple = DJ.Data and DJ.Data.itemMeta and DJ.Data.itemMeta[itemID]
    if not tuple then return nil end
    local L = DJ.L
    local out = {}

    local ilvl = tuple[4] or 0
    local cachedName = GetItemInfo(itemID)
    if not cachedName and ilvl > 0 then
        out.ilvlLine = DJ:F("Item Level {1}", ilvl)
    end

    local statMask = self:GetItemStatMask(itemID, tuple)
    if not cachedName and statMask > 0 then
        local names = {}
        for _, st in ipairs(LF.STATS_ORDER) do
            if hasBit(statMask, LF.STAT_BITS[st.key]) then
                names[#names + 1] = L[st.label]
            end
        end
        if #names > 0 then
            out.statsLine = table.concat(names, ", ")
        end
    end

    local bisMask = tuple[9] or 0
    if bisMask > 0 then
        local db = self:Settings()
        local noLeg = (db.noLegendaries == true)
        local focusClass = self:ResolvedClass(db)
        local specs = {}
        for _, sp in ipairs(LF.SPECS) do
            if self:IsBisForSpec(itemID, bisMask, sp, noLeg) then
                if not focusClass or sp.class == focusClass then
                    local cDef = LF.CLASS_BY_KEY[sp.class]
                    local varTag = self:FormatBiSVariantTooltip(itemID, self:GetBiSVariant(itemID, sp.key))
                    specs[#specs + 1] = (cDef and cDef.color or "") .. L[cDef and cDef.label or sp.class] .. "|r (" .. L[sp.label] .. varTag .. ")"
                end
            end
        end
        if #specs > 0 then
            if #specs <= 6 then
                out.bisLine = "|cffffd100BiS:|r " .. table.concat(specs, ", ")
            else
                local shown = {}
                for i = 1, 6 do shown[i] = specs[i] end
                out.bisLine = "|cffffd100BiS:|r " .. table.concat(shown, ", ") .. " |cffc0a868(+" .. (#specs - 6) .. ")|r"
            end
        end
    end
    return out
end

-- Short summary badge for the "Loot Filter" button
function LF:ButtonSummary()
    local L = DJ.L
    local db = self:Settings()
    if not db.enabled then
        return L["Loot Filter"]
    end
    local parts = {}
    if db.specKey and LF.SPEC_BY_KEY[db.specKey] then
        local sp = LF.SPEC_BY_KEY[db.specKey]
        local cDef = LF.CLASS_BY_KEY[sp.class]
        parts[#parts + 1] = (cDef and cDef.color or "") .. L[sp.label] .. "|r"
    else
        local cls = self:ResolvedClass(db)
        if cls and LF.CLASS_BY_KEY[cls] then
            local cDef = LF.CLASS_BY_KEY[cls]
            parts[#parts + 1] = cDef.color .. L[cDef.label] .. "|r"
        end
    end
    local lvlTag = self:FormatReqLevelRange(db)
    if lvlTag then
        parts[#parts + 1] = "|cffffd85c(" .. lvlTag .. ")|r"
    end
    local extra = 0
    for _ in pairs(db.armorTypes) do extra = extra + 1 end
    for _ in pairs(db.slots) do extra = extra + 1 end
    for _ in pairs(db.weaponTypes) do extra = extra + 1 end
    for _ in pairs(db.stats) do extra = extra + 1 end
    if db.bisOnly then extra = extra + 1 end
    if db.noLegendaries then extra = extra + 1 end
    if db.minIlvl > 0 then extra = extra + 1 end
    if db.onlyMatchingDungeons then extra = extra + 1 end
    if extra > 0 then parts[#parts + 1] = "+" .. extra end
    if #parts == 0 then return "|cff40ff40" .. L["Loot Filter"] .. "|r" end
    return L["Filter"] .. ": " .. table.concat(parts, " ")
end

-- ---------------------------------------------------------------------------
-- 6. Warmane-Safe Throttled Cache Warmer (3 items/sec, user-triggered ONLY!)
-- ---------------------------------------------------------------------------
LF.warmer = {running = false, queue = {}, total = 0, done = 0, ticker = nil}

function LF:StopWarmer()
    if self.warmer.ticker then
        self.warmer.ticker:Cancel()
        self.warmer.ticker = nil
    end
    self.warmer.running = false
end

function LF:UncachedItemsForDungeon(dungeonKey)
    local out, seen = {}, {}
    local comp = dungeonKey and DJ.Data and DJ.Data.companion and DJ.Data.companion[dungeonKey]
    if not comp or not comp.bosses then return out end
    for _, boss in ipairs(comp.bosses) do
        for _, list in pairs(boss.lootByMode or {}) do
            for _, it in ipairs(list) do
                local id = it.itemID
                if id and id > 0 and not seen[id] then
                    seen[id] = true
                    if not (GetItemInfo and GetItemInfo(id)) and not (DJ.Compat.IsQueryFailed and DJ.Compat.IsQueryFailed(id)) then
                        out[#out + 1] = id
                    end
                end
            end
        end
    end
    return out
end

function LF:StartDungeonWarmer(dungeonKey, onProgress)
    self:StopWarmer()
    local queue = self:UncachedItemsForDungeon(dungeonKey)
    if #queue == 0 then
        if onProgress then onProgress(0, 0, true) end
        return 0
    end
    self.warmer.running = true
    self.warmer.queue = queue
    self.warmer.total = #queue
    self.warmer.done = 0
    -- Safe 0.36s interval (~2.8 items/sec) routed through the unified Compat.QueueQuery throttle
    self.warmer.ticker = DJ.Timer.NewTicker(0.36, function()
        if not self.warmer.running or #self.warmer.queue == 0 then
            self:StopWarmer()
            self:InvalidateItemCache()
            if onProgress then onProgress(self.warmer.total, self.warmer.total, true) end
            DJ:ScheduleRefresh(0.1)
            return
        end
        local nextID = table.remove(self.warmer.queue, 1)
        self.warmer.done = self.warmer.done + 1
        DJ.Compat.QueueQuery(nextID, function()
            self:InvalidateItemCache(nextID)
            self:GetItemStatMask(nextID, DJ.Data.itemMeta and DJ.Data.itemMeta[nextID])
        end, false)
        if onProgress then
            onProgress(self.warmer.done, self.warmer.total, #self.warmer.queue == 0)
        end
        if #self.warmer.queue == 0 then
            DJ.Timer.After(0.6, function()
                self:StopWarmer()
                self:InvalidateItemCache()
                if onProgress then onProgress(self.warmer.total, self.warmer.total, true) end
                DJ:ScheduleRefresh(0.05)
            end)
        end
    end)
    return #queue
end

-- ---------------------------------------------------------------------------
-- 7. Global Matching-Loot Search Across All Visible Dungeons & Raids
-- ---------------------------------------------------------------------------
local function sortedKeysStr(tbl)
    if not tbl then return "" end
    local ks = {}
    for k, v in pairs(tbl) do
        if v then ks[#ks + 1] = tostring(k) end
    end
    table.sort(ks)
    return table.concat(ks, ",")
end

function LF:FilterSignature(searchText, maxResults)
    local db = self:Settings()
    local cf = DJ.db and DJ.db.filters or {}
    local faction = DJ.Engine and DJ.Engine.Faction and DJ.Engine:Faction() or ""
    local resolvedCls = self:ResolvedClass(db) or "ALL"
    local pLvl = (db.classKey == "PLAYER" and UnitLevel and UnitLevel("player")) or 80
    return table.concat({
        tostring(resolvedCls),
        tostring(db.specKey or ""),
        tostring(db.strictArmor),
        tostring(db.bisOnly),
        tostring(db.noLegendaries),
        tostring(db.hideRecipes),
        tostring(db.minIlvl or 0),
        tostring(db.minReqLevel or 0),
        tostring(db.maxReqLevel or 0),
        tostring(db.onlyMatchingDungeons),
        tostring(db.includeCatalog),
        tostring(db.matchAllStats),
        sortedKeysStr(db.armorTypes),
        sortedKeysStr(db.slots),
        sortedKeysStr(db.weaponTypes),
        sortedKeysStr(db.stats),
        tostring(cf.expansion or "all"),
        tostring(cf.instanceKind or "all"),
        tostring(cf.onlyFavourites),
        tostring(cf.hideCompleted),
        tostring(cf.hideOutOfLevelRange),
        sortedKeysStr(DJ.db and DJ.db.favourites),
        tostring(DJ.UI and DJ.UI.homeQuery or ""),
        tostring(DJ.activeLanguage or ""),
        tostring(faction),
        tostring(pLvl),
        tostring(searchText or ""),
        tostring(maxResults or 1500),
    }, "|")
end

function LF:ItemCoreSignature()
    local db = self:Settings()
    local faction = DJ.Engine and DJ.Engine.Faction and DJ.Engine:Faction() or ""
    local resolvedCls = self:ResolvedClass(db) or "ALL"
    local pLvl = (db.classKey == "PLAYER" and UnitLevel and UnitLevel("player")) or 80
    return table.concat({
        tostring(resolvedCls),
        tostring(db.specKey or ""),
        tostring(db.strictArmor),
        tostring(db.bisOnly),
        tostring(db.noLegendaries),
        tostring(db.hideRecipes),
        tostring(db.minIlvl or 0),
        tostring(db.minReqLevel or 0),
        tostring(db.maxReqLevel or 0),
        tostring(db.matchAllStats),
        sortedKeysStr(db.armorTypes),
        sortedKeysStr(db.slots),
        sortedKeysStr(db.weaponTypes),
        sortedKeysStr(db.stats),
        tostring(faction),
        tostring(pLvl),
    }, "|")
end

-- One rule for "which loot list does this boss show on this difficulty tab", shared by the
-- boss pane (UI:BossEntry) and the per-difficulty match counts, so the badges always agree with the tabs.
local NORMAL_MODES = {normal = true, ["10N"] = true, ["25N"] = true}
function LF.ResolveBossLoot(boss, mode)
    if not boss then return nil end
    local loot = (boss.lootByMode and boss.lootByMode[mode]) or boss.loot
    if boss.heroicOnly and NORMAL_MODES[mode] and (not loot or #loot == 0) then return nil end
    if (not loot or #loot == 0) and boss.lootByMode and boss.lootByMode.normal and not boss.heroicOnly then
        loot = boss.lootByMode.normal
    end
    if not loot or #loot == 0 then return nil end
    return loot
end

function LF:DungeonMatchCounts()
    local sig = self:ItemCoreSignature()
    if self._cachedCountsSig == sig and self._cachedDungeonCounts then
        return self._cachedDungeonCounts, self._cachedDungeonModeCounts
    end
    local counts, modeCounts = {}, {}
    local faction = DJ.Engine and DJ.Engine.Faction and DJ.Engine:Faction()
    local db = self:Settings()
    local ctx = self:BuildMatchContext(db, true)
    local compMap = DJ.Data.companion
    for _, dKey in ipairs(DJ.Data:GetDungeonOrder()) do
        local verdict = {}
        local d = DJ.Data:GetDungeon(dKey)
        local comp = compMap and compMap[dKey]
        local n, perMode = 0, {}
        if d and comp and comp.bosses then
            local seen = {}
            for _, mode in ipairs(d.modes or {"normal"}) do
                local seenMode, m = {}, 0
                for _, boss in ipairs(comp.bosses) do
                    local list = LF.ResolveBossLoot(boss, mode)
                    if list then
                        for i = 1, #list do
                            local item = list[i]
                            local id = item.itemID
                            if id and id > 0 and not seenMode[id] then
                                if not (item.faction and faction and item.faction ~= faction) then
                                    local ok = verdict[id]
                                    if ok == nil then
                                        ok = self:MatchesWithCtx(id, item, ctx, scratchInfo) and true or false
                                        verdict[id] = ok
                                    end
                                    if ok then
                                        seenMode[id] = true
                                        m = m + 1
                                        if not seen[id] then
                                            seen[id] = true
                                            n = n + 1
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                perMode[mode] = m
            end
        end
        counts[dKey] = n
        modeCounts[dKey] = perMode
    end
    self._cachedCountsSig = sig
    self._cachedDungeonCounts = counts
    self._cachedDungeonModeCounts = modeCounts
    return counts, modeCounts
end

function LF:GetDungeonMatchCount(dKey)
    if not dKey then return 0 end
    local counts = self:DungeonMatchCounts()
    return counts[dKey] or 0
end

-- Matching items per difficulty, in the dungeon's own mode order: { {mode = "normal", count = 0}, ... }
function LF:GetDungeonModeMatchCounts(dKey)
    local out = {}
    local d = dKey and DJ.Data:GetDungeon(dKey)
    if not d then return out end
    local _, modeCounts = self:DungeonMatchCounts()
    local perMode = modeCounts and modeCounts[dKey] or {}
    for _, mode in ipairs(d.modes or {"normal"}) do
        out[#out + 1] = {mode = mode, count = perMode[mode] or 0}
    end
    return out
end

local catalogItemScratch = {}

function LF:CollectMatchingLoot(searchText, maxResults)
    maxResults = maxResults or 1500
    local q = DJ:Lower(searchText or ""):gsub("^%s+", ""):gsub("%s+$", "")
    local sig = self:FilterSignature(q, maxResults)
    if self._cachedSearchSig == sig and self._cachedSearchResults then
        return self._cachedSearchResults, self._cachedSearchCapped, self._cachedTopDungeons or {}
    end
    local results = {}
    local perDungeon = {}
    local seenGlobal = {}
    local faction = DJ.Engine and DJ.Engine.Faction and DJ.Engine:Faction()
    local db = self:Settings()
    local cf = DJ.db and DJ.db.filters or {}
    local ctx = self:BuildMatchContext(db, true)
    local compMap = DJ.Data.companion
    local ruItems = DJ.ruItems
    local hasQuery = (q ~= "")

    for _, dKey in ipairs(DJ.Data:GetDungeonOrder()) do
        if DJ.UI:IsDungeonVisible(dKey, true) then
            local d = DJ.Data:GetDungeon(dKey)
            local comp = compMap and compMap[dKey]
            if d and comp and comp.bosses then
                local modes = d.modes or {"normal"}
                local seenInDungeon = {}
                for _, mode in ipairs(modes) do
                    for _, boss in ipairs(comp.bosses) do
                        local list = (boss.lootByMode and boss.lootByMode[mode]) or (mode == "normal" and boss.loot)
                        if list then
                            for i = 1, #list do
                                local item = list[i]
                                local id = item.itemID
                                if id and id > 0 and not seenInDungeon[id] then
                                    if not (item.faction and faction and item.faction ~= faction) then
                                        local matched, info = self:MatchesWithCtx(id, item, ctx, scratchInfo)
                                        if matched then
                                            local dispName = DJ:ItemName(id, item.name)
                                            local nameMatch = (not hasQuery)
                                                or DJ:Lower(dispName):find(q, 1, true)
                                                or (item.name and item.name ~= dispName and DJ:Lower(item.name):find(q, 1, true))
                                                or (ruItems and ruItems[id] and ruItems[id] ~= dispName and DJ:Lower(ruItems[id]):find(q, 1, true))
                                            if nameMatch then
                                                seenInDungeon[id] = true
                                                seenGlobal[id] = true
                                                local entry = perDungeon[dKey]
                                                if not entry then
                                                    entry = {key = dKey, name = d.name, minLevel = d.minLevel or 0, maxLevel = d.maxLevel or 0, count = 0, mode = mode}
                                                    perDungeon[dKey] = entry
                                                end
                                                entry.count = entry.count + 1
                                                results[#results + 1] = {
                                                    itemID = id,
                                                    item = item,
                                                    displayName = dispName,
                                                    quality = item.quality or 3,
                                                    ilvl = info.ilvl or 0,
                                                    req = info.effReq or 0,
                                                    slotText = item.slot or "",
                                                    dungeonKey = dKey,
                                                    dungeonName = d.name,
                                                    bossName = boss.name,
                                                    mode = mode,
                                                    isBiS = self:IsBisForContext(info.bisMask, ctx, id),
                                                }
                                                if #results >= maxResults then
                                                    local topList = {}
                                                    for _, e in pairs(perDungeon) do topList[#topList + 1] = e end
                                                    table.sort(topList, function(a, b)
                                                        if a.count ~= b.count then return a.count > b.count end
                                                        return a.minLevel < b.minLevel
                                                    end)
                                                    self._cachedSearchSig = sig
                                                    self._cachedSearchResults = results
                                                    self._cachedSearchCapped = true
                                                    self._cachedTopDungeons = topList
                                                    return results, true, topList
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    -- Also scan standalone Catalog (Reputations, PvP, Tier/Emblem Sets, Professions, Collections, World Events)
    -- when "+ Catalog" is enabled and user is not filtering strictly to 5-Player Dungeons or Raids (unless BiS-only is active)
    local wantCatalog = (db.includeCatalog ~= false) and DJ.Catalog and DJ.Catalog.categories
        and ((cf.instanceKind or "all") == "all" or db.bisOnly)
    if wantCatalog then
        local expFilter = cf.expansion or "all"
        local pFacCode = (faction == "Alliance") and "A" or ((faction == "Horde") and "H" or nil)
        local capped = false
        for _, cat in ipairs(DJ.Catalog.categories) do
            if capped then break end
            for _, entry in ipairs(cat.entries or {}) do
                if capped then break end
                local expOk = (expFilter == "all") or (entry.exp == "all") or (entry.exp == expFilter)
                if expOk then
                    local entryNameMatch = hasQuery and (
                        DJ:Lower(entry.n):find(q, 1, true)
                        or DJ:Lower(DJ:CatalogText(entry.n)):find(q, 1, true)
                    ) or false
                    for pi, page in ipairs(entry.pages or {}) do
                        if capped then break end
                        local facOk = (not page.f or page.f == "") or (not pFacCode) or (page.f == pFacCode)
                        if facOk then
                            local rows = page.items
                            if rows then
                                for ri = 1, #rows do
                                    local row = rows[ri]
                                    local id = row[1]
                                    if type(id) == "number" and id > 0 and not seenGlobal[id] then
                                        catalogItemScratch.itemID = id
                                        catalogItemScratch.name = row[3]
                                        local matched, info = self:MatchesWithCtx(id, catalogItemScratch, ctx, scratchInfo)
                                        if matched then
                                            local dispName = DJ:ItemName(id, row[3])
                                            local nameMatch = (not hasQuery) or entryNameMatch
                                                or DJ:Lower(dispName):find(q, 1, true)
                                                or (row[3] and row[3] ~= dispName and DJ:Lower(row[3]):find(q, 1, true))
                                                or (ruItems and ruItems[id] and ruItems[id] ~= dispName and DJ:Lower(ruItems[id]):find(q, 1, true))
                                            if nameMatch then
                                                seenGlobal[id] = true
                                                local itemObj = {
                                                    itemID = id,
                                                    quality = row[2] or 3,
                                                    name = row[3],
                                                    note = row[4],
                                                    catalogSource = entry.n .. " — " .. page.l,
                                                }
                                                results[#results + 1] = {
                                                    itemID = id,
                                                    item = itemObj,
                                                    displayName = dispName,
                                                    quality = row[2] or 3,
                                                    ilvl = info.ilvl or 0,
                                                    req = info.effReq or 0,
                                                    slotText = "",
                                                    isCatalog = true,
                                                    catKey = cat.key,
                                                    catName = cat.n,
                                                    entryId = entry.id,
                                                    entryName = entry.n,
                                                    pageIdx = pi,
                                                    pageLabel = page.l,
                                                    note = row[4] or "",
                                                    isBiS = self:IsBisForContext(info.bisMask, ctx, id),
                                                }
                                                if #results >= maxResults then
                                                    capped = true
                                                    break
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    table.sort(results, function(a, b)
        if a.isBiS ~= b.isBiS then return a.isBiS end
        if a.ilvl ~= b.ilvl then return a.ilvl > b.ilvl end
        if a.quality ~= b.quality then return a.quality > b.quality end
        return a.displayName < b.displayName
    end)
    local topList = {}
    for _, e in pairs(perDungeon) do topList[#topList + 1] = e end
    table.sort(topList, function(a, b)
        if a.count ~= b.count then return a.count > b.count end
        return a.minLevel < b.minLevel
    end)
    local isCapped = (#results >= maxResults)
    self._cachedSearchSig = sig
    self._cachedSearchResults = results
    self._cachedSearchCapped = isCapped
    self._cachedTopDungeons = topList
    return results, isCapped, topList
end
