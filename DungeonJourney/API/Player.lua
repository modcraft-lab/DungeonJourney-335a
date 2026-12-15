local _, DJ = ...
DJ.API = DJ.API or {}
DJ.API.Player = {}
local P = DJ.API.Player
local L = DJ.L

function P:GetLevel() return UnitLevel and UnitLevel("player") or 0 end
function P:GetFaction() return UnitFactionGroup and (UnitFactionGroup("player") or "Unknown") or "Unknown" end
function P:GetCharacterKey()
    local guid = UnitGUID and UnitGUID("player")
    if guid and guid ~= "" then return guid end
    local name = UnitName and UnitName("player") or "Unknown"
    local realm = GetRealmName and GetRealmName() or "Unknown"
    return realm .. "-" .. name
end

-- WotLK 3.3.5a skill-line API returns localized profession names (enUS + ruRU + deDE/frFR/esES).
local professionNames = {
    -- Blacksmithing (164)
    ["Blacksmithing"] = 164, ["Кузнечное дело"] = 164, ["Schmiedekunst"] = 164, ["Forge"] = 164, ["Herrería"] = 164,
    -- Leatherworking (165)
    ["Leatherworking"] = 165, ["Кожевничество"] = 165, ["Lederverarbeitung"] = 165, ["Travail du cuir"] = 165, ["Peletería"] = 165,
    -- Alchemy (171)
    ["Alchemy"] = 171, ["Алхимия"] = 171, ["Alchimie"] = 171, ["Alquimia"] = 171,
    -- Herbalism (182)
    ["Herbalism"] = 182, ["Травничество"] = 182, ["Kräuterkunde"] = 182, ["Herboristerie"] = 182, ["Herboristería"] = 182,
    -- Cooking (185)
    ["Cooking"] = 185, ["Кулинария"] = 185, ["Kochkunst"] = 185, ["Cuisine"] = 185, ["Cocina"] = 185,
    -- Mining (186)
    ["Mining"] = 186, ["Горное дело"] = 186, ["Bergbau"] = 186, ["Minage"] = 186, ["Minería"] = 186,
    -- Tailoring (197)
    ["Tailoring"] = 197, ["Портняжное дело"] = 197, ["Schneiderei"] = 197, ["Couture"] = 197, ["Sastrería"] = 197,
    -- Engineering (202)
    ["Engineering"] = 202, ["Инженерное дело"] = 202, ["Ingenieurskunst"] = 202, ["Ingénierie"] = 202, ["Ingeniería"] = 202,
    -- Enchanting (333)
    ["Enchanting"] = 333, ["Наложение чар"] = 333, ["Verzauberkunst"] = 333, ["Enchantement"] = 333, ["Encantamiento"] = 333,
    -- Fishing (356)
    ["Fishing"] = 356, ["Рыбная ловля"] = 356, ["Angeln"] = 356, ["Pêche"] = 356, ["Pesca"] = 356,
    -- Skinning (393)
    ["Skinning"] = 393, ["Снятие шкур"] = 393, ["Kürschnerei"] = 393, ["Dépeçage"] = 393, ["Desuello"] = 393,
    -- Jewelcrafting (755)
    ["Jewelcrafting"] = 755, ["Ювелирное дело"] = 755, ["Juwelenschleifen"] = 755, ["Joaillerie"] = 755, ["Joyería"] = 755,
    -- Inscription (773)
    ["Inscription"] = 773, ["Начертание"] = 773, ["Inschriftenkunde"] = 773, ["Calligraphie"] = 773, ["Inscripción"] = 773,
    -- First Aid (129)
    ["First Aid"] = 129, ["Первая помощь"] = 129, ["Erste Hilfe"] = 129, ["Secourisme"] = 129, ["Primeros auxilios"] = 129,
}

function P:GetProfessionRank(skillID)
    if type(GetNumSkillLines) ~= "function" or type(GetSkillLineInfo) ~= "function" then return nil end
    local collapsed = false
    for index = 1, GetNumSkillLines() do
        local name, header, expanded, rank = GetSkillLineInfo(index)
        if header and not expanded then collapsed = true end
        if not header and professionNames[name] == skillID then return rank end
    end
    if collapsed then return nil end
    return 0
end

function P:QuestRestrictionState(q)
    if q.profession then
        local rank = self:GetProfessionRank(q.profession.id)
        if rank == nil then return nil, L["Profession status unavailable"] end
        if rank == 0 or rank < q.profession.rank then
            return false, DJ:F("Requires profession skill {1}", q.profession.rank)
        end
    end
    for _, spell in ipairs({q.requiredSpell or false, q.requiredSpecialization or false}) do
        if spell and type(spell) == "number" and spell > 0 then
            local known = IsSpellKnown or IsPlayerSpell
            if type(known) == "function" and not known(spell) then
                return false, L["Requires profession specialization"]
            end
        end
    end
    for _, field in ipairs({"minReputation", "maxReputation"}) do
        local requirement = q[field]
        if requirement and requirement.id then
            if type(GetFactionInfoByID) ~= "function" then return nil, L["Reputation status unavailable"] end
            local ok, _, _, standingID, _, _, barValue = pcall(GetFactionInfoByID, requirement.id)
            if not ok or type(standingID) ~= "number" then return nil, L["Reputation status unavailable"] end
            -- Quest data stores raw rep points (0=Neutral, 3000=Friendly, 9000=Honored, 21000=Revered, 42000=Exalted);
            -- only treat strictly positive 1..8 as standingIDs, NEVER 0 (which means Neutral = 0 raw rep / standing >= 4)!
            local current = (requirement.value >= 1 and requirement.value <= 8) and standingID or (tonumber(barValue) or 0)
            if field == "minReputation" and current < requirement.value then return false, L["Reputation too low"] end
            if field == "maxReputation" and current >= requirement.value then return false, L["Reputation limit reached"] end
        end
    end
    return true
end
