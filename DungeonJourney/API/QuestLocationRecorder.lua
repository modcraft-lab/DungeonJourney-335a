local _, DJ = ...
DJ.QuestLocationRecorder = {}
function DJ.QuestLocationRecorder:Record(arg)
    local id = tonumber(arg)
    local q = id and DJ.Data and DJ.Data:GetQuest(id)
    if not q then return false, "Unknown quest ID." end
    if type(SetMapToCurrentZone) == "function" then SetMapToCurrentZone() end
    if type(GetPlayerMapPosition) ~= "function" then return false, "Map position API unavailable." end
    local px, py = GetPlayerMapPosition("player")
    if not px or not py or (px == 0 and py == 0) then
        return false, "No outdoor map coordinates available here."
    end
    local x = math.floor(px * 1000 + 0.5) / 10
    local y = math.floor(py * 1000 + 0.5) / 10
    local targetName = UnitName("target")
    local key = (targetName and targetName == q.finish) and (q.finish .. "@" .. q.finishZone) or (q.start .. "@" .. q.startZone)
    DJ.global.locationOverrides[key] = {x = x, y = y}
    return true, string.format("Recorded %s at %.1f, %.1f", key, x, y)
end
