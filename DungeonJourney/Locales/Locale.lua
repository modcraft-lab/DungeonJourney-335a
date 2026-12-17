local _, DJ = ...
-- Localization core (enUS + full ruRU support for WotLK 3.3.5a).

DJ.locales = {}
DJ.localeOrder = {}
DJ.LOCALE_ALIASES = {enGB = "enUS", esMX = "esES"}

function DJ:RegisterLocale(code, nativeName, script)
    local entry = self.locales[code]
    if not entry then
        entry = {code = code, strings = {}}
        self.locales[code] = entry
        self.localeOrder[#self.localeOrder + 1] = code
    end
    entry.name = nativeName or entry.name or code
    entry.script = script or entry.script or "latin"
    return entry
end

function DJ:AddStrings(code, strings)
    local entry = self.locales[code] or self:RegisterLocale(code)
    for key, value in pairs(strings) do
        entry.strings[key] = value
    end
end

DJ:RegisterLocale("enUS", "English", "latin")

local activeStrings
DJ.activeLanguage = "enUS"
DJ.L = setmetatable({}, {__index = function(_, key)
    local value = activeStrings and activeStrings[key]
    if value == nil or value == "" then return key end
    return value
end})

function DJ:F(key, ...)
    local text = self.L[key]
    local n = select("#", ...)
    if n == 0 then return text end
    local args = {...}
    return (text:gsub("{(%d+)}", function(i)
        local v = args[tonumber(i)]
        if v == nil then return "{" .. i .. "}" end
        return tostring(v)
    end))
end

function DJ:Tr(text)
    if type(text) ~= "string" or text == "" or not activeStrings then return text end
    local value = activeStrings[text]
    if value and value ~= "" then return value end
    local npc, zone = text:match("^Accept from (.-) in (.+)%.$")
    if npc then return self:F("Accept from {1} in {2}.", self:Tr(npc), self:Tr(zone)) end
    local item = text:match("^Obtain ([^%.]+)$")
    if item then return self:F("Obtain {1}", self:Tr(item)) end
    local qrew = text:match("^Quest Reward:%s*(.+)$")
    if qrew then return self:F("Quest Reward: {1}", self:Tr(qrew)) end
    local tierNum = text:match("^Tier (%d+) Token$")
    if tierNum then return self:F("Tier {1} Token", tierNum) end
    local head, inner = text:match("^(.-)%s*%(([^%(%)]+)%)$")
    if head and head ~= "" and inner and inner ~= "" then
        local tHead = self:Tr(head)
        local tInner = self:Tr(inner)
        if tHead ~= head or tInner ~= inner then
            return tHead .. " (" .. tInner .. ")"
        end
    end
    if text:find(" / ", 1, true) then
        local parts = {}
        for part in (text .. " / "):gmatch("(.-) / ") do
            local translated = activeStrings[part]
            parts[#parts + 1] = (translated and translated ~= "") and translated or part
        end
        return table.concat(parts, " / ")
    end
    if text:find(", ", 1, true) then
        local parts = {}
        local changed = false
        for part in (text .. ", "):gmatch("(.-), ") do
            local translated = activeStrings[part]
            if translated and translated ~= "" then changed = true; parts[#parts + 1] = translated
            else parts[#parts + 1] = part end
        end
        if changed then return table.concat(parts, ", ") end
    end
    return text
end

-- Zero-closure UTF-8 Cyrillic + ASCII case-folding for WoW 3.3.5a Lua 5.1 (~6x faster than callback gsub)
local CYR_UPPER_TO_LOWER = {
    ["\208\129"] = "\209\145", -- Ё -> ё
    ["\208\132"] = "\209\148", -- Є -> є
    ["\208\134"] = "\209\150", -- І -> і
    ["\208\135"] = "\209\151", -- Ї -> ї
}
for b = 144, 159 do
    CYR_UPPER_TO_LOWER[string.char(208, b)] = string.char(208, b + 32)
end
for b = 160, 175 do
    CYR_UPPER_TO_LOWER[string.char(208, b)] = string.char(209, b - 32)
end

function DJ:Lower(s)
    if type(s) ~= "string" or s == "" then return "" end
    local res = s:lower()
    if res:find("\208", 1, true) then
        res = res:gsub("\208[\129\132\134\135\144-\175]", CYR_UPPER_TO_LOWER)
    end
    return res
end

function DJ:QuestTitle(id)
    if self.activeLanguage == "ruRU" and self.ruQuests and self.ruQuests[id] and self.ruQuests[id][1] then
        return self.ruQuests[id][1]
    end
    return nil
end

function DJ:QuestObjective(id)
    if self.activeLanguage == "ruRU" and self.ruQuests and self.ruQuests[id] and self.ruQuests[id][2] then
        return self.ruQuests[id][2]
    end
    return nil
end

function DJ:ItemName(id, fallback)
    local clientCode = GetLocale and GetLocale() or "enUS"
    clientCode = self.LOCALE_ALIASES[clientCode] or clientCode
    if id and id > 0 and GetItemInfo and clientCode == self.activeLanguage then
        local cachedName = GetItemInfo(id)
        if cachedName and cachedName ~= "" then return cachedName end
    end
    if id and self.activeLanguage == "ruRU" and self.ruItems and self.ruItems[id] then
        return self.ruItems[id]
    end
    if fallback and fallback ~= "" then
        return self:Tr(fallback)
    end
    if id and GetItemInfo then
        local cachedName = GetItemInfo(id)
        if cachedName and cachedName ~= "" then return cachedName end
    end
    return id and ("Item #" .. tostring(id)) or ""
end

local function formatHonorToken(text)
    if type(text) ~= "string" or not text:find("{HONOR}", 1, true) then return text end
    local fac = UnitFactionGroup and UnitFactionGroup("player")
    local icon = (fac == "Alliance")
        and "|TInterface\\PVPFrame\\PVP-Currency-Alliance:14:14:0:-1|t"
        or "|TInterface\\PVPFrame\\PVP-Currency-Horde:14:14:0:-1|t"
    return (text:gsub("{HONOR}", icon))
end

function DJ:CatalogText(text)
    if type(text) ~= "string" or text == "" then return "" end
    local out = text
    if self.activeLanguage == "ruRU" then
        if self.CatalogRu and self.CatalogRu[text] then
            out = self.CatalogRu[text]
        elseif text:find(" — ", 1, true) then
            local parts = {}
            for part in (text .. " — "):gmatch("(.-) — ") do
                parts[#parts + 1] = self:CatalogText(part)
            end
            out = table.concat(parts, " — ")
        else
            out = self:Tr(text)
        end
    end
    return formatHonorToken(out)
end

function DJ:SpellName(spellID, fallback)
    local clientCode = GetLocale and GetLocale() or "enUS"
    clientCode = self.LOCALE_ALIASES[clientCode] or clientCode
    if spellID and spellID > 0 and GetSpellInfo and clientCode == self.activeLanguage then
        local spName = GetSpellInfo(spellID)
        if spName and spName ~= "" then return spName end
    end
    if spellID and self.activeLanguage == "ruRU" and self.SpellRu and self.SpellRu[spellID] then
        return self.SpellRu[spellID]
    end
    if fallback and fallback ~= "" then
        return self:CatalogText(fallback)
    end
    if spellID and GetSpellInfo then
        local spName = GetSpellInfo(spellID)
        if spName and spName ~= "" then return spName end
    end
    return spellID and ("Spell #" .. tostring(spellID)) or ""
end

local function clientLocale()
    local code = GetLocale and GetLocale() or "enUS"
    return DJ.LOCALE_ALIASES[code] or code
end

-- Live client strings (quest log titles, leaderboards, cached item/spell names) come in the game client's
-- language. They may only be shown when the addon language matches it (ruRU client + English addon = no Russian).
function DJ:ClientLanguage()
    return clientLocale()
end

function DJ:ClientMatchesLanguage()
    return clientLocale() == self.activeLanguage
end

-- Translation of an English database string into the client's language (to match live client text),
-- independent of the language the addon currently displays.
function DJ:ClientTr(text)
    if type(text) ~= "string" or text == "" then return text end
    local entry = self.locales[clientLocale()]
    local value = entry and entry.strings and entry.strings[text]
    if value and value ~= "" then return value end
    return text
end

function DJ:CanRender(code)
    local entry = self.locales[code]
    if not entry then return false end
    if entry.script == "latin" then return true end
    return clientLocale() == code
end

function DJ:HasStrings(code)
    local entry = self.locales[code]
    if not entry then return false end
    return code == "enUS" or next(entry.strings) ~= nil
end

function DJ:LanguageChoices()
    local list = {}
    for _, code in ipairs(self.localeOrder) do
        if self:HasStrings(code) and self:CanRender(code) then
            list[#list + 1] = {code = code, name = self.locales[code].name}
        end
    end
    return list
end

function DJ:ResolveLanguage(setting)
    if setting and setting ~= "auto" and self:HasStrings(setting) and self:CanRender(setting) then return setting end
    local code = clientLocale()
    if self:HasStrings(code) and self:CanRender(code) then return code end
    return "enUS"
end

function DJ:ApplyLanguage()
    local setting = self.global and self.global.language or "auto"
    local code = self:ResolveLanguage(setting)
    self.activeLanguage = code
    activeStrings = (code ~= "enUS") and self.locales[code].strings or nil
    return code
end

function DJ:Font(path)
    local entry = self.locales[self.activeLanguage]
    if entry and entry.script ~= "latin" then
        return STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"
    end
    return path
end

function DJ:Acquire(q)
    if not q then return "" end
    if q.acquire == "Accept from " .. tostring(q.start) .. " in " .. tostring(q.startZone) .. "." then
        return self:F("Accept from {1} in {2}.", self:Tr(q.start), self:Tr(q.startZone))
    end
    return self:Tr(q.acquire or "")
end
