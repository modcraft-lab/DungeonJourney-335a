local _, DJ = ...
DJ.UI = {views = {}, selectedDungeon = "utgarde_keep", selectedQuest = nil}
local UI = DJ.UI
local L = DJ.L
local Compat = DJ.Compat
local function Tr(text) return DJ:Tr(text) end

local MEDIA = "Interface\\AddOns\\DungeonJourney\\Media\\"

UI.colors = {
    completed = {0.35, 0.88, 0.42},
    accepted = {1, 0.82, 0.2},
    objective_complete = {0.3, 0.85, 1},
    available = {1, 0.82, 0.2},
    locked = {0.6, 0.6, 0.6},
    level = {1, 0.35, 0.25},
    faction = {1, 0.35, 0.25},
    unknown = {0.65, 0.65, 0.65},
    failed = {1, 0.35, 0.25},
    skipped = {0.55, 0.55, 0.55},
}

UI.icons = {
    check = "|TInterface\\RaidFrame\\ReadyCheck-Ready:12:12:0:-1|t ",
    plus  = "|TInterface\\Buttons\\UI-PlusButton-Up:12:12:2:-1|t",
    minus = "|TInterface\\Buttons\\UI-MinusButton-Up:12:12:2:-1|t",
}

UI.textures = {
    completed = "Interface\\Buttons\\UI-CheckBox-Check",
    objective_complete = "Interface\\GossipFrame\\ActiveQuestIcon",
    accepted = "Interface\\GossipFrame\\ActiveQuestIcon",
    available = "Interface\\GossipFrame\\AvailableQuestIcon",
    locked = "Interface\\GossipFrame\\AvailableQuestIcon",
    level = "Interface\\GossipFrame\\AvailableQuestIcon",
    faction = "Interface\\GossipFrame\\AvailableQuestIcon",
    unknown = "Interface\\Buttons\\UI-CheckBox-Up",
    failed = "Interface\\RaidFrame\\ReadyCheck-NotReady",
    skipped = "Interface\\GossipFrame\\AvailableQuestIcon",
}

local QUALITY_BORDER = {
    [0] = {0.50, 0.50, 0.50},
    [1] = {0.75, 0.75, 0.75},
    [2] = {0.12, 0.90, 0.00},
    [3] = {0.00, 0.44, 0.87},
    [4] = {0.64, 0.21, 0.93},
    [5] = {1.00, 0.50, 0.00},
    [6] = {0.90, 0.80, 0.50},
    [7] = {0.00, 0.80, 1.00},
}

local QUALITY_HEX = {
    [0] = "|cff9d9d9d",
    [1] = "|cffffffff",
    [2] = "|cff1eff00",
    [3] = "|cff0070dd",
    [4] = "|cffa335ee",
    [5] = "|cffff8000",
    [6] = "|cffe6cc80",
    [7] = "|cff00ccff",
}

function UI:Backdrop(frame, inset)
    frame:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 32, edgeSize = inset and 13 or 16,
        insets = {left = inset and 3 or 4, right = inset and 3 or 4, top = inset and 3 or 4, bottom = inset and 3 or 4},
    })
    if inset then
        frame:SetBackdropColor(0.068, 0.058, 0.046, 0.95)
        frame:SetBackdropBorderColor(0.52, 0.40, 0.21, 1)
    else
        frame:SetBackdropColor(0.032, 0.028, 0.024, 0.98)
        frame:SetBackdropBorderColor(0.72, 0.56, 0.25, 1)
    end
end

-- Dark bronze and gold button in the Encounter Journal style (replaces the red UIPanelButtonTemplate)
local function paintJournalButton(b)
    if not b._djEnabled then
        b:SetBackdropColor(0.05, 0.048, 0.044, 0.85)
        b:SetBackdropBorderColor(0.28, 0.24, 0.18, 0.85)
        b._djLabel:SetTextColor(0.46, 0.44, 0.40)
        b._djTopGleam:SetAlpha(0.05)
        if b.iconTex then b.iconTex:SetAlpha(0.32) end
    elseif b._djLocked then
        -- Selected / Active gold-amber state
        b:SetBackdropColor(0.38, 0.22, 0.065, 0.98)
        b:SetBackdropBorderColor(0.98, 0.78, 0.26, 1)
        b._djLabel:SetTextColor(1.00, 0.88, 0.32)
        b._djTopGleam:SetAlpha(0.35)
        if b.iconTex then b.iconTex:SetAlpha(b._djIconAlpha or 1) end
    elseif b._djHovered then
        b:SetBackdropColor(0.22, 0.145, 0.055, 0.98)
        b:SetBackdropBorderColor(0.88, 0.68, 0.26, 1)
        b._djLabel:SetTextColor(1.00, 0.90, 0.48)
        b._djTopGleam:SetAlpha(0.26)
        if b.iconTex then b.iconTex:SetAlpha(b._djIconAlpha or 1) end
    else
        b:SetBackdropColor(0.085, 0.072, 0.056, 0.96)
        b:SetBackdropBorderColor(0.46, 0.35, 0.18, 1)
        b._djLabel:SetTextColor(0.88, 0.80, 0.64)
        b._djTopGleam:SetAlpha(0.14)
        if b.iconTex then b.iconTex:SetAlpha(b._djIconAlpha or 0.92) end
    end
end

-- Place a texture icon on a JournalButton or FilterPill and shift label margins.
function UI:SetButtonIcon(btn, side, texPath, w, h, tc, r, g, b, a, inset)
    if not btn then return end
    if not btn.iconTex then
        btn.iconTex = btn:CreateTexture(nil, "OVERLAY")
    end
    local t = btn.iconTex
    w = w or 12
    h = h or 12
    local pad = inset or 6
    t:SetTexture(texPath)
    t:SetSize(w, h)
    if tc then
        t:SetTexCoord(tc[1], tc[2], tc[3], tc[4])
    else
        t:SetTexCoord(0, 1, 0, 1)
    end
    t:SetVertexColor(r or 1.00, g or 0.86, b or 0.36, a or 1.0)
    btn._djIconAlpha = a or 1.0
    t:ClearAllPoints()
    if side == "LEFT" then
        t:SetPoint("LEFT", btn, "LEFT", pad, 0)
    elseif side == "RIGHT" then
        t:SetPoint("RIGHT", btn, "RIGHT", -pad, 0)
    else
        t:SetPoint("CENTER", btn, "CENTER", 0, 0)
    end
    if btn._djEnabled == false then t:SetAlpha(0.32) else t:SetAlpha(btn._djIconAlpha) end
    t:Show()
    local fs = btn._djLabel or (btn.GetFontString and btn:GetFontString())
    if fs then
        fs:ClearAllPoints()
        if side == "LEFT" then
            fs:SetPoint("LEFT", btn, "LEFT", pad + w + 2, 0)
            fs:SetPoint("RIGHT", btn, "RIGHT", -5, 0)
        elseif side == "RIGHT" then
            fs:SetPoint("LEFT", btn, "LEFT", 5, 0)
            fs:SetPoint("RIGHT", btn, "RIGHT", -(pad + w + 2), 0)
        else
            fs:SetPoint("LEFT", btn, "LEFT", 4, 0)
            fs:SetPoint("RIGHT", btn, "RIGHT", -4, 0)
        end
    end
    return t
end

function UI:JournalButton(parent, width, height)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(width or 120, height or 24)
    b:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 11,
        insets = {left = 2, right = 2, top = 2, bottom = 2},
    })
    b._djEnabled = true
    b._djLocked = false
    b._djHovered = false

    local gleam = b:CreateTexture(nil, "ARTWORK")
    gleam:SetTexture("Interface\\Buttons\\WHITE8X8")
    gleam:SetPoint("TOPLEFT", 3, -3)
    gleam:SetPoint("TOPRIGHT", -3, -3)
    gleam:SetHeight(1)
    gleam:SetVertexColor(1.0, 0.86, 0.38, 0.18)
    b._djTopGleam = gleam

    local fs = b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    fs:SetPoint("LEFT", 6, 0)
    fs:SetPoint("RIGHT", -6, 0)
    fs:SetHeight(14)
    fs:SetJustifyH("CENTER")
    b._djLabel = fs

    function b:SetText(txt) self._djLabel:SetText(tostring(txt or "")) end
    function b:GetText() return self._djLabel:GetText() end
    function b:GetFontString() return self._djLabel end
    function b:LockHighlight() self._djLocked = true; paintJournalButton(self) end
    function b:UnlockHighlight() self._djLocked = false; paintJournalButton(self) end
    local origEnable, origDisable = b.Enable, b.Disable
    function b:Enable() self._djEnabled = true; if origEnable then origEnable(self) end; paintJournalButton(self) end
    function b:Disable() self._djEnabled = false; if origDisable then origDisable(self) end; paintJournalButton(self) end

    b:HookScript("OnEnter", function(self) self._djHovered = true; paintJournalButton(self) end)
    b:HookScript("OnLeave", function(self) self._djHovered = false; paintJournalButton(self) end)
    paintJournalButton(b)
    return b
end

-- Primary Folder-Tab Button for top window navigation (distinct from secondary filter pills)
local function paintNavTab(b)
    if b._djLocked then
        b._djBg:SetVertexColor(0.22, 0.138, 0.046, 0.99)
        b._djTopAccent:SetHeight(2)
        b._djTopAccent:SetVertexColor(1.00, 0.82, 0.28, 1.0)
        b._djLeftEdge:SetVertexColor(0.86, 0.66, 0.24, 1.0)
        b._djRightEdge:SetVertexColor(0.86, 0.66, 0.24, 1.0)
        b._djBottomSeam:Show()
        b._djLabel:SetTextColor(1.00, 0.90, 0.44)
    elseif b._djHovered then
        b._djBg:SetVertexColor(0.14, 0.098, 0.044, 0.96)
        b._djTopAccent:SetHeight(1)
        b._djTopAccent:SetVertexColor(0.76, 0.58, 0.24, 0.95)
        b._djLeftEdge:SetVertexColor(0.62, 0.47, 0.20, 0.92)
        b._djRightEdge:SetVertexColor(0.62, 0.47, 0.20, 0.92)
        b._djBottomSeam:Hide()
        b._djLabel:SetTextColor(0.98, 0.88, 0.56)
    else
        b._djBg:SetVertexColor(0.056, 0.048, 0.040, 0.92)
        b._djTopAccent:SetHeight(1)
        b._djTopAccent:SetVertexColor(0.36, 0.28, 0.16, 0.72)
        b._djLeftEdge:SetVertexColor(0.32, 0.25, 0.14, 0.68)
        b._djRightEdge:SetVertexColor(0.32, 0.25, 0.14, 0.68)
        b._djBottomSeam:Hide()
        b._djLabel:SetTextColor(0.76, 0.70, 0.58)
    end
end

function UI:NavTabButton(parent, width, height)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(width or 100, height or 28)
    b._djLocked = false
    b._djHovered = false

    local bg = b:CreateTexture(nil, "BACKGROUND")
    bg:SetTexture("Interface\\Buttons\\WHITE8X8")
    bg:SetPoint("TOPLEFT", 1, -1)
    bg:SetPoint("BOTTOMRIGHT", -1, 0)
    b._djBg = bg

    local topA = b:CreateTexture(nil, "ARTWORK")
    topA:SetTexture("Interface\\Buttons\\WHITE8X8")
    topA:SetPoint("TOPLEFT", 0, 0)
    topA:SetPoint("TOPRIGHT", 0, 0)
    topA:SetHeight(1)
    b._djTopAccent = topA

    local leftE = b:CreateTexture(nil, "ARTWORK")
    leftE:SetTexture("Interface\\Buttons\\WHITE8X8")
    leftE:SetPoint("TOPLEFT", 0, 0)
    leftE:SetPoint("BOTTOMLEFT", 0, 0)
    leftE:SetWidth(1)
    b._djLeftEdge = leftE

    local rightE = b:CreateTexture(nil, "ARTWORK")
    rightE:SetTexture("Interface\\Buttons\\WHITE8X8")
    rightE:SetPoint("TOPRIGHT", 0, 0)
    rightE:SetPoint("BOTTOMRIGHT", 0, 0)
    rightE:SetWidth(1)
    b._djRightEdge = rightE

    -- Seam patch extends 2px below tab bottom when active, covering the continuous tab-rail divider
    local seam = b:CreateTexture(nil, "OVERLAY")
    seam:SetTexture("Interface\\Buttons\\WHITE8X8")
    seam:SetPoint("BOTTOMLEFT", 1, -2)
    seam:SetPoint("BOTTOMRIGHT", -1, -2)
    seam:SetHeight(3)
    seam:SetVertexColor(0.22, 0.138, 0.046, 1.0)
    seam:Hide()
    b._djBottomSeam = seam

    local fs = b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    fs:SetPoint("LEFT", 5, 0)
    fs:SetPoint("RIGHT", -5, 0)
    fs:SetHeight(14)
    fs:SetJustifyH("CENTER")
    b._djLabel = fs

    function b:SetText(txt) self._djLabel:SetText(tostring(txt or "")) end
    function b:GetText() return self._djLabel:GetText() end
    function b:GetFontString() return self._djLabel end
    function b:LockHighlight()
        self._djLocked = true
        self:SetFrameLevel((parent:GetFrameLevel() or 1) + 6)
        paintNavTab(self)
    end
    function b:UnlockHighlight()
        self._djLocked = false
        self:SetFrameLevel((parent:GetFrameLevel() or 1) + 3)
        paintNavTab(self)
    end

    b:HookScript("OnEnter", function(self) self._djHovered = true; paintNavTab(self) end)
    b:HookScript("OnLeave", function(self) self._djHovered = false; paintNavTab(self) end)
    paintNavTab(b)
    return b
