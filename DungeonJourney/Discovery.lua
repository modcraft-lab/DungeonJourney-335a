local _, DJ = ...
DJ.Discovery = {}
function DJ.Discovery:Initialize()
    if type(DungeonJourneyDiscoveryDB) ~= "table" then DungeonJourneyDiscoveryDB = {} end
    self.db = DungeonJourneyDiscoveryDB
    self.db.entries = type(self.db.entries) == "table" and self.db.entries or {}
    self.db.schema = 1
end
function DJ.Discovery:Record(event, id)
    if not self.db or not self.db.enabled then return end
    if event == "QUEST_LOG_UPDATE" or event == "PLAYER_LEVEL_UP" or event == "BAG_UPDATE" or event == "PLAYERBANKSLOTS_CHANGED" then return end
    local r = DJ.Client:Resolve()
    local entry = {
        time = time(),
        event = event,
        questID = id,
        zone = GetRealZoneText and GetRealZoneText() or "",
        version = r.version,
        build = r.build,
        interface = r.interface,
        client = r.client,
        dataset = r.dataset,
        resolutionReason = r.reason,
    }
    if event == "QUEST_DETAIL" or event == "QUEST_COMPLETE" then
        entry.title = GetTitleText and GetTitleText()
        entry.npc = UnitName and UnitName("npc")
        entry.npcGUID = UnitGUID and UnitGUID("npc")
    end
    self.db.entries[#self.db.entries + 1] = entry
    if #self.db.entries > 300 then table.remove(self.db.entries, 1) end
end
function DJ.Discovery:Lines()
    local lines = {"Discovery: observed client events.", "Up to 300 events per character."}
    for _, e in ipairs(self.db.entries or {}) do
        lines[#lines + 1] = string.format("%s | %s | quest=%s | %s | npc=%s | %s",
            date("%Y-%m-%d %H:%M:%S", e.time), tostring(e.event), tostring(e.questID or "-"),
            e.title or "", e.npc or "-", e.zone or "")
    end
    return lines
end
