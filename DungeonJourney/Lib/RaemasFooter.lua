-- RaemasFooter: shared copyright footer for all Raemas addons (3.3.5a compatible).
local VERSION = 3
if RaemasFooter_Version and RaemasFooter_Version >= VERSION then return end
RaemasFooter_Version = VERSION

local YEAR = "2026"
local AUTHOR = "Raemas (3.3.5a WotLK port)"
local LINKS = {
    "https://www.curseforge.com/members/raemas/projects",
    "https://theraemasway.eu/",
}

local function LinkBox(parent, url)
    local box = CreateFrame("EditBox", nil, parent)
    box:SetAutoFocus(false)
    box:SetFontObject(GameFontHighlightSmall)
    box:SetHeight(14)
    box:SetText(url)
    box:SetTextColor(0.55, 0.78, 1)
    box:SetCursorPosition(0)
    box:SetScript("OnShow", function(self) self:SetCursorPosition(0); self:HighlightText(0, 0) end)
    box:SetScript("OnSizeChanged", function(self) self:SetCursorPosition(0) end)
    box:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)
    box:SetScript("OnEditFocusLost", function(self) self:HighlightText(0, 0) end)
    box:SetScript("OnTextChanged", function(self, user) if user then self:SetText(url); self:HighlightText() end end)
    box:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    box:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText("Click, then Ctrl+C to copy", 1, 1, 1)
        GameTooltip:Show()
    end)
    box:SetScript("OnLeave", function() GameTooltip:Hide() end)
    return box
end

function RaemasFooter_Attach(panel)
    if not panel or panel.raemasFooter then return end
    local f = CreateFrame("Frame", nil, panel)
    f:SetPoint("BOTTOMLEFT", panel, "BOTTOMLEFT", 16, 8)
    f:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -16, 8)
    f:SetHeight(16 + #LINKS * 15)

    local line = f:CreateTexture(nil, "ARTWORK")
    line:SetTexture(1, 1, 1, 0.15)
    line:SetHeight(1)
    line:SetPoint("BOTTOMLEFT", f, "TOPLEFT", 0, 5)
    line:SetPoint("BOTTOMRIGHT", f, "TOPRIGHT", 0, 5)

    local copy = f:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    copy:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
    copy:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, 0)
    copy:SetJustifyH("LEFT")
    copy:SetText("\194\169 " .. YEAR .. " " .. AUTHOR)

    for i, url in ipairs(LINKS) do
        local box = LinkBox(f, url)
        local y = -16 - (i - 1) * 15
        box:SetPoint("TOPLEFT", f, "TOPLEFT", 0, y)
        box:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, y)
    end
    panel.raemasFooter = f
end
