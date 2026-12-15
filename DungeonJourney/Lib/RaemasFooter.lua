-- RaemasFooter: shared copyright footer for all Raemas addons (3.3.5a compatible).
local VERSION = 1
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
    local fs = parent:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    fs:SetText(url)
    box:SetWidth((fs:GetStringWidth() or 180) + 6)
    fs:Hide()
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
    f:SetPoint("BOTTOMLEFT", panel, "BOTTOMLEFT", 16, 12)
    f:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -16, 12)
    f:SetHeight(16)

    local line = f:CreateTexture(nil, "ARTWORK")
    line:SetTexture(1, 1, 1, 0.15)
    line:SetHeight(1)
    line:SetPoint("BOTTOMLEFT", f, "TOPLEFT", 0, 4)
    line:SetPoint("BOTTOMRIGHT", f, "TOPRIGHT", 0, 4)

    local copy = f:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    copy:SetPoint("LEFT", f, "LEFT", 0, 0)
    copy:SetText("\194\169 " .. YEAR .. " " .. AUTHOR)

    local prev = copy
    for i, url in ipairs(LINKS) do
        local sep = f:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
        sep:SetPoint("LEFT", prev, "RIGHT", i > 1 and 2 or 6, 0)
        sep:SetText(i > 1 and "|" or "-")
        prev = sep
        local box = LinkBox(f, url)
        box:SetPoint("LEFT", prev, "RIGHT", 4, 0)
        prev = box
    end
    panel.raemasFooter = f
end
