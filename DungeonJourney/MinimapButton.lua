local _, DJ = ...
DJ.Minimap = {}
local M = DJ.Minimap

local RADIUS_OFFSET = 5

local minimapShapes = {
    ["ROUND"] = {true, true, true, true},
    ["SQUARE"] = {false, false, false, false},
    ["CORNER-TOPLEFT"] = {false, false, false, true},
    ["CORNER-TOPRIGHT"] = {false, false, true, false},
    ["CORNER-BOTTOMLEFT"] = {false, true, false, false},
    ["CORNER-BOTTOMRIGHT"] = {true, false, false, false},
    ["SIDE-LEFT"] = {false, true, false, true},
    ["SIDE-RIGHT"] = {true, false, true, false},
    ["SIDE-TOP"] = {false, false, true, true},
    ["SIDE-BOTTOM"] = {true, true, false, false},
    ["TRICORNER-TOPLEFT"] = {false, true, true, true},
    ["TRICORNER-TOPRIGHT"] = {true, false, true, true},
    ["TRICORNER-BOTTOMLEFT"] = {true, true, false, true},
    ["TRICORNER-BOTTOMRIGHT"] = {true, true, true, false},
}

local function angleFromPoint(x, y)
    if math.atan2 then return math.deg(math.atan2(y, x)) end
    if x == 0 then return y >= 0 and 90 or 270 end
    local angle = math.deg(math.atan(y / x))
    if x < 0 then angle = angle + 180 elseif y < 0 then angle = angle + 360 end
    return angle
end

function M:Position()
    if not self.button or not DJ.global then return end
    local angle = math.rad(DJ.global.minimap.angle or 225)
    local x, y = math.cos(angle), math.sin(angle)
    local q = 1
    if x < 0 then q = q + 1 end
    if y > 0 then q = q + 2 end
    local shape = GetMinimapShape and GetMinimapShape() or "ROUND"
    local quadTable = minimapShapes[shape] or minimapShapes["ROUND"]
    local w = (Minimap:GetWidth() / 2) + RADIUS_OFFSET
    local h = (Minimap:GetHeight() / 2) + RADIUS_OFFSET
    if quadTable[q] then
        x, y = x * w, y * h
    else
        local diagRadiusW = math.sqrt(2 * w * w) - 10
        local diagRadiusH = math.sqrt(2 * h * h) - 10
        x = math.max(-w, math.min(x * diagRadiusW, w))
        y = math.max(-h, math.min(y * diagRadiusH, h))
    end
    self.button:ClearAllPoints()
    self.button:SetPoint("CENTER", Minimap, "CENTER", x, y)
end

function M:UpdateFromCursor()
    local mx, my = Minimap:GetCenter()
    local scale = Minimap:GetEffectiveScale()
    local x, y = GetCursorPosition()
    x = x / scale - mx
    y = y / scale - my
    DJ.global.minimap.angle = angleFromPoint(x, y)
    self:Position()
end

function M:Initialize()
    if self.button or not Minimap then return end
    local b = CreateFrame("Button", "DungeonJourneyMinimapButton", Minimap)
    self.button = b
    b:SetSize(31, 31)
    b:SetFrameStrata("MEDIUM")
    b:SetFrameLevel(8)
    b:SetMovable(true)
    b:EnableMouse(true)
    b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    b:RegisterForDrag("LeftButton")

    local background = b:CreateTexture(nil, "BACKGROUND")
    background:SetSize(20, 20)
    background:SetPoint("TOPLEFT", b, "TOPLEFT", 7, -5)
    background:SetTexture("Interface\\Minimap\\UI-Minimap-Background")

    local icon = b:CreateTexture(nil, "ARTWORK")
    icon:SetSize(20, 20)
    icon:SetPoint("TOPLEFT", b, "TOPLEFT", 6, -6)
    icon:SetTexture("Interface\\Icons\\INV_Misc_Book_07")
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    b.icon = icon

    local border = b:CreateTexture(nil, "OVERLAY")
    border:SetSize(53, 53)
    border:SetPoint("TOPLEFT", b, "TOPLEFT")
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")

    b:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight", "ADD")

    b:SetScript("OnClick", function(_, button)
        if button == "RightButton" then DJ.SettingsPanel:Open()
        else DJ.UI:Toggle() end
    end)
    b:SetScript("OnMouseDown", function() icon:SetPoint("TOPLEFT", b, "TOPLEFT", 7, -7) end)
    b:SetScript("OnMouseUp", function() icon:SetPoint("TOPLEFT", b, "TOPLEFT", 6, -6) end)
    b:SetScript("OnDragStart", function(self)
        self:LockHighlight()
        self:SetScript("OnUpdate", function() M:UpdateFromCursor() end)
    end)
    b:SetScript("OnDragStop", function(self)
        self:SetScript("OnUpdate", nil)
        self:UnlockHighlight()
        icon:SetPoint("TOPLEFT", b, "TOPLEFT", 6, -6)
        M:UpdateFromCursor()
    end)
    b:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:SetText("DungeonJourney (3.3.5a)", 1, 0.82, 0)
        GameTooltip:AddLine(DJ.L["Left-click: Open/close"], 1, 1, 1)
        GameTooltip:AddLine(DJ.L["Right-click: Settings"], 1, 1, 1)
        GameTooltip:AddLine(DJ.L["Drag to move."], 0.7, 0.7, 0.7)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)

    if Minimap.HookScript then
        Minimap:HookScript("OnSizeChanged", function() M:Position() end)
    end
    self:ApplyVisibility()
end

function M:ApplyVisibility()
    if not self.button then return end
    local hidden = DJ.global and DJ.global.minimap and DJ.global.minimap.hide == true
    if hidden then
        self.button:Hide()
    else
        self:Position()
        self.button:Show()
    end
end