end

-- Compact Flat Secondary Filter/Toggle Pill (visually subordinate to primary NavTabButton)
local function paintFilterPill(b)
    if not b._djEnabled then
        b._djEdge:SetVertexColor(0.22, 0.20, 0.16, 0.72)
        b._djBg:SetVertexColor(0.042, 0.040, 0.036, 0.85)
        b._djActiveBar:Hide()
        b._djLabel:SetTextColor(0.45, 0.43, 0.39)
        if b.iconTex then b.iconTex:SetAlpha(0.32) end
    elseif b._djLocked then
        b._djEdge:SetVertexColor(0.84, 0.65, 0.25, 0.96)
        b._djBg:SetVertexColor(0.21, 0.145, 0.052, 0.96)
        b._djActiveBar:Show()
        b._djLabel:SetTextColor(1.00, 0.89, 0.42)
        if b.iconTex then b.iconTex:SetAlpha(b._djIconAlpha or 1) end
    elseif b._djHovered then
        b._djEdge:SetVertexColor(0.66, 0.52, 0.24, 0.94)
        b._djBg:SetVertexColor(0.13, 0.105, 0.065, 0.96)
        b._djActiveBar:Hide()
        b._djLabel:SetTextColor(0.98, 0.92, 0.74)
        if b.iconTex then b.iconTex:SetAlpha(b._djIconAlpha or 1) end
    else
        b._djEdge:SetVertexColor(0.30, 0.25, 0.17, 0.80)
        b._djBg:SetVertexColor(0.058, 0.054, 0.048, 0.92)
        b._djActiveBar:Hide()
        b._djLabel:SetTextColor(0.76, 0.73, 0.66)
        if b.iconTex then b.iconTex:SetAlpha(b._djIconAlpha or 0.92) end
    end
end

function UI:FilterPill(parent, width, height)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(width or 84, height or 21)
    b._djEnabled = true
    b._djLocked = false
    b._djHovered = false

    local edge = b:CreateTexture(nil, "BACKGROUND")
    edge:SetTexture("Interface\\Buttons\\WHITE8X8")
    edge:SetAllPoints()
    b._djEdge = edge

    local bg = b:CreateTexture(nil, "BORDER")
    bg:SetTexture("Interface\\Buttons\\WHITE8X8")
    bg:SetPoint("TOPLEFT", 1, -1)
    bg:SetPoint("BOTTOMRIGHT", -1, 1)
    b._djBg = bg

    local bar = b:CreateTexture(nil, "ARTWORK")
    bar:SetTexture("Interface\\Buttons\\WHITE8X8")
    bar:SetPoint("BOTTOMLEFT", 2, 1)
    bar:SetPoint("BOTTOMRIGHT", -2, 1)
    bar:SetHeight(2)
    bar:SetVertexColor(0.96, 0.76, 0.24, 0.88)
    bar:Hide()
    b._djActiveBar = bar

    local fs = b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    fs:SetPoint("LEFT", 4, 0)
    fs:SetPoint("RIGHT", -4, 0)
    fs:SetHeight(14)
    fs:SetJustifyH("CENTER")
    b._djLabel = fs

    function b:SetText(txt) self._djLabel:SetText(tostring(txt or "")) end
    function b:GetText() return self._djLabel:GetText() end
    function b:GetFontString() return self._djLabel end
    function b:LockHighlight() self._djLocked = true; paintFilterPill(self) end
    function b:UnlockHighlight() self._djLocked = false; paintFilterPill(self) end
    local origEnable, origDisable = b.Enable, b.Disable
    function b:Enable() self._djEnabled = true; if origEnable then origEnable(self) end; paintFilterPill(self) end
    function b:Disable() self._djEnabled = false; if origDisable then origDisable(self) end; paintFilterPill(self) end

    b:HookScript("OnEnter", function(self) self._djHovered = true; paintFilterPill(self) end)
    b:HookScript("OnLeave", function(self) self._djHovered = false; paintFilterPill(self) end)
    paintFilterPill(b)
    return b
end

-- Distinct Utility Pill for the global Loot Filter action in the header strip (emerald/slate palette so it never looks like a page tab)
local function paintUtilityPill(b)
    if b._djLocked then
        b._djEdge:SetVertexColor(0.36, 0.78, 0.44, 0.98)
        b._djBg:SetVertexColor(0.085, 0.20, 0.11, 0.96)
        b._djLabel:SetTextColor(0.76, 1.00, 0.78)
    elseif b._djHovered then
        b._djEdge:SetVertexColor(0.68, 0.56, 0.28, 0.96)
        b._djBg:SetVertexColor(0.13, 0.115, 0.085, 0.96)
        b._djLabel:SetTextColor(0.98, 0.92, 0.72)
    else
        b._djEdge:SetVertexColor(0.36, 0.31, 0.22, 0.88)
        b._djBg:SetVertexColor(0.068, 0.064, 0.058, 0.95)
        b._djLabel:SetTextColor(0.82, 0.78, 0.68)
    end
end

function UI:UtilityFilterButton(parent, width, height)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(width or 224, height or 22)
    b._djLocked = false
    b._djHovered = false

    local edge = b:CreateTexture(nil, "BACKGROUND")
    edge:SetTexture("Interface\\Buttons\\WHITE8X8")
    edge:SetAllPoints()
    b._djEdge = edge

    local bg = b:CreateTexture(nil, "BORDER")
    bg:SetTexture("Interface\\Buttons\\WHITE8X8")
    bg:SetPoint("TOPLEFT", 1, -1)
    bg:SetPoint("BOTTOMRIGHT", -1, 1)
    b._djBg = bg

    local fs = b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    fs:SetPoint("LEFT", 6, 0)
    fs:SetPoint("RIGHT", -6, 0)
    fs:SetHeight(14)
    fs:SetJustifyH("CENTER")
    b._djLabel = fs

    function b:SetText(txt) self._djLabel:SetText(tostring(txt or "")) end
    function b:GetText() return self._djLabel:GetText() end
    function b:GetFontString() return self._djLabel end
    function b:LockHighlight() self._djLocked = true; paintUtilityPill(self) end
    function b:UnlockHighlight() self._djLocked = false; paintUtilityPill(self) end

    b:HookScript("OnEnter", function(self) self._djHovered = true; paintUtilityPill(self) end)
    b:HookScript("OnLeave", function(self) self._djHovered = false; paintUtilityPill(self) end)
    paintUtilityPill(b)
    return b
end

-- Recessed Toolbar Strip Backdrop & Vertical Group Divider for secondary view filters
function UI:StyleFilterToolbar(frame)
    if frame._djToolbarStyled then return frame end
    frame._djToolbarStyled = true
    local edge = frame:CreateTexture(nil, "BACKGROUND")
    edge:SetTexture("Interface\\Buttons\\WHITE8X8")
    edge:SetAllPoints()
    edge:SetVertexColor(0.32, 0.26, 0.16, 0.72)

    local fill = frame:CreateTexture(nil, "BORDER")
    fill:SetTexture("Interface\\Buttons\\WHITE8X8")
    fill:SetPoint("TOPLEFT", 1, -1)
    fill:SetPoint("BOTTOMRIGHT", -1, 1)
    fill:SetVertexColor(0.048, 0.044, 0.038, 0.92)
    return frame
end

function UI:ToolbarDivider(parent, point, x, y, height)
    local div = parent:CreateTexture(nil, "ARTWORK")
    div:SetTexture("Interface\\Buttons\\WHITE8X8")
    div:SetSize(1, height or 18)
    div:SetPoint(point or "LEFT", parent, point or "LEFT", x or 0, y or 0)
    div:SetVertexColor(0.46, 0.36, 0.20, 0.58)
    return div
end

function UI:IsFavourite(key)
    return DJ.db and DJ.db.favourites and DJ.db.favourites[key] == true or false
end

function UI:ToggleFavourite(key)
    if not DJ.db or not key then return end
    DJ.db.favourites = DJ.db.favourites or {}
    DJ.db.autoFavourites = DJ.db.autoFavourites or {}
    if DJ.db.favourites[key] then
        DJ.db.favourites[key] = nil
        DJ.db.autoFavourites[key] = nil
    else
        DJ.db.favourites[key] = true
        DJ.db.autoFavourites[key] = nil
    end
    if DJ.LootFilter then DJ.LootFilter._cachedSearchSig = nil end
    self:Refresh()
end

