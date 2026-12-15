local _, DJ = ...
DJ.Demo = {}
function DJ.Demo:Enable(enabled)
    DJ.db.demo.enabled = enabled
end
function DJ.Demo:Set(id, state)
    if not DJ.db.demo.enabled then return false, "Enable demo with /dj demo on first." end
    if not id or not DJ.Data:GetQuest(id) then return false, "Unknown quest ID. IDs are shown in quest details." end
    local allowed = {accepted = true, completed = true, objective_complete = true, failed = true, available = true, reset = true}
    if not allowed[state] then return false, "Status: available, accepted, objective_complete, completed, failed, reset" end
    if state == "reset" or state == "available" then DJ.db.demo.quests[id] = nil else DJ.db.demo.quests[id] = state end
    DJ:Refresh()
    return true
end
function DJ.Demo:Reset()
    DJ.db.demo.quests = {}
    DJ.db.demo.items = {}
    DJ.db.demo.level = 80
    DJ.db.demo.faction = "Alliance"
end
