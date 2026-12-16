-- RaemasFooter: shared copyright footer for all Raemas addons (3.3.5a compatible).
local VERSION = 2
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
    box:SetWidth((fs:GetStringWidth() or 180) + 14)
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
    f:SetPoint("BOTTOMLEFT", panel, "BOTTOMLEFT", 16, 10)
    f:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -16, 10)
    f:SetHeight(32)

    local line = f:CreateTexture(nil, "ARTWORK")
    line:SetTexture(1, 1, 1, 0.15)
    line:SetHeight(1)
    line:SetPoint("BOTTOMLEFT", f, "TOPLEFT", 0, 5)
    line:SetPoint("BOTTOMRIGHT", f, "TOPRIGHT", 0, 5)

    local copy = f:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    copy:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
    copy:SetText("\194\169 " .. YEAR .. " " .. AUTHOR)

    local prev = nil
    for i, url in ipairs(LINKS) do
        if i > 1 then
            local sep = f:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
            sep:SetPoint("LEFT", prev, "RIGHT", 4, 0)
            sep:SetText("|")
            prev = sep
        end
        local box = LinkBox(f, url)
        if not prev then
            box:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 0, 0)
        else
            box:SetPoint("LEFT", prev, "RIGHT", 6, 0)
        end
        prev = box
    end
    panel.raemasFooter = f
end