function UI:FavouriteTooltipInfo(key)
    local isFav = self:IsFavourite(key)
    local isAuto = isFav and DJ.db and DJ.db.autoFavourites and DJ.db.autoFavourites[key] == true
    local wlItems = DJ.Wishlist and DJ.Wishlist:GetDungeonItems(key) or nil
    local wlCount = wlItems and #wlItems or 0
    local title = isFav and L["Favourite Instance"] or L["Add to Favourites"]
    local lines = {}
    if isAuto then
        lines[#lines + 1] = L["Auto-starred by your Wishlist. Click to remove from Favourites (keeps Wishlist items)."]
    elseif isFav then
        lines[#lines + 1] = L["Click to remove this instance from Favourites."]
    else
        lines[#lines + 1] = L["Click to star this instance for quick filtering in Overview."]
    end
    if wlCount > 0 then
        lines[#lines + 1] = "|cffffd100" .. DJ:F("Wishlist items here ({1}):", wlCount) .. "|r"
        for i = 1, math.min(5, wlCount) do
            lines[#lines + 1] = "  • " .. DJ:ItemName(wlItems[i])
        end
        if wlCount > 5 then
            lines[#lines + 1] = "  " .. DJ:F("...and {1} more", wlCount - 5)
        end
    end
    return title, table.concat(lines, "\n")
end

local function onWishStarEnter(self)
    if self.tex then
        self.tex:SetVertexColor(1.0, 0.90, 0.32, 1.0)
        self:SetAlpha(1.0)
    end
    if not GameTooltip then return end
    local id = self._djWishItemID
    local wished = id and DJ.Wishlist and DJ.Wishlist:Has(id)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    if wished then
        GameTooltip:SetText(L["In Wishlist"], 1, 0.85, 0.25)
        GameTooltip:AddLine(L["Click to remove from Wishlist."], 0.90, 0.88, 0.82, true)
    else
        GameTooltip:SetText(L["Add to Wishlist"], 1, 0.85, 0.25)
        if self._djWishIsDungeon then
            GameTooltip:AddLine(L["Save this item to your Wishlist and automatically star its instance in Favourites."], 0.90, 0.88, 0.82, true)
        else
            GameTooltip:AddLine(L["Save this item to your Wishlist for quick access."], 0.90, 0.88, 0.82, true)
        end
    end
    GameTooltip:Show()
end

local function onWishStarLeave(self)
    if GameTooltip then GameTooltip:Hide() end
    UI:PaintWishStar(self, self._djWishActive)
end

function UI:CreateWishStarButton(parent, size)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(size or 20, size or 20)
    b.tex = b:CreateTexture(nil, "OVERLAY")
    b.tex:SetAllPoints()
    b.tex:SetTexture(MEDIA .. "FavouriteStar")
    b:SetScript("OnEnter", onWishStarEnter)
    b:SetScript("OnLeave", onWishStarLeave)
    return b
end

function UI:PaintWishStar(btn, isWished)
    if not btn or not btn.tex then return end
    btn._djWishActive = isWished and true or false
    if btn._djWishActive then
        btn.tex:SetVertexColor(1.0, 0.85, 0.20, 1.0)
        btn:SetAlpha(1.0)
    else
        btn.tex:SetVertexColor(0.85, 0.78, 0.60, 0.36)
        btn:SetAlpha(0.75)
    end
end

local function onWidgetTipEnter(self)
    local title = self._djTipTitle
    if not title or title == "" then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText(title, 1, 0.82, 0)
    local body = self._djTipBody
    if body and body ~= "" then GameTooltip:AddLine(body, 1, 1, 1, true) end
    GameTooltip:Show()
end

local function onWidgetTipLeave(self)
    if self._djTipTitle and self._djTipTitle ~= "" then
        GameTooltip:Hide()
    end
end

function UI:Tooltip(frame, title, body)
    frame._djTipTitle = title
    frame._djTipBody = body
    if not frame._djTipHooked then
        frame._djTipHooked = true
        frame:HookScript("OnEnter", onWidgetTipEnter)
        frame:HookScript("OnLeave", onWidgetTipLeave)
    end
end

function UI:ClearTooltip(frame)
    if not frame then return end
    frame._djTipTitle = nil
    frame._djTipBody = nil
end

function UI:Money(copper)
    copper = math.max(0, math.floor(tonumber(copper) or 0))
    local gold = math.floor(copper / 10000)
    local silver = math.floor((copper % 10000) / 100)
    local bronze = copper % 100
    local parts = {}
    if gold > 0 then parts[#parts + 1] = gold .. "|TInterface\\MoneyFrame\\UI-GoldIcon:14:14:2:0|t" end
    if silver > 0 then parts[#parts + 1] = silver .. "|TInterface\\MoneyFrame\\UI-SilverIcon:14:14:2:0|t" end
    if bronze > 0 or #parts == 0 then parts[#parts + 1] = bronze .. "|TInterface\\MoneyFrame\\UI-CopperIcon:14:14:2:0|t" end
    return table.concat(parts, " ")
end

function UI:ItemIcon(itemID)
    if not itemID or itemID == 0 then return "Interface\\Icons\\INV_Misc_QuestionMark" end
    local icon = GetItemIcon and GetItemIcon(itemID)
    return icon or "Interface\\Icons\\INV_Misc_QuestionMark"
end

function UI:RewardIcons(page, list)
    if not list or #list == 0 then return end
    local size = 30
    local startX = page.questDetails and 16 or 8
    local maxRight = page.width - 16
    local x = startX
    for _, item in ipairs(list) do
        if x + size > maxRight and x > startX then
            x = startX
            page.y = page.y + size + 6
        end
        local btn = self:Take(page, "rewardicon", function(parent)
            local b = CreateFrame("Button", nil, parent)
            b.border = b:CreateTexture(nil, "BACKGROUND")
            b.border:SetTexture("Interface\\Buttons\\WHITE8X8")
            b.border:SetAllPoints()
            b.border:SetVertexColor(0.55, 0.44, 0.22, 0.9)
            b.icon = b:CreateTexture(nil, "ARTWORK")
            b.icon:SetPoint("TOPLEFT", 1, -1)
            b.icon:SetPoint("BOTTOMRIGHT", -1, 1)
            b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            b:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
            return b
        end)
        btn:SetSize(size, size)
        btn:SetPoint("TOPLEFT", x, -page.y)
        btn.icon:SetTexture(item.texture or (item.itemID and self:ItemIcon(item.itemID)))
        DJ.ClassFilter:Apply(btn.icon, item.itemID, item)
        if item.itemID then
            Compat.BindItemButton(btn, item)
        else
            self:Tooltip(btn, Tr(item.name), "")
        end
        x = x + size + 6
    end
    page.y = page.y + size + 10
end

local function onBossLootWishClick(self)
    local id = self._djWishItemID
    if not id or not DJ.Wishlist then return end
    DJ.Wishlist:Toggle(id, {
        dungeonKey = self._djWishDungeonKey,
        mode = self._djWishMode,
        bossName = self._djWishBossName,
    })
end

-- Item plates in the Encounter Journal style: two flat textures instead of a 9-slice SetBackdrop
-- Supports 1-column (standard split pane) and 2-column grid (wide loot mode via lootCtx.columns = 2).
function UI:LootIcons(page, list, lootCtx)
    if not list or #list == 0 then return end
    local faction = DJ.Engine and DJ.Engine.Faction and DJ.Engine:Faction()
    local lf = DJ.LootFilter and DJ.LootFilter:Settings()
    local hideUnmatched = lf and lf.enabled and lf.mode == "hide"
    local factionCount, drawnCount = 0, 0
    local cols = (lootCtx and lootCtx.columns == 2) and 2 or 1
    local colGap = 8
    local padX = 10
    local rowW = (cols == 2) and math.floor((page.width - padX * 2 - colGap) / 2) or (page.width - 20)
    local rowH = (cols == 2) and 44 or 40
    local startY = page.y

    for _, item in ipairs(list) do
        if not (item.faction and faction and item.faction ~= faction) then
            factionCount = factionCount + 1
            local matched = (not lf or not lf.enabled) or DJ.LootFilter:Matches(item.itemID, item)
            if not (hideUnmatched and not matched) then
                local btn = self:Take(page, "lootIcon", function(parent)
                    local b = CreateFrame("Button", nil, parent)
                    -- Flat 2-texture bronze card (far fewer quads than SetBackdrop)
                    b.edge = b:CreateTexture(nil, "BACKGROUND")
                    b.edge:SetTexture("Interface\\Buttons\\WHITE8X8")
                    b.edge:SetAllPoints()

                    b.fill = b:CreateTexture(nil, "BORDER")
                    b.fill:SetTexture("Interface\\Buttons\\WHITE8X8")
                    b.fill:SetPoint("TOPLEFT", 1, -1)
                    b.fill:SetPoint("BOTTOMRIGHT", -1, 1)

                    b.iconBorder = b:CreateTexture(nil, "ARTWORK")
                    b.iconBorder:SetTexture("Interface\\Buttons\\WHITE8X8")
                    b.iconBorder:SetSize(32, 32)
                    b.iconBorder:SetPoint("LEFT", 6, 0)

                    b.icon = b:CreateTexture(nil, "OVERLAY")
                    b.icon:SetPoint("TOPLEFT", b.iconBorder, "TOPLEFT", 1, -1)
                    b.icon:SetPoint("BOTTOMRIGHT", b.iconBorder, "BOTTOMRIGHT", -1, 1)
                    b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

                    b.nameText = b:CreateFontString(nil, "OVERLAY", "GameFontNormal")
                    b.nameText:SetPoint("TOPLEFT", b.iconBorder, "TOPRIGHT", 8, -1)
                    b.nameText:SetHeight(15)
                    b.nameText:SetJustifyH("LEFT")

                    b.subText = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                    b.subText:SetPoint("BOTTOMLEFT", b.iconBorder, "BOTTOMRIGHT", 8, 1)
                    b.subText:SetHeight(13)
                    b.subText:SetJustifyH("LEFT")

                    b.bisTag = b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                    b.bisTag:SetPoint("TOPRIGHT", -30, -5)
                    b.bisTag:SetJustifyH("RIGHT")

                    b.wishBtn = UI:CreateWishStarButton(b, 20)
                    b.wishBtn:SetPoint("RIGHT", -6, 0)
                    b.wishBtn:SetScript("OnClick", onBossLootWishClick)

                    b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
                    return b
                end)

                local colIdx = (cols == 2) and (drawnCount % 2) or 0
                local rowIdx = (cols == 2) and math.floor(drawnCount / 2) or drawnCount
                local xLeft = padX + colIdx * (rowW + colGap)
                local yTop = startY + rowIdx * (rowH + 4)
                btn:SetSize(rowW, rowH)
                btn:SetPoint("TOPLEFT", xLeft, -yTop)
                self:TrackCull(page, btn, yTop, yTop + rowH)

                local id = item.itemID
                local q = item.quality or 3
                local qb = QUALITY_BORDER[q] or QUALITY_BORDER[3]
                local bisBadge, hasBisVar
                if DJ.LootFilter and DJ.LootFilter.BiSBadgeText then
                    bisBadge, hasBisVar = DJ.LootFilter:BiSBadgeText(id, false)
                end
                local isBiS = (bisBadge ~= nil)
                local isWished = (id and id > 0 and DJ.Wishlist and DJ.Wishlist:Has(id)) or false

                if isBiS then
                    btn.fill:SetVertexColor(0.16, 0.12, 0.05, 0.96)
                    btn.edge:SetVertexColor(0.95, 0.76, 0.22, 0.95)
                    btn.iconBorder:SetVertexColor(1.0, 0.82, 0.15, 1)
                    if cols == 2 then
                        btn.bisTag:Hide()
                    else
                        btn.bisTag:SetText(bisBadge)
                        btn.bisTag:Show()
                    end
                elseif isWished then
                    btn.fill:SetVertexColor(0.13, 0.11, 0.055, 0.96)
                    btn.edge:SetVertexColor(0.84, 0.68, 0.24, 0.95)
                    btn.iconBorder:SetVertexColor(qb[1], qb[2], qb[3], 0.96)
                    btn.bisTag:Hide()
                else
                    btn.fill:SetVertexColor(0.092, 0.074, 0.052, 0.94)
                    btn.edge:SetVertexColor(0.32, 0.24, 0.13, 0.90)
                    btn.iconBorder:SetVertexColor(qb[1], qb[2], qb[3], 0.90)
                    btn.bisTag:Hide()
                end

                btn.wishBtn:SetFrameLevel(btn:GetFrameLevel() + 4)
                btn.wishBtn._djWishItemID = id
                btn.wishBtn._djWishDungeonKey = lootCtx and lootCtx.dungeonKey or self.selectedDungeon
                btn.wishBtn._djWishMode = lootCtx and lootCtx.mode or nil
                btn.wishBtn._djWishBossName = lootCtx and lootCtx.bossName or nil
                btn.wishBtn._djWishIsDungeon = true
                Compat.SetShown(btn.wishBtn, id and id > 0)
                self:PaintWishStar(btn.wishBtn, isWished)

                btn.icon:SetTexture(self:ItemIcon(id))
                DJ.ClassFilter:Apply(btn.icon, id, item)

                local dispName = DJ:ItemName(id, item.name)
                local dimmed = (lf and lf.enabled and lf.mode == "dim" and not matched)
                local qHex = dimmed and "|cff777777" or (QUALITY_HEX[q] or "|cffffffff")
                if cols == 2 then
                    btn.nameText:SetWidth(rowW - 76)
                else
                    btn.nameText:SetWidth(rowW - (hasBisVar and 166 or (isBiS and 106 or 76)))
                end
                btn.nameText:SetText(qHex .. dispName .. "|r")

                local metaParts = {}
                if cols == 2 and isBiS then
                    metaParts[#metaParts + 1] = bisBadge
                end
                if item.slot and item.slot ~= "" then
                    metaParts[#metaParts + 1] = Tr(item.slot)
                end
                local tuple = id and DJ.Data and DJ.Data.itemMeta and DJ.Data.itemMeta[id]
                local ilvl = tuple and tuple[4] or 0
                local req = tuple and tuple[5] or 0
                local effReq = DJ.LootFilter and DJ.LootFilter:EstimateReqLevel(req, ilvl) or req
                if effReq and effReq > 0 and not (cols == 2 and isBiS) then
                    metaParts[#metaParts + 1] = DJ:F("Lv {1}", effReq)
                end
                if ilvl > 0 then
                    metaParts[#metaParts + 1] = "iLvl " .. ilvl
                end
                if item.dropRate and item.dropRate ~= "" then
                    metaParts[#metaParts + 1] = item.dropRate
                end
                if item.note and item.note ~= "" then
                    metaParts[#metaParts + 1] = "|cffffa840" .. Tr(item.note) .. "|r"
                end
                btn.subText:SetWidth(rowW - 78)
                btn.subText:SetTextColor(dimmed and 0.45 or 0.78, dimmed and 0.45 or 0.72, dimmed and 0.45 or 0.58)
                btn.subText:SetText(table.concat(metaParts, (cols == 2) and " • " or "  •  "))

                Compat.BindItemButton(btn, item)
                drawnCount = drawnCount + 1
            end
        end
    end
    if drawnCount > 0 then
        local numRows = (cols == 2) and math.ceil(drawnCount / 2) or drawnCount
        page.y = startY + numRows * (rowH + 4) + 4
    elseif factionCount > 0 and hideUnmatched then
        self:Text(page, L["No matching loot for current filter."], "GameFontDisableSmall", {0.58, 0.54, 0.48})
    end
end

function UI:ActiveLootMode(key)
    local d = DJ.Data and DJ.Data:GetDungeon(key)
    local modes = (d and d.modes) or {"normal"}
    local saved = DJ.db and DJ.db.lootMode and DJ.db.lootMode[key]
    for _, m in ipairs(modes) do
        if m == saved then return m, modes end
    end
    return modes[1] or "normal", modes
end

function UI:SetLootMode(key, mode)
    if DJ.db then
        DJ.db.lootMode = DJ.db.lootMode or {}
        DJ.db.lootMode[key] = mode
    end
    self:Refresh()
end

function UI:IsWideLootMode()
    return DJ.db and DJ.db.filters and DJ.db.filters.wideLoot == true
end

function UI:SetWideLootMode(enabled)
    if DJ.db and DJ.db.filters then
        DJ.db.filters.wideLoot = enabled == true
    end
    self:Refresh()
end

function UI:BossLevelText(boss)
    if boss.trash then
        return L["Loot dropped by various trash mobs"]
    elseif boss.level == "??" then
        return L["Boss (??)"]
    elseif boss.level then
        return DJ:F("Level {1}", boss.level)
    end
    return L["Level unknown"]
end

function UI:BossLootSummary(boss, activeMode)
    local loot = DJ.LootFilter.ResolveBossLoot(boss, activeMode)
    if not loot and boss.heroicOnly and (activeMode == "normal" or activeMode == "10N" or activeMode == "25N") then
        return nil
    end
    local faction = DJ.Engine and DJ.Engine.Faction and DJ.Engine:Faction()
    local lf = DJ.LootFilter and DJ.LootFilter:Settings()
    local filterOn = lf and lf.enabled == true
    local total, matched, bisCount, wishCount = 0, 0, 0, 0
    for _, item in ipairs(loot or {}) do
        if not (item.faction and faction and item.faction ~= faction) then
            total = total + 1
            local id = item.itemID
            if not filterOn or DJ.LootFilter:Matches(id, item) then
                matched = matched + 1
            end
            if id and id > 0 then
                if DJ.LootFilter and DJ.LootFilter.BiSBadgeText and DJ.LootFilter:BiSBadgeText(id, false) then
                    bisCount = bisCount + 1
                end
                if DJ.Wishlist and DJ.Wishlist:Has(id) then
                    wishCount = wishCount + 1
                end
            end
        end
    end
    return {
        loot = loot,
        total = total,
        matched = matched,
        filterOn = filterOn,
        bisCount = bisCount,
        wishCount = wishCount,
    }
end

function UI:VisibleBossEntries(key, activeMode)
    local companion = DJ.Data.companion and DJ.Data.companion[key]
    local out = {}
    if not companion or not companion.bosses then return out end
    for bi, boss in ipairs(companion.bosses) do
        local stats = self:BossLootSummary(boss, activeMode)
        if stats then
            out[#out + 1] = { bi = bi, boss = boss, stats = stats }
        end
    end
    return out
end

-- Returns chosen bossIndex (> 0), 0 ("All Bosses" explicit in wide mode), or nil ("All" in standard mode).
function UI:ResolveSelectedBoss(key, visible, preferFirst)
    if not visible or #visible == 0 then return nil end
    self.selectedBoss = self.selectedBoss or {}
    local raw = self.selectedBoss[key]
    if raw == 0 then
        return preferFirst and 0 or nil
    end
    if type(raw) == "number" and raw > 0 then
        for _, v in ipairs(visible) do
            if v.bi == raw then return raw end
        end
    end
    if preferFirst then
        return visible[1].bi
    end
    return nil
end

function UI:ShowBossTooltip(owner, boss, stats, hintText)
    if not boss then return end
    GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
    local suffix = ""
    if boss.rare then suffix = " (" .. L["Rare"] .. ")"
    elseif boss.heroicOnly then suffix = " (" .. L["Heroic Only"] .. ")" end
    GameTooltip:SetText(Tr(boss.name) .. suffix, 1, 0.84, 0.28)
    GameTooltip:AddLine(self:BossLevelText(boss), 0.85, 0.82, 0.74, true)
    if stats then
        if stats.filterOn then
            GameTooltip:AddLine(DJ:F("Matching: {1} / {2}", stats.matched, stats.total),
                stats.matched > 0 and 0.36 or 0.58, stats.matched > 0 and 0.94 or 0.55, stats.matched > 0 and 0.48 or 0.50)
        elseif stats.total > 0 then
            GameTooltip:AddLine(DJ:F("{1} drops", stats.total), 0.92, 0.88, 0.78)
        end
        if stats.bisCount > 0 then
            GameTooltip:AddLine(DJ:F("BiS: {1}", stats.bisCount), 1.0, 0.84, 0.22)
        end
        if stats.wishCount > 0 then
            GameTooltip:AddLine("|TInterface\\AddOns\\DungeonJourney\\Media\\FavouriteStar:11:11:0:0|t " .. DJ:F("Wishlist: {1}", stats.wishCount), 1.0, 0.85, 0.25)
        end
    end
    if hintText and hintText ~= "" then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(hintText, 0.35, 0.95, 0.48)
    end
    GameTooltip:Show()
end

local BOSS_PORTRAIT_SIZE = 42

local function onBossRowEnter(self)
    if not self._djBoss then return end
    local hint = self._djCollapsible and L["Click: Collapse or expand loot"] or nil
    UI:ShowBossTooltip(self, self._djBoss, self._djStats, hint)
end

local function onBossRowLeave()
    GameTooltip:Hide()
end

function UI:BossEntry(page, boss, activeMode, dungeonKey, opts)
    opts = opts or {}
    local stats = opts.stats or self:BossLootSummary(boss, activeMode)
    if not stats then return end
    local loot = stats.loot
    local collapsible = opts.collapsible == true
    local collapsed = collapsible and opts.collapsed == true

    page.snapRows[#page.snapRows + 1] = page.y
    local row = self:Take(page, "bossEntry", function(parent)
        local b = CreateFrame("Button", nil, parent)
        b:EnableMouse(true)
        b.edge = b:CreateTexture(nil, "BACKGROUND")
        b.edge:SetTexture("Interface\\Buttons\\WHITE8X8")
        b.edge:SetAllPoints()
        b.edge:SetVertexColor(0.55, 0.42, 0.20, 0.95)
        b.fill = b:CreateTexture(nil, "BORDER")
        b.fill:SetTexture("Interface\\Buttons\\WHITE8X8")
        b.fill:SetPoint("TOPLEFT", 1, -1)
        b.fill:SetPoint("BOTTOMRIGHT", -1, 1)
        b.fill:SetVertexColor(0.14, 0.10, 0.055, 0.95)

        b.icon = b:CreateTexture(nil, "ARTWORK")
        b.icon:SetSize(BOSS_PORTRAIT_SIZE, BOSS_PORTRAIT_SIZE)
        b.icon:SetPoint("LEFT", 8, 0)

        b.ring = b:CreateTexture(nil, "OVERLAY")
        b.ring:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
        b.ring:SetTexCoord(0, 0.574, 0, 0.574)
        b.ring:SetSize(BOSS_PORTRAIT_SIZE * 1.56, BOSS_PORTRAIT_SIZE * 1.56)
        b.ring:SetPoint("CENTER", b.icon, "CENTER")

        b.title = b:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        b.title:SetJustifyH("LEFT")
        b.sub = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        b.sub:SetJustifyH("LEFT")

        b.chevron = b:CreateTexture(nil, "OVERLAY")
        b.chevron:SetPoint("RIGHT", -9, 0)
        b.chevron:SetSize(12, 12)

        b.metaText = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        b.metaText:SetJustifyH("RIGHT")

        b.wishPip = b:CreateTexture(nil, "OVERLAY")
        b.wishPip:SetSize(13, 13)
        b.wishPip:SetTexture("Interface\\AddOns\\DungeonJourney\\Media\\FavouriteStar")
        b.wishPip:SetVertexColor(1.0, 0.85, 0.20, 1.0)

        b.hl = b:CreateTexture(nil, "HIGHLIGHT")
        b.hl:SetTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
        if b.hl.SetBlendMode then b.hl:SetBlendMode("ADD") end
        b.hl:SetAllPoints()
        b:SetScript("OnEnter", onBossRowEnter)
        b:SetScript("OnLeave", onBossRowLeave)
        return b
    end)

    row.title:SetFont(DJ:Font("Fonts\\MORPHEUS.TTF"), 15, "OUTLINE")
    row:ClearAllPoints()
    row:SetPoint("TOPLEFT", 8, -page.y)
    row:SetSize(page.width - 18, 52)
    self:TrackCull(page, row, page.y, page.y + 52)

    if collapsed then
        row.fill:SetVertexColor(0.105, 0.078, 0.044, 0.94)
        row.edge:SetVertexColor(0.42, 0.32, 0.16, 0.90)
    else
        row.fill:SetVertexColor(0.14, 0.10, 0.055, 0.95)
        row.edge:SetVertexColor(0.55, 0.42, 0.20, 0.95)
    end

    local rightReserve = collapsible and 96 or 76
    if stats.wishCount > 0 then rightReserve = rightReserve + 16 end
    local textWidth = math.max(120, page.width - 18 - BOSS_PORTRAIT_SIZE - 26 - rightReserve)
    row.title:ClearAllPoints()
    row.title:SetPoint("TOPLEFT", BOSS_PORTRAIT_SIZE + 18, -8)
    row.title:SetWidth(textWidth)
    row.sub:ClearAllPoints()
    row.sub:SetPoint("TOPLEFT", row.title, "BOTTOMLEFT", 0, -3)
    row.sub:SetWidth(textWidth)

    Compat.SetShown(row.chevron, collapsible)
    if collapsible then
        if collapsed then
            row.chevron:SetTexture("Interface\\ChatFrame\\ChatFrameExpandArrow")
            row.chevron:SetTexCoord(0, 1, 0, 1)
            row.chevron:SetSize(13, 13)
            row.chevron:SetVertexColor(0.86, 0.78, 0.56, 0.92)
        else
            row.chevron:SetTexture("Interface\\Buttons\\UI-SortArrow")
            row.chevron:SetTexCoord(0, 0.5625, 0, 1.0)
            row.chevron:SetSize(10, 8)
            row.chevron:SetVertexColor(1.00, 0.84, 0.30, 1.0)
        end
    end

    row.metaText:ClearAllPoints()
    row.metaText:SetPoint("RIGHT", row, "RIGHT", collapsible and -24 or -12, 0)
    if stats.filterOn then
        local c = stats.matched > 0 and "|cff58f078" or "|cff78746c"
        row.metaText:SetText(c .. stats.matched .. "|r|cff9a907c/" .. stats.total .. "|r")
    else
        row.metaText:SetText("|cffb8ae98" .. DJ:F("{1} drops", stats.total) .. "|r")
    end

    Compat.SetShown(row.wishPip, stats.wishCount > 0)
    if stats.wishCount > 0 then
        row.wishPip:ClearAllPoints()
        row.wishPip:SetPoint("RIGHT", row.metaText, "LEFT", -5, 0)
    end

    local iconPath, isRound = DJ.BossArt:IconForBoss(boss)
    row.icon:SetTexture(iconPath)
    if isRound then
        row.icon:SetTexCoord(0, 1, 0, 1)
    else
        row.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    end
    row.icon:SetVertexColor(1, 1, 1, 1)

    local suffix = ""
    if boss.rare then suffix = "  |cffffd100(" .. L["Rare"] .. ")|r"
    elseif boss.heroicOnly then suffix = "  |cffff8040(" .. L["Heroic Only"] .. ")|r" end
    row.title:SetText(Tr(boss.name) .. suffix)
    row.title:SetTextColor(1.00, 0.86, 0.36)

    local levelText = self:BossLevelText(boss)
    row.sub:SetText(levelText)
    row.sub:SetTextColor(0.84, 0.78, 0.66)
    row._djBoss = boss
    row._djStats = stats
    row._djLevelText = levelText
    row._djCollapsible = collapsible
    if row.hl then row.hl:SetAlpha(collapsible and 0.85 or 0) end
    if collapsible and opts.onToggle then
        row:SetScript("OnClick", opts.onToggle)
    else
        row:SetScript("OnClick", nil)
    end

    page.y = page.y + 56

    if not collapsed then
        if loot and #loot > 0 then
            self:LootIcons(page, loot, {
                dungeonKey = dungeonKey or self.selectedDungeon,
                mode = activeMode,
                bossName = boss.name,
                columns = opts.columns or 1,
            })
        else
            self:Text(page, L["No loot for this difficulty."], "GameFontDisableSmall")
        end
        page.y = page.y + 6
    end
end

local function updateBossRailScroll(rail, forceViewH)
    if not rail or not rail.scroll or not rail.content then return end
    local viewH = forceViewH or (rail.scroll:GetHeight() or 0)
    if viewH < 1 then viewH = rail._expectedViewH or 434 end
    local maxOffset = math.max(0, math.floor((rail.content:GetHeight() or 0) - viewH + 0.5))
    local clamped = math.floor(math.max(0, math.min(maxOffset, rail.scroll:GetVerticalScroll() or 0)) + 0.5)
    rail.scroll:SetVerticalScroll(clamped)
    local canScroll = maxOffset > 0
    Compat.SetShown(rail.up, canScroll)
    Compat.SetShown(rail.down, canScroll)
    Compat.SetEnabled(rail.up, canScroll and clamped > 0)
    Compat.SetEnabled(rail.down, canScroll and clamped < maxOffset)
end

-- Vertical boss portrait rail along the left edge of the Bosses & Loot pane.
function UI:EnsureBossRail(page)
    if page.bossRail then return page.bossRail end
    local rail = CreateFrame("Frame", "DungeonJourneyBossRail", page.frame)
    rail:SetPoint("TOPLEFT", 4, -4)
    rail:SetPoint("BOTTOMLEFT", 4, 4)
    rail:SetWidth(40)
    rail:SetFrameLevel(page.frame:GetFrameLevel() + 12)

    rail.bg = rail:CreateTexture(nil, "BACKGROUND")
    rail.bg:SetTexture("Interface\\Buttons\\WHITE8X8")
    rail.bg:SetAllPoints()
    rail.bg:SetVertexColor(0.048, 0.040, 0.030, 0.96)

    rail.divider = rail:CreateTexture(nil, "OVERLAY")
    rail.divider:SetTexture("Interface\\Buttons\\WHITE8X8")
    rail.divider:SetWidth(1)
    rail.divider:SetPoint("TOPRIGHT", 0, -2)
    rail.divider:SetPoint("BOTTOMRIGHT", 0, 2)
    rail.divider:SetVertexColor(0.52, 0.40, 0.20, 0.85)

    rail.allBtn = self:FilterPill(rail, 32, 22)
    rail.allBtn:SetPoint("TOP", rail, "TOP", -1, -6)

    rail.sep = rail:CreateTexture(nil, "ARTWORK")
    rail.sep:SetTexture("Interface\\Buttons\\WHITE8X8")
    rail.sep:SetSize(28, 1)
    rail.sep:SetPoint("TOP", rail, "TOP", -1, -32)
    rail.sep:SetVertexColor(0.46, 0.35, 0.18, 0.70)

    rail.up = CreateFrame("Button", nil, rail, "UIPanelScrollUpButtonTemplate")
    rail.up:SetPoint("TOP", rail, "TOP", -1, -36)
    rail.up:SetScript("OnClick", function()
        UI:ScrollBy(rail.scroll, rail.content, -64)
        updateBossRailScroll(rail)
    end)

    rail.down = CreateFrame("Button", nil, rail, "UIPanelScrollDownButtonTemplate")
    rail.down:SetPoint("BOTTOM", rail, "BOTTOM", -1, 5)
    rail.down:SetScript("OnClick", function()
        UI:ScrollBy(rail.scroll, rail.content, 64)
        updateBossRailScroll(rail)
    end)

    rail.scroll = CreateFrame("ScrollFrame", "DungeonJourneyBossRailScroll", rail)
    rail.scroll:SetPoint("TOPLEFT", 1, -36)
    rail.scroll:SetPoint("BOTTOMRIGHT", -2, 6)
    rail.content = CreateFrame("Frame", nil, rail.scroll)
    rail.content:SetSize(37, 1)
    rail.scroll:SetScrollChild(rail.content)
    rail.scroll:EnableMouseWheel(true)
    rail.scroll:SetScript("OnMouseWheel", function(_, delta)
        UI:ScrollBy(rail.scroll, rail.content, -delta * 64)
        updateBossRailScroll(rail)
    end)
    rail.scroll:SetScript("OnSizeChanged", function() updateBossRailScroll(rail) end)
    rail:EnableMouseWheel(true)
    rail:SetScript("OnMouseWheel", function(_, delta)
        UI:ScrollBy(rail.scroll, rail.content, -delta * 64)
        updateBossRailScroll(rail)
    end)
    rail.tiles = {}
    rail.tileOffsets = {}
    page.bossRail = rail
    return rail
end

function UI:RenderBossRail(page, key, visible, selBoss)
    if not page or not page.frame or not visible or #visible < 2 then
        if page and page.bossRail then page.bossRail:Hide() end
        return nil, nil
    end
    local rail = self:EnsureBossRail(page)
    rail:SetFrameLevel(page.frame:GetFrameLevel() + 12)
    rail:Show()

    rail.allBtn:SetText(L["All"])
    if not selBoss then rail.allBtn:LockHighlight() else rail.allBtn:UnlockHighlight() end
    rail.allBtn:SetScript("OnClick", function()
        UI.selectedBoss = UI.selectedBoss or {}
        UI.selectedBoss[key] = nil
        if UI.detailPane and UI.detailPane.scroll then
            local dBar = _G["DungeonJourneyDetailScrollScrollBar"]
            if dBar and dBar.SetValue then dBar:SetValue(0) end
            UI.detailPane.scroll:SetVerticalScroll(0)
        end
        UI:Refresh()
    end)
    self:Tooltip(rail.allBtn, DJ:F("All Bosses ({1})", #visible), L["Click: Show all bosses"])

    local tileS = 28
    local gap = 4
    local step = tileS + gap
    local topPad = 2
    local contentH = math.max(1, topPad + #visible * step - gap + 4)
    local railH = (rail.GetHeight and rail:GetHeight()) or 0
    if railH < 100 or railH > 600 then railH = 510 end
    local needScroll = contentH > (railH - 42)
    rail._expectedViewH = needScroll and (railH - 78) or (railH - 42)
    rail.scroll:ClearAllPoints()
    if needScroll then
        rail.scroll:SetPoint("TOPLEFT", 1, -54)
        rail.scroll:SetPoint("BOTTOMRIGHT", -2, 24)
    else
        rail.scroll:SetPoint("TOPLEFT", 1, -36)
        rail.scroll:SetPoint("BOTTOMRIGHT", -2, 6)
    end
    rail.content:SetHeight(contentH)
    rail.tileOffsets = {}

    local selVisIdx, selEntry
    for idx, entry in ipairs(visible) do
        local isSel = (selBoss == entry.bi)
        if isSel then selVisIdx, selEntry = idx, entry end
        local yOff = topPad + (idx - 1) * step
        rail.tileOffsets[entry.bi] = yOff

        local tile = rail.tiles[idx]
        if not tile then
            tile = CreateFrame("Button", nil, rail.content)
            tile:SetSize(tileS, tileS)
            tile.edge = tile:CreateTexture(nil, "BACKGROUND")
            tile.edge:SetTexture("Interface\\Buttons\\WHITE8X8")
            tile.edge:SetAllPoints()

            tile.bg = tile:CreateTexture(nil, "BORDER")
            tile.bg:SetTexture("Interface\\Buttons\\WHITE8X8")
            tile.bg:SetPoint("TOPLEFT", 1, -1)
            tile.bg:SetPoint("BOTTOMRIGHT", -1, 1)
            tile.bg:SetVertexColor(0.06, 0.05, 0.04, 0.96)

            tile.icon = tile:CreateTexture(nil, "ARTWORK")
            tile.icon:SetPoint("TOPLEFT", 2, -2)
            tile.icon:SetPoint("BOTTOMRIGHT", -2, 2)

            tile.wishPip = tile:CreateTexture(nil, "OVERLAY")
            tile.wishPip:SetSize(10, 10)
            tile.wishPip:SetPoint("TOPRIGHT", 2, 2)
            tile.wishPip:SetTexture("Interface\\AddOns\\DungeonJourney\\Media\\FavouriteStar")
            tile.wishPip:SetVertexColor(1.0, 0.85, 0.20, 1.0)

            tile.dotBg = tile:CreateTexture(nil, "OVERLAY")
            tile.dotBg:SetSize(7, 7)
            tile.dotBg:SetPoint("BOTTOMRIGHT", -1, 1)
            tile.dotBg:SetTexture("Interface\\Buttons\\WHITE8X8")
            tile.dotBg:SetVertexColor(0.05, 0.04, 0.03, 0.95)

            tile.dot = tile:CreateTexture(nil, "OVERLAY")
            tile.dot:SetSize(5, 5)
            tile.dot:SetPoint("CENTER", tile.dotBg, "CENTER", 0, 0)
            tile.dot:SetTexture("Interface\\Buttons\\WHITE8X8")

            tile:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
            tile:EnableMouseWheel(true)
            tile:SetScript("OnMouseWheel", function(_, delta)
                UI:ScrollBy(rail.scroll, rail.content, -delta * 64)
                updateBossRailScroll(rail)
            end)
            tile:SetScript("OnEnter", function(btn)
                UI:ShowBossTooltip(btn, btn._djBoss, btn._djStats,
                    btn._djSelected and L["Click: Show all bosses"] or L["Click: Show only this boss"])
            end)
            tile:SetScript("OnLeave", onBossRowLeave)
            rail.tiles[idx] = tile
        end

        tile:ClearAllPoints()
        tile:SetPoint("TOP", rail.content, "TOP", 0, -yOff)
        tile:Show()

        local iconPath, isRound = DJ.BossArt:IconForBoss(entry.boss)
        tile.icon:SetTexture(iconPath)
        if isRound then
            tile.icon:SetTexCoord(0.06, 0.94, 0.06, 0.94)
        else
            tile.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        end

        local st = entry.stats
        local muted = (not isSel) and st.filterOn and (st.matched == 0)
        tile.icon:SetDesaturated(muted)
        tile.icon:SetAlpha(muted and 0.42 or 1.0)

        if isSel then
            tile.edge:SetVertexColor(1.00, 0.84, 0.28, 1.0)
        elseif st.wishCount > 0 or st.bisCount > 0 then
            tile.edge:SetVertexColor(0.78, 0.62, 0.24, 0.95)
        elseif muted then
            tile.edge:SetVertexColor(0.24, 0.19, 0.12, 0.70)
        else
            tile.edge:SetVertexColor(0.46, 0.35, 0.18, 0.90)
        end

        Compat.SetShown(tile.wishPip, st.wishCount > 0)
        local showDot = (st.bisCount > 0) or (st.filterOn and st.matched > 0)
        Compat.SetShown(tile.dotBg, showDot)
        Compat.SetShown(tile.dot, showDot)
        if showDot then
            if st.bisCount > 0 then
                tile.dot:SetVertexColor(1.00, 0.82, 0.18, 1.0)
            else
                tile.dot:SetVertexColor(0.32, 0.92, 0.46, 1.0)
            end
        end

        tile._djBoss = entry.boss
        tile._djStats = st
        tile._djSelected = isSel
        local clickBi = entry.bi
        tile:SetScript("OnClick", function()
            UI.selectedBoss = UI.selectedBoss or {}
            if UI.selectedBoss[key] == clickBi then
                UI.selectedBoss[key] = nil
            else
                UI.selectedBoss[key] = clickBi
                if UI.collapsedBosses and UI.collapsedBosses[key] then
                    UI.collapsedBosses[key][clickBi] = nil
                end
            end
            if UI.detailPane and UI.detailPane.scroll then
                local dBar = _G["DungeonJourneyDetailScrollScrollBar"]
                if dBar and dBar.SetValue then dBar:SetValue(0) end
                UI.detailPane.scroll:SetVerticalScroll(0)
            end
            UI:Refresh()
        end)
    end
    for i = #visible + 1, #rail.tiles do
        rail.tiles[i]:Hide()
    end
    rail.activeCount = #visible
    if rail._lastKey ~= key then
        rail.scroll:SetVerticalScroll(0)
        rail._lastKey = key
    end
    updateBossRailScroll(rail, rail._expectedViewH)
    return selVisIdx, selEntry
end

-- Status line and Show All / Collapse All button in the pinned boss header.
function UI:RenderBossStatusLine(ctrl, key, visible, selVisIdx, selEntry)
    if not selEntry and (not visible or #visible < 3) then return end
    local trayX = 10
    local trayW = ctrl.width - 20
    local barY = ctrl.y
    local statusFs = self:Take(ctrl, "bossStripStatus", function(parent)
        local fs = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        fs:SetJustifyH("LEFT")
        return fs
    end)
    statusFs:SetPoint("TOPLEFT", 12, -(barY + 3))
    statusFs:SetWidth(trayW - 128)
    statusFs:SetHeight(14)

    local actBtn = self:Take(ctrl, "bossStripActionBtn", function(parent)
        return UI:FilterPill(parent, 116, 19)
    end)
    actBtn:SetSize(116, 19)
    actBtn:SetPoint("TOPLEFT", trayX + trayW - 116, -barY)
    actBtn:UnlockHighlight()

    if selEntry then
        statusFs:SetTextColor(1.00, 0.86, 0.36)
        statusFs:SetText(DJ:F("Boss {1}/{2}: {3}", selVisIdx, #visible, Tr(selEntry.boss.name)))
        actBtn:SetText(L["Show All"])
        actBtn:SetScript("OnClick", function()
            UI.selectedBoss = UI.selectedBoss or {}
            UI.selectedBoss[key] = nil
            if UI.detailPane and UI.detailPane.scroll then
                local dBar = _G["DungeonJourneyDetailScrollScrollBar"]
                if dBar and dBar.SetValue then dBar:SetValue(0) end
                UI.detailPane.scroll:SetVerticalScroll(0)
            end
            UI:Refresh()
        end)
    else
        self.collapsedBosses = self.collapsedBosses or {}
        local cmap = self.collapsedBosses[key] or {}
        local collapsedCount = 0
        for _, v in ipairs(visible) do
            if cmap[v.bi] then collapsedCount = collapsedCount + 1 end
        end
        local allCollapsed = (collapsedCount == #visible)
        statusFs:SetTextColor(0.76, 0.72, 0.62)
        statusFs:SetText(DJ:F("Showing all bosses ({1})", #visible))
        actBtn:SetText(allCollapsed and L["Expand All"] or L["Collapse All"])
        actBtn:SetScript("OnClick", function()
            UI.collapsedBosses = UI.collapsedBosses or {}
            UI.collapsedBosses[key] = UI.collapsedBosses[key] or {}
            local target = not allCollapsed
            for _, v in ipairs(visible) do
                UI.collapsedBosses[key][v.bi] = target and true or nil
            end
            UI:Refresh()
        end)
    end
    self:TrackCull(ctrl, statusFs, barY, barY + 20)
    self:TrackCull(ctrl, actBtn, barY, barY + 20)
    ctrl.y = barY + 23
end

local MODE_LABELS = {
    normal = "Normal",
    heroic = "Heroic",
    ["10N"] = "10N",
    ["10H"] = "10H",
    ["25N"] = "25N",
    ["25H"] = "25H",
}

function UI:RenderBossSection(page, key, headerPage)
    local companion = DJ.Data.companion and DJ.Data.companion[key]
    if not companion or not companion.bosses or #companion.bosses == 0 then
        self:Text(page, L["No boss/loot data available yet for this dungeon."], "GameFontHighlightSmall")
        return
    end
    local ctrl = headerPage or page
    if DJ.LootFilter then
        local qsW = 138
        local lfW = math.max(120, ctrl.width - 20 - qsW - 6)
        local lfBtn = self:Take(ctrl, "paneLootFilterBtn", function(parent)
            return UI:JournalButton(parent, lfW, 24)
        end)
        lfBtn:SetSize(lfW, 24)
        lfBtn:SetPoint("TOPLEFT", 10, -ctrl.y)
        lfBtn:SetText(DJ.LootFilter:ButtonSummary())
        if DJ.LootFilter:Settings().enabled then lfBtn:LockHighlight() else lfBtn:UnlockHighlight() end
        lfBtn:SetScript("OnClick", function() UI:ToggleLootFilter() end)

        local qsBtn = self:Take(ctrl, "paneQueryServerBtn", function(parent)
            local b = UI:JournalButton(parent, qsW, 24)
            b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
            return b
        end)
        qsBtn:SetSize(qsW, 24)
        qsBtn:SetPoint("TOPLEFT", 10 + lfW + 6, -ctrl.y)
        local queryOn = Compat.IsAutoQueryEnabled()
        local warmerOn = DJ.LootFilter.warmer and DJ.LootFilter.warmer.running
        if warmerOn then
            local w = DJ.LootFilter.warmer
            qsBtn:SetText("|cffffd100" .. DJ:F("Caching {1}/{2}...", w.done or 0, w.total or 0) .. "|r")
            qsBtn:LockHighlight()
        elseif queryOn then
            qsBtn:SetText("|cff58f078" .. L["Query: ON"] .. "|r")
            qsBtn:LockHighlight()
        else
            qsBtn:SetText(L["Query Server"])
            qsBtn:UnlockHighlight()
        end
        local dKey = key
        qsBtn:SetScript("OnClick", function(_, mouseButton)
            if mouseButton == "RightButton" then
                if DJ.LootFilter.warmer and DJ.LootFilter.warmer.running then
                    DJ.LootFilter:StopWarmer()
                    UI:Refresh()
                else
                    DJ.LootFilter:StartDungeonWarmer(dKey, function()
                        if UI.frame and UI.frame:IsShown() then UI:Refresh() end
                    end)
                    UI:Refresh()
                end
            else
                Compat.ToggleAutoQueryServer()
            end
        end)
        UI:Tooltip(qsBtn, L["Query Server"], L["Left-click: Toggle safe hover server query (like AtlasLoot). Right-click: Cache all items of this dungeon (~3 items/sec)."])
        ctrl.y = ctrl.y + 29
    end
    local activeMode, modes = self:ActiveLootMode(key)
    if #modes > 1 then
        local btnW = math.floor((ctrl.width - 20 - (#modes - 1) * 5) / #modes)
        local x = 10
        for _, m in ipairs(modes) do
            local b = self:Take(ctrl, "modeBtn", function(parent)
                return UI:JournalButton(parent, btnW, 22)
            end)
            b:SetSize(btnW, 22)
            b:SetPoint("TOPLEFT", x, -ctrl.y)
            b:SetText(UI:ModeTabLabel(key, m))
            if m == activeMode then b:LockHighlight() else b:UnlockHighlight() end
            local modeVal = m
            b:SetScript("OnClick", function() UI:SetLootMode(key, modeVal) end)
            x = x + btnW + 5
        end
        ctrl.y = ctrl.y + 27
    end

    local visible = self:VisibleBossEntries(key, activeMode)
    local selBoss = self:ResolveSelectedBoss(key, visible, false)
    if #visible >= 2 then
        local selVisIdx, selEntry = self:RenderBossRail(page, key, visible, selBoss)
        self:RenderBossStatusLine(ctrl, key, visible, selVisIdx, selEntry)
    else
        if page.bossRail then page.bossRail:Hide() end
        if not headerPage then ctrl.y = ctrl.y + 4 end
    end

    page.bossOffsets = {}
    self.collapsedBosses = self.collapsedBosses or {}
    local cmap = self.collapsedBosses[key] or {}
    for _, entry in ipairs(visible) do
        if not selBoss or selBoss == entry.bi then
            page.bossOffsets[entry.bi] = page.y
            local canCollapse = (not selBoss) and (#visible >= 2)
            local bi = entry.bi
            self:BossEntry(page, entry.boss, activeMode, key, {
                bi = bi,
                stats = entry.stats,
                collapsible = canCollapse,
                collapsed = canCollapse and (cmap[bi] == true) or false,
                onToggle = canCollapse and function()
                    UI.collapsedBosses = UI.collapsedBosses or {}
                    UI.collapsedBosses[key] = UI.collapsedBosses[key] or {}
                    UI.collapsedBosses[key][bi] = not UI.collapsedBosses[key][bi]
                    UI:Refresh()
                end or nil,
                columns = 1,
            })
        end
    end
end

function UI:Begin(page)
    page.questDetails = nil
    page.onVirtualScroll = nil
    page.counts = {}
    page.cullList = {}
    for _, pool in pairs(page.pool or {}) do
        for _, obj in ipairs(pool) do obj:Hide() end
    end
    page.y = 8
    page.snapRows = {}
end

function UI:TrackCull(page, obj, yTop, yBot)
    if not page or not page.cullList or not obj then return end
    page.cullList[#page.cullList + 1] = {obj = obj, yTop = yTop, yBot = yBot}
end

function UI:CullArea(page)
    if not page or not page.cullList or #page.cullList == 0 or not page.scroll then return end
    local vTop = (page.scroll:GetVerticalScroll() or 0) - 90
    local vBot = vTop + (page.scroll:GetHeight() or 560) + 180
    for i = 1, #page.cullList do
        local e = page.cullList[i]
        local vis = (e.yBot >= vTop and e.yTop <= vBot)
        if vis then
            if not e.obj:IsShown() then e.obj:Show() end
        else
            if e.obj:IsShown() then e.obj:Hide() end
        end
    end
end

function UI:Take(page, kind, factory)
    page.pool = page.pool or {}
    page.pool[kind] = page.pool[kind] or {}
    page.counts[kind] = (page.counts[kind] or 0) + 1
    local index = page.counts[kind]
    local obj = page.pool[kind][index]
    if not obj then
        obj = factory(page.content)
        page.pool[kind][index] = obj
    end
    obj:ClearAllPoints()
    obj:Show()
    return obj
end

function UI:Text(page, text, font, color)
    local fs = self:Take(page, "text", function(parent)
        return parent:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    end)
    fs:SetFontObject(font or "GameFontHighlight")
    fs:SetPoint("TOPLEFT", page.questDetails and 16 or 8, -page.y)
    fs:SetWidth(page.width - (page.questDetails and 28 or 20))
    fs:SetJustifyH("LEFT")
    fs:SetTextColor(unpack(color or {0.92, 0.88, 0.78}))
    fs:SetText(text or "")
    page.y = page.y + fs:GetStringHeight() + 10
    return fs
end

function UI:Header(page, title, lines, minHeight)
    local header = self:Take(page, "header", function(parent)
        local h = CreateFrame("Frame", nil, parent)
        UI:Backdrop(h, true)
        h.title = h:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
        h.title:SetPoint("TOPLEFT", 14, -10)
        h.title:SetJustifyH("LEFT")
        h.title:SetTextColor(1.00, 0.86, 0.32)
        h.title:SetShadowColor(0, 0, 0, 1)
        h.title:SetShadowOffset(1, -1)
        h.lines = {}
        return h
    end)
    header.title:SetFont(DJ:Font("Fonts\\MORPHEUS.TTF"), 20, "OUTLINE")
    header:ClearAllPoints()
    header:SetPoint("TOPLEFT", 8, -page.y)
    header:SetWidth(page.width - 16)
    header.title:SetWidth(page.width - 120)
    header.title:SetText(title)
    local height = 12 + header.title:GetStringHeight() + 6
    local anchor = header.title
    lines = lines or {}
    for i, line in ipairs(lines) do
        local fs = header.lines[i]
        if not fs then
            fs = header:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            fs:SetJustifyH("LEFT")
            fs:SetShadowColor(0, 0, 0, 1)
            fs:SetShadowOffset(1, -1)
            header.lines[i] = fs
        end
        fs:Show()
        fs:ClearAllPoints()
        fs:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -5)
        fs:SetWidth(page.width - 44)
        fs:SetFontObject(line.font or "GameFontHighlightSmall")
        fs:SetTextColor(unpack(line.color or {0.95, 0.90, 0.80}))
        fs:SetText(line.text)
        height = height + fs:GetStringHeight() + 5
        anchor = fs
    end
    for i = #lines + 1, #header.lines do header.lines[i]:Hide() end
    local panelHeight = math.max(height + 8, minHeight or 84)
    header:SetHeight(panelHeight)
    page.y = page.y + panelHeight + 10
    return header
end

function UI:Buttons(page, buttons)
    local x = 8
    for _, entry in ipairs(buttons) do
        local b = self:Take(page, "button", function(parent)
            return UI:JournalButton(parent, 150, 24)
        end)
        b:SetPoint("TOPLEFT", x, -page.y)
        b:SetSize(entry.width or 150, 24)
        b:SetText(entry.text)
        b:SetScript("OnClick", entry.click)
        Compat.SetEnabled(b, entry.enabled ~= false)
        if entry.active then b:LockHighlight() else b:UnlockHighlight() end
        if entry.tip then self:Tooltip(b, entry.text, entry.tip)
        else self:ClearTooltip(b) end
        x = x + (entry.width or 150) + 6
    end
    page.y = page.y + 32
end

function UI:Connector(page, indent)
    local texture = self:Take(page, "connector", function(parent) return parent:CreateTexture(nil, "ARTWORK") end)
    texture:SetTexture("Interface\\Buttons\\WHITE8X8")
    texture:SetVertexColor(0.76, 0.62, 0.28)
    texture:SetSize(2, 14)
    texture:SetPoint("TOPLEFT", 34 + (indent or 0), -page.y + 6)
    page.y = page.y + 10
end

function UI:UpdateScrollVisibility(area)
    if not area.scroll or not area.content then return end
    local canScroll = area.content:GetHeight() > area.scroll:GetHeight() + 0.5
    local scrollName = area.scroll.GetName and area.scroll:GetName()
    if scrollName then
        Compat.SetShown(_G[scrollName .. "ScrollBar"], canScroll)
        Compat.SetShown(_G[scrollName .. "ScrollBarScrollUpButton"], canScroll)
        Compat.SetShown(_G[scrollName .. "ScrollBarScrollDownButton"], canScroll)
    end
end

function UI:UpdateScrollBounds(page)
    if not page or not page.scroll or not page.content then return end
    local viewH = page.scroll:GetHeight() or 0
    if viewH < 1 then return end
    local contentH = math.max((page.y or 0) + 24, viewH)
    page.content:SetHeight(contentH)
    local max = math.max(0, math.floor(contentH - viewH + 0.5))
    local clamped = math.floor(math.min(page.scroll:GetVerticalScroll() or 0, max) + 0.5)
    local sName = page.scroll.GetName and page.scroll:GetName()
    local bar = sName and _G[sName .. "ScrollBar"]
    if bar and bar.SetMinMaxValues then
        bar:SetMinMaxValues(0, max)
        bar:SetValue(clamped)
    end
    page.scroll:SetVerticalScroll(clamped)
    self:UpdateScrollVisibility(page)
    if page.onVirtualScroll then
        page:onVirtualScroll()
    else
        self:CullArea(page)
    end
end

function UI:Finish(page)
    page.content:SetHeight(math.max(page.y + 24, page.scroll:GetHeight()))
    local max = math.max(0, math.floor(page.content:GetHeight() - page.scroll:GetHeight() + 0.5))
    local clamped = math.floor(math.min(page.scroll:GetVerticalScroll(), max) + 0.5)
    local sName = page.scroll.GetName and page.scroll:GetName()
    local bar = sName and _G[sName .. "ScrollBar"]
    if bar and bar.SetMinMaxValues then
        bar:SetMinMaxValues(0, max)
        bar:SetValue(clamped)
    end
    page.scroll:SetVerticalScroll(clamped)
    self:UpdateScrollVisibility(page)
    if page.onVirtualScroll then
        page:onVirtualScroll()
    else
        self:CullArea(page)
    end
end

function UI:Quest(id)
    self.selectedQuest = id
    self:Refresh()
end

function UI:Row(page, id, body, onClick, current, indent)
    local row = self:Take(page, "row", function(parent)
        local b = CreateFrame("Button", nil, parent)
        b.icon = b:CreateTexture(nil, "ARTWORK")
        b.icon:SetSize(24, 24)
        b.icon:SetPoint("TOPLEFT", 8, -9)
        b.title = b:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        b.title:SetPoint("TOPLEFT", 40, -8)
        b.title:SetJustifyH("LEFT")
        b.body = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        b.body:SetJustifyH("LEFT")
        b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
        return b
    end)
    row:EnableMouse(true)
    row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
    local state = DJ.Engine:Status(id)
    row.questID = id
    indent = indent or 0
    row:SetPoint("TOPLEFT", 8 + indent, -page.y)
    row:SetWidth(page.width - 20 - indent)
    row.title:ClearAllPoints()
    row.title:SetPoint("TOPLEFT", 40, -8)
    row.title:SetWidth(page.width - 74 - indent)
    row.body:SetWidth(page.width - 74 - indent)

    local q = DJ.Data:GetQuest(id)
    local displayTitle = DJ.Tracker:Title(id) .. (q and q.kind == "drop" and (" (" .. L["Drop Quest"] .. ")") or "")
    row.title:SetText(displayTitle .. (q and q.step and (" - " .. Tr(q.step)) or "") .. (current and (" | " .. L["Current step"]) or ""))
    row.title:SetTextColor(unpack(current and {1, 0.82, 0.2} or (state == "completed" and UI.colors.completed or {0.95, 0.92, 0.83})))
    row.body:ClearAllPoints()
    row.body:SetPoint("TOPLEFT", row.title, "BOTTOMLEFT", 0, -4)
    row.body:SetText(body or (page.questDetails and DJ.Engine:HasPrerequisiteChain(id) and "") or DJ.Engine:QuestLine(id))
    row.icon:SetDesaturated(state == "accepted")
    row.icon:SetTexture(UI.textures[state] or UI.textures.locked)
    row.icon:SetVertexColor(unpack(state == "accepted" and UI.colors.locked or state == "objective_complete" and UI.colors.available or UI.colors[state] or UI.colors.locked))
    row:SetScript("OnClick", onClick or function() UI:Quest(id) end)
    self:Tooltip(row, displayTitle, DJ.Tracker:Objective(id))
    if current then row:LockHighlight() else row:UnlockHighlight() end
    local height = row.title:GetStringHeight() + row.body:GetStringHeight() + 26
    local finalH = math.max(48, height)
    row:SetHeight(finalH)
    self:TrackCull(page, row, page.y, page.y + finalH)
    page.y = page.y + finalH + 3
    return row
end

function UI:Prepare(key, target)
    self.selectedDungeon = key
    self.preparationTarget = target
    self.selectedQuest = nil
    self:Show("Preparation")
end

function UI:PrepareBoss(key, bossIndex)
    if key and bossIndex and bossIndex > 0 then
        self.selectedBoss = self.selectedBoss or {}
        self.selectedBoss[key] = bossIndex
        if self.collapsedBosses and self.collapsedBosses[key] then
            self.collapsedBosses[key][bossIndex] = nil
        end
    end
    self:Prepare(key)
    if self:IsWideLootMode() and self.wideLootFrame and self.wideLootFrame.bossScroll and self.wideLootFrame.bossRowOffsets then
        local y = self.wideLootFrame.bossRowOffsets[bossIndex]
        local bs = self.wideLootFrame.bossScroll
        local bc = self.wideLootFrame.bossContent
        if y and bs and bc then
            local maxS = math.max(0, (bc:GetHeight() or 0) - (bs:GetHeight() or 0))
            local target = math.floor(math.max(0, math.min(maxS, y - 80)) + 0.5)
            local bBar = _G["DungeonJourneyWideBossScrollScrollBar"]
            if bBar and bBar.SetValue then bBar:SetValue(target) end
            bs:SetVerticalScroll(target)
        end
        if self.wideLootFrame.lootArea and self.wideLootFrame.lootArea.scroll then
            local lBar = _G["DungeonJourneyWideLootScrollScrollBar"]
            if lBar and lBar.SetValue then lBar:SetValue(0) end
            self.wideLootFrame.lootArea.scroll:SetVerticalScroll(0)
            self:CullArea(self.wideLootFrame.lootArea)
        end
        return
    end
    local pane = self.detailPane
    if pane and pane.bossRail and pane.bossRail:IsShown() and pane.bossRail.tileOffsets and bossIndex then
        local ty = pane.bossRail.tileOffsets[bossIndex]
        if ty and pane.bossRail.scroll and pane.bossRail.content then
            local viewH = pane.bossRail._expectedViewH or pane.bossRail.scroll:GetHeight() or 432
            local maxR = math.max(0, (pane.bossRail.content:GetHeight() or 0) - viewH)
            local targetR = math.floor(math.max(0, math.min(maxR, ty - 120)) + 0.5)
            pane.bossRail.scroll:SetVerticalScroll(targetR)
            updateBossRailScroll(pane.bossRail, viewH)
        end
    end
    if pane and pane.scroll and pane.content then
        local isIsolated = (key and bossIndex and bossIndex > 0 and self.selectedBoss and self.selectedBoss[key] == bossIndex)
        local y = (not isIsolated) and pane.bossOffsets and pane.bossOffsets[bossIndex] or nil
        local maxScroll = math.max(0, (pane.content:GetHeight() or 0) - (pane.scroll:GetHeight() or 0))
        local scrollTo = y and math.floor(math.max(0, math.min(maxScroll, y - 8)) + 0.5) or 0
        local dBar = _G["DungeonJourneyDetailScrollScrollBar"]
        if dBar and dBar.SetValue then dBar:SetValue(scrollTo) end
        pane.scroll:SetVerticalScroll(scrollTo)
        self:CullArea(pane)
    end
end

function UI:CropDungeonBackground(card)
    if card.customTexCoord then
        local c = card.customTexCoord
        card.background:SetTexCoord(c[1], c[2], c[3], c[4])
        return
    end
    if not card.backgroundAspect then return end
    local width, height = card:GetWidth() - 8, card:GetHeight() - 8
    if width <= 0 or height <= 0 then return end
    local ratio = width / height
    local u, v = 1, 1
    if ratio > card.backgroundAspect then v = card.backgroundAspect / ratio
    else u = ratio / card.backgroundAspect end
    card.background:SetTexCoord((1 - u) / 2, (1 + u) / 2, (1 - v) / 2, (1 + v) / 2)
end

function UI:FormatLevelLine(d)
    local kindTag = ""
    if d.instanceKind == "raid" then
        kindTag = "|cffff9933" .. DJ:F("Raid ({1})", d.raidSize or "10/25") .. "|r • "
    end
    local recText = (d.minLevel == d.maxLevel)
        and DJ:F("Recommended {1}", d.minLevel)
        or DJ:F("Recommended {1}-{2}", d.minLevel, d.maxLevel)
    return kindTag .. Tr(d.zone or "") .. " • " .. recText
end

-- Per-difficulty matching-loot badges (loot filter ON): one pill per mode, in the dungeon's own mode order.
local MODE_COUNT_ON, MODE_COUNT_OFF = "|cff58f078", "|cff8a8a8a"

function UI:LootModeCounts(key)
    if not (DJ.LootFilter and DJ.LootFilter:Settings().enabled) then return nil end
    return DJ.LootFilter:GetDungeonModeMatchCounts(key)
end

function UI:ModeTabLabel(key, mode)
    local label = L[MODE_LABELS[mode] or mode]
    local counts = self:LootModeCounts(key)
    if counts then
        for _, c in ipairs(counts) do
            if c.mode == mode then
                return label .. "  " .. (c.count > 0 and MODE_COUNT_ON or MODE_COUNT_OFF) .. c.count .. "|r"
            end
        end
    end
    return label
end

local function takeModePill(card, i)
    card.modePills = card.modePills or {}
    local p = card.modePills[i]
    if p then return p end
    p = CreateFrame("Frame", nil, card)
    p:SetHeight(16)
    p.edge = p:CreateTexture(nil, "BACKGROUND")
    p.edge:SetTexture("Interface\\Buttons\\WHITE8X8")
    p.edge:SetAllPoints()
    p.fill = p:CreateTexture(nil, "BORDER")
    p.fill:SetTexture("Interface\\Buttons\\WHITE8X8")
    p.fill:SetPoint("TOPLEFT", 1, -1)
    p.fill:SetPoint("BOTTOMRIGHT", -1, 1)
    p.fill:SetVertexColor(0.04, 0.03, 0.02, 0.86)
    p.text = p:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    p.text:SetPoint("CENTER", 0, 0)
    p.text:SetShadowColor(0, 0, 0, 1)
    p.text:SetShadowOffset(1, -1)
    card.modePills[i] = p
    return p
end

function UI:UpdateCardLootBadges(card, key)
    local counts = self:LootModeCounts(key)
    local shown = counts and #counts or 0
    if shown > 0 then
        if not card.lootBag then
            card.lootBag = card:CreateTexture(nil, "OVERLAY")
            card.lootBag:SetSize(16, 16)
            card.lootBag:SetTexture(MEDIA .. "LootBags")
        end
        card.lootBag:ClearAllPoints()
        card.lootBag:SetPoint("BOTTOMLEFT", card, "BOTTOMLEFT", 12, 30)
        card.lootBag:Show()
    elseif card.lootBag then
        card.lootBag:Hide()
    end
    local prev = card.lootBag
    for i = 1, shown do
        local c = counts[i]
        local p = takeModePill(card, i)
        p:SetFrameLevel(card:GetFrameLevel() + 3)
        p.text:SetText("|cffefe2bf" .. L[MODE_LABELS[c.mode] or c.mode] .. "|r " .. (c.count > 0 and MODE_COUNT_ON or MODE_COUNT_OFF) .. c.count .. "|r")
        p:SetWidth(math.floor((p.text:GetStringWidth() or 40) + 12.5))
        if c.count > 0 then
            p.edge:SetVertexColor(0.30, 0.70, 0.36, 0.95)
        else
            p.edge:SetVertexColor(0.40, 0.36, 0.30, 0.85)
        end
        p:ClearAllPoints()
        p:SetPoint("LEFT", prev, "RIGHT", 4, 0)
        p:Show()
        prev = p
    end
    for i = shown + 1, #(card.modePills or {}) do card.modePills[i]:Hide() end
    return counts
end

function UI:LootModeTooltipLine(counts)
    if not counts or #counts == 0 then return nil end
    local parts = {}
    for _, c in ipairs(counts) do
        parts[#parts + 1] = L[MODE_LABELS[c.mode] or c.mode] .. ": " .. (c.count > 0 and MODE_COUNT_ON or MODE_COUNT_OFF) .. c.count .. "|r"
    end
    return "|cffffd100" .. L["Matching loot by difficulty:"] .. "|r " .. table.concat(parts, ", ")
end

-- Instance card, 122 px tall (layout follows ForeverDungeonJournal)
function UI:DungeonCard(page, key, layout)
    local d = DJ.Data:GetDungeon(key)
    local summary = DJ.Engine:Summary(key)
    local state = DJ.Engine:DungeonState(key, summary)
    local isCompleted = (state == "completed") or DJ.Completion:IsComplete(key)
    local borderDefault = isCompleted and {0.28, 0.72, 0.34, 1}
        or (d.instanceKind == "raid" and {0.66, 0.42, 0.18, 1} or {0.42, 0.36, 0.24, 1})

    local card = self:Take(page, "dungeon", function(parent)
        local b = CreateFrame("Button", nil, parent)
        b:SetBackdrop({
            bgFile = "Interface\\Buttons\\WHITE8X8",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            tile = true, tileSize = 16, edgeSize = 12,
            insets = {left = 3, right = 3, top = 3, bottom = 3},
        })
        b:SetBackdropColor(0.02, 0.02, 0.02, 0.92)

        -- Full-colour dungeon artwork on the BORDER layer
        b.background = b:CreateTexture(nil, "BORDER")
        b.background:SetPoint("TOPLEFT", 4, -4)
        b.background:SetPoint("BOTTOMRIGHT", -4, 4)

        -- Dark gradients at the top and bottom (ARTWORK) keep the text readable over the artwork
        b.topShade = b:CreateTexture(nil, "ARTWORK")
        b.topShade:SetTexture("Interface\\Buttons\\WHITE8X8")
        b.topShade:SetPoint("TOPLEFT", 4, -4)
        b.topShade:SetPoint("TOPRIGHT", -4, -4)
        b.topShade:SetHeight(42)
        if b.topShade.SetGradientAlpha then
            pcall(b.topShade.SetGradientAlpha, b.topShade, "VERTICAL", 0, 0, 0, 0.0, 0, 0, 0, 0.72)
        else
            Compat.SetColorTexture(b.topShade, 0, 0, 0, 0.45)
        end

        b.botShade = b:CreateTexture(nil, "ARTWORK")
        b.botShade:SetTexture("Interface\\Buttons\\WHITE8X8")
        b.botShade:SetPoint("BOTTOMLEFT", 4, 4)
        b.botShade:SetPoint("BOTTOMRIGHT", -4, 4)
        b.botShade:SetHeight(36)
        if b.botShade.SetGradientAlpha then
            pcall(b.botShade.SetGradientAlpha, b.botShade, "VERTICAL", 0, 0, 0, 0.78, 0, 0, 0, 0.0)
        else
            Compat.SetColorTexture(b.botShade, 0, 0, 0, 0.50)
        end

        b.innerGlow = b:CreateTexture(nil, "ARTWORK")
        b.innerGlow:SetTexture("Interface\\Buttons\\WHITE8X8")
        b.innerGlow:SetPoint("TOPLEFT", 4, -4)
        b.innerGlow:SetPoint("TOPRIGHT", -4, -4)
        b.innerGlow:SetHeight(1)
        b.innerGlow:SetVertexColor(1.0, 0.85, 0.30, 0.32)

        b.hoverWash = b:CreateTexture(nil, "HIGHLIGHT")
        b.hoverWash:SetTexture("Interface\\Buttons\\WHITE8X8")
        b.hoverWash:SetPoint("TOPLEFT", 4, -4)
        b.hoverWash:SetPoint("BOTTOMRIGHT", -4, 4)
        b.hoverWash:SetVertexColor(1.0, 0.86, 0.35, 0.09)

        b:SetScript("OnSizeChanged", function(self) UI:CropDungeonBackground(self) end)

        b.title = b:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
        b.title:SetPoint("TOPLEFT", 14, -12)
        b.title:SetJustifyH("LEFT")
        b.title:SetShadowColor(0, 0, 0, 1)
        b.title:SetShadowOffset(1, -1)

        b.questBadge = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        b.questBadge:SetJustifyH("RIGHT")
        b.questBadge:SetShadowColor(0, 0, 0, 1)
        b.questBadge:SetShadowOffset(1, -1)

        b.level = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        b.level:SetPoint("BOTTOMLEFT", 14, 11)
        b.level:SetJustifyH("LEFT")
        b.level:SetShadowColor(0, 0, 0, 1)
        b.level:SetShadowOffset(1, -1)

        -- Favourite Star Toggle on top-right
        b.favBtn = CreateFrame("Button", nil, b)
        b.favBtn:SetSize(20, 20)
        b.favBtn:SetPoint("TOPRIGHT", -10, -9)
        b.favBtn.tex = b.favBtn:CreateTexture(nil, "OVERLAY")
        b.favBtn.tex:SetAllPoints()
        b.favBtn.tex:SetTexture(MEDIA .. "FavouriteStar")

        if UI.CreateBossPortrait then
            b.boss = UI:CreateBossPortrait(b, 50)
            b.boss:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", -16, 12)
        end

        b:HookScript("OnEnter", function(self)
            self:SetBackdropBorderColor(1.00, 0.78, 0.24, 1)
        end)
        b:HookScript("OnLeave", function(self)
            local bc = self._djBorder or {0.42, 0.36, 0.24, 1}
            self:SetBackdropBorderColor(bc[1], bc[2], bc[3], bc[4] or 1)
        end)
        return b
    end)

    card.dungeonKey = key
    card.state = state
    card._djBorder = borderDefault
    card:SetBackdropBorderColor(unpack(borderDefault))

    local width = layout and layout.width or (page.width - 20)
    local cardH = layout and 120 or 116
    local cardY = layout and layout.y or page.y
    card:SetPoint("TOPLEFT", layout and layout.x or 8, -cardY)
    card:SetSize(width, cardH)
    self:TrackCull(page, card, cardY, cardY + cardH)

    -- Favourite star state
    local isFav = self:IsFavourite(key)
    local wlCount = DJ.Wishlist and DJ.Wishlist:GetDungeonCount(key) or 0
    card.favBtn:SetFrameLevel(card:GetFrameLevel() + 5)
    if isFav then
        card.favBtn.tex:SetVertexColor(1.0, 0.85, 0.20, 1.0)
        card.favBtn:SetAlpha(1.0)
    else
        card.favBtn.tex:SetVertexColor(0.85, 0.78, 0.60, 0.42)
        card.favBtn:SetAlpha(0.75)
    end
    local favKey = key
    card.favBtn:SetScript("OnClick", function() UI:ToggleFavourite(favKey) end)
    local favTipTitle, favTipBody = self:FavouriteTooltipInfo(key)
    self:Tooltip(card.favBtn, favTipTitle, favTipBody)

    local showPortraits = DJ.global.filters.showBossPortraits
    local slain = DJ.Completion:IsComplete(key) and DJ.global.filters.showBossSlain
    local hasBoss = showPortraits and card.boss and self:SetBossPortrait(card.boss, key, slain) or false
    if card.boss and not showPortraits then card.boss:Hide() end

    -- Quest count badge next to the Favourite star (as in ForeverDungeonJournal)
    card.questBadge:ClearAllPoints()
    card.questBadge:SetPoint("RIGHT", card.favBtn, "LEFT", -6, 0)
    if summary.total > 0 then
        local qDone = summary.handedIn or 0
        if qDone >= summary.total then
            card.questBadge:SetText("|cff48ee58" .. DJ:F("{1}/{2} quests", qDone, summary.total) .. "|r")
        elseif qDone > 0 or (summary.pickedUp or 0) > 0 then
            card.questBadge:SetText("|TInterface\\GossipFrame\\AvailableQuestIcon:13:13|t |cffffd85c" .. DJ:F("{1}/{2} quests", qDone, summary.total) .. "|r")
        else
            card.questBadge:SetText("|TInterface\\GossipFrame\\AvailableQuestIcon:13:13|t |cfff5e6a8" .. DJ:F("{1} quests", summary.total) .. "|r")
        end
    else
        card.questBadge:SetText(d.instanceKind == "raid" and ("|cffffaa44" .. DJ:F("Raid {1}", d.raidSize or "10/25") .. "|r") or "")
    end

    card.title:SetWidth(width - 145)
    card.title:SetText(Tr(d.name))
    if isCompleted then
        card.title:SetTextColor(0.55, 0.96, 0.58)
    elseif state == "out_of_range" then
        card.title:SetTextColor(0.78, 0.75, 0.68)
    else
        card.title:SetTextColor(1.00, 0.88, 0.26)
    end

    local lvlRange = (d.minLevel == d.maxLevel) and tostring(d.minLevel) or (d.minLevel .. "–" .. d.maxLevel)
    local raidPrefix = (d.instanceKind == "raid") and ("|cffff9933" .. DJ:F("RAID {1}", d.raidSize or "10/25") .. "|r  •  ") or ""
    local lootCounts = self:UpdateCardLootBadges(card, key)
    local lootSuffix = ""
    local wishSuffix = (wlCount > 0) and ("  •  |T" .. MEDIA .. "FavouriteStar:11:11:0:0|t |cffffd85c" .. wlCount .. "|r") or ""
    card.level:SetWidth(width - (hasBoss and 86 or 28))
    card.level:SetText(raidPrefix .. DJ:F("LV {1}", lvlRange) .. "  •  " .. Tr(d.zone or "") .. lootSuffix .. wishSuffix)
    card.level:SetTextColor(0.98, 0.94, 0.84)

    card:SetScript("OnClick", function() UI:Prepare(key) end)
    local cardTip = self:FormatLevelLine(d) .. "\n" .. DJ.Engine:SummaryText(key, summary)
    local lootTipLine = self:LootModeTooltipLine(lootCounts)
    if lootTipLine then cardTip = cardTip .. "\n" .. lootTipLine end
    if wlCount > 0 then
        local wlItems = DJ.Wishlist:GetDungeonItems(key)
        local wlLines = {"|cffffd100" .. DJ:F("Wishlist items here ({1}):", wlCount) .. "|r"}
        for i = 1, math.min(4, wlCount) do
            wlLines[#wlLines + 1] = "  • " .. DJ:ItemName(wlItems[i])
        end
        if wlCount > 4 then
            wlLines[#wlLines + 1] = "  " .. DJ:F("...and {1} more", wlCount - 4)
        end
        cardTip = cardTip .. "\n" .. table.concat(wlLines, "\n")
    end
    self:Tooltip(card, Tr(d.name), cardTip)

    card.customTexCoord = nil
    card.backgroundAspect = nil
    card.background:Hide()
    card.background:SetTexture(nil)
    local artTex = d.homeArt or (d.artwork and d.artwork.texture)
    if DJ.Features.artwork and artTex then
        local ok, loaded = pcall(card.background.SetTexture, card.background, artTex)
        if ok and loaded then
            card.customTexCoord = d.homeTexCoord or (d.artwork and d.artwork.texCoord)
            card.backgroundAspect = (d.artwork and d.artwork.aspect) or (4 / 3)
            self:CropDungeonBackground(card)
            card.background:Show()
        end
    end
    if not layout then page.y = page.y + cardH + 12 end
    return card
end
