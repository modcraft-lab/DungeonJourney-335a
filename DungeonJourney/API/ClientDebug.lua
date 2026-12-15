local _, DJ = ...
DJ.ClientDebug = {}
function DJ.ClientDebug:Lines()
    local r = DJ.Client:Resolve()
    local locale = type(GetLocale) == "function" and GetLocale() or "unknown"
    return {
        "DungeonJourney 3.3.5a Client Debug",
        "Version: " .. tostring(r.version) .. " | Build: " .. tostring(r.build) .. " | Date: " .. tostring(r.date),
        "Interface: " .. tostring(r.interface) .. " | Status: " .. tostring(r.buildStatus),
        "Client: " .. tostring(r.client) .. " | Dataset: " .. tostring(r.dataset) .. " (" .. tostring(r.reason) .. ")",
        "Client Locale: " .. tostring(locale) .. " | Active Addon Language: " .. tostring(DJ.activeLanguage),
        "Dungeons/Raids registered: " .. tostring(DJ.Data and DJ.Data.activeDataset and DJ.Data.activeDataset.count or 0),
        "Quests registered: " .. tostring(DJ.Data and DJ.Data.order and #DJ.Data.order or 0),
        "QueryQuestsCompleted available: " .. tostring(type(QueryQuestsCompleted) == "function"),
        "GetAchievementInfo available: " .. tostring(type(GetAchievementInfo) == "function"),
    }
end
