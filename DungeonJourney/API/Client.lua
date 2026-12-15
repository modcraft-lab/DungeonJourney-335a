local _, DJ = ...
DJ.API = DJ.API or {}
DJ.Client = {}
local C = DJ.Client

function C:Resolve()
    if self.resolved then return self.resolved end
    local r = {
        project = WOW_PROJECT_ID,
        classicProject = WOW_PROJECT_CLASSIC,
        mainlineProject = WOW_PROJECT_MAINLINE,
    }
    if type(GetBuildInfo) == "function" then
        local ok, version, build, dateStr, interface = pcall(GetBuildInfo)
        if ok then
            r.version, r.build, r.date, r.interface = version, build, dateStr, tonumber(interface) or interface
            r.buildStatus = tonumber(interface) and "available" or "interface_missing_or_invalid"
        else
            r.buildStatus = "GetBuildInfo_error"
        end
    else
        r.buildStatus = "GetBuildInfo_unavailable"
    end

    local iface = tonumber(r.interface)
    if iface and iface >= 30000 and iface < 40000 then
        r.client = "wotlk_335"
        r.dataset = "wotlk_335"
        r.reason = "interface_" .. tostring(iface)
    elseif r.version and tostring(r.version):match("^3%.3%.") then
        r.client = "wotlk_335"
        r.dataset = "wotlk_335"
        r.reason = "version_3_3_x"
    else
        -- Default fallback on 3.3.5a private clients with modified TOC/build numbers
        r.client = "wotlk_335"
        r.dataset = "wotlk_335"
        r.reason = "fallback_wotlk_335"
    end

    if r.buildStatus == "available" and r.dataset ~= "unresolved" then
        self.resolved = r
    end
    return r
end

function C:GetClient() return self:Resolve().client end
function C:GetDataset() return self:Resolve().dataset end
function C:IsForever() return false end
function C:IsWotLK335() return self:Resolve().dataset == "wotlk_335" end

function C:IsContentAvailable(content)
    local dataset = self:GetDataset()
    local registered = DJ.Data and DJ.Data.datasets and DJ.Data.datasets[dataset]
    if registered == nil or type(content) ~= "table" then return false end
    if DJ.Data.IsAvailable then return DJ.Data:IsAvailable(content, dataset) end
    return content.dataset == dataset
end

function C:IsQuestAvailable(id)
    if DJ.Data and DJ.Data.IsQuestAvailable then
        return DJ.Data:IsQuestAvailable(id, self:GetDataset())
    end
    return DJ.Data and DJ.Data.quests and DJ.Data.quests[id] ~= nil or false
end

function C:GetProjectInfo()
    return WOW_PROJECT_ID or 11, WOW_PROJECT_CLASSIC or 2, WOW_PROJECT_MAINLINE or 1
end
