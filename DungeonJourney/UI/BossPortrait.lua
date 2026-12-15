local _, DJ = ...
local UI = DJ.UI
local Compat = DJ.Compat

local GOLD = {0.86, 0.71, 0.32}
local RING_CROP = 0.574

local function solid(parent, layer, r, g, b, a)
    local t = parent:CreateTexture(nil, layer)
    t:SetTexture("Interface\\Buttons\\WHITE8X8")
    t:SetVertexColor(r, g, b, a or 1)
    return t
end

local function gradient(t, top, bottom)
    if t.SetGradientAlpha then
        pcall(t.SetGradientAlpha, t, "VERTICAL", bottom[1], bottom[2], bottom[3], 1, top[1], top[2], top[3], 1)
    end
end

local function CreateRibbon(parent)
    local r = CreateFrame("Frame", nil, parent)
    r:SetSize(96, 18)
    for _, side in ipairs({"LEFT", "RIGHT"}) do
        local tail = solid(r, "BACKGROUND", 0.10, 0.28, 0.11)
        tail:SetSize(18, 14)
        tail:SetPoint(side, r, side, side == "LEFT" and -11 or 11, -4)
        gradient(tail, {0.14, 0.36, 0.15}, {0.07, 0.20, 0.08})
        local edge = solid(r, "BORDER", GOLD[1] * 0.7, GOLD[2] * 0.7, GOLD[3] * 0.7)
        edge:SetHeight(1)
        edge:SetPoint("BOTTOMLEFT", tail, "BOTTOMLEFT")
        edge:SetPoint("BOTTOMRIGHT", tail, "BOTTOMRIGHT")
    end
    local band = solid(r, "ARTWORK", 0.14, 0.42, 0.16)
    band:SetAllPoints()
    gradient(band, {0.18, 0.52, 0.20}, {0.09, 0.28, 0.11})
    local top = solid(r, "OVERLAY", unpack(GOLD))
    top:SetHeight(1)
    top:SetPoint("TOPLEFT")
    top:SetPoint("TOPRIGHT")
    local bottom = solid(r, "OVERLAY", unpack(GOLD))
    bottom:SetHeight(1)
    bottom:SetPoint("BOTTOMLEFT")
    bottom:SetPoint("BOTTOMRIGHT")
    r.text = r:CreateFontString(nil, "OVERLAY")
    r.text:SetFont(DJ:Font("Fonts\\FRIZQT__.TTF"), 9, "OUTLINE")
    r.text:SetPoint("CENTER", 0, 0)
    r.text:SetTextColor(0.95, 1.0, 0.85)
    r.text:SetText(DJ.L["Slain"])
    return r
end

function UI:CreateBossPortrait(parent, size)
    local h = CreateFrame("Frame", nil, parent)
    h:SetSize(size, size)
    h.bg = h:CreateTexture(nil, "BORDER")
    h.bg:SetTexture("Interface\\Buttons\\WHITE8X8")
    h.bg:SetVertexColor(0.03, 0.03, 0.03, 0.85)
    h.bg:SetPoint("TOPLEFT", 3, -3)
    h.bg:SetPoint("BOTTOMRIGHT", -3, 3)

    h.portrait = h:CreateTexture(nil, "ARTWORK")
    h.portrait:SetAllPoints()

    h.ring = h:CreateTexture(nil, "OVERLAY")
    h.ring:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    h.ring:SetTexCoord(0, RING_CROP, 0, RING_CROP)
    h.ring:SetSize(size * 1.58, size * 1.58)
    h.ring:SetPoint("CENTER")

    h.ribbon = CreateRibbon(h)
    h.ribbon:SetScale(size / 64)
    h.ribbon:SetPoint("CENTER", h, "BOTTOM", 0, 2)
    h.ribbon:SetFrameLevel(h:GetFrameLevel() + 3)
    return h
end

function UI:SetBossPortrait(h, key, slain)
    local iconPath, isRound = nil, false
    if DJ.BossArt then
        iconPath, isRound = DJ.BossArt:IconForDungeon(key)
    end
    if not iconPath then
        h:Hide()
        return false
    end
    h:Show()
    if h.bg then
        Compat.SetShown(h.bg, not isRound)
    end
    if isRound then
        -- Pre-rendered circular 3D portrait TGA already has an exact round alpha mask!
        h.portrait:ClearAllPoints()
        h.portrait:SetAllPoints()
        h.portrait:SetTexCoord(0, 1, 0, 1)
    else
        -- Square WotLK boss achievement icon -> inset & crop edges cleanly inside gold ring
        h.portrait:ClearAllPoints()
        h.portrait:SetPoint("TOPLEFT", 3, -3)
        h.portrait:SetPoint("BOTTOMRIGHT", -3, 3)
        h.portrait:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    end
    if h.ribbon and h.ribbon.text then
        h.ribbon.text:SetFont(DJ:Font("Fonts\\FRIZQT__.TTF"), 9, "OUTLINE")
        h.ribbon.text:SetText(DJ.L["Slain"])
    end
    Compat.SetShown(h.ribbon, slain)
    local shade = slain and 0.78 or 1
    h.portrait:SetTexture(iconPath)
    h.portrait:SetVertexColor(shade, shade, shade, 1)
    h.portrait:SetDesaturated(false)
    return true
end
