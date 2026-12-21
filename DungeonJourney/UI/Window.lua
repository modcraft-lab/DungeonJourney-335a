local _, DJ = ...
local UI = DJ.UI
local Compat = DJ.Compat

local PANE_WIDTH, PANE_GAP = 436, 12
local BOSS_RAIL_WIDTH = 40
local PANE_CONTENT_WIDTH = PANE_WIDTH - 36
local PANE_EDGE_BUFFER = 14
local RAIL_WIDTH, RAIL_GAP = 70, 10
local RAIL_SLOT = 62
local GOLD = {0.84, 0.68, 0.30}
local MORPHEUS = "Fonts\\MORPHEUS.TTF"

-- Proportional bottom-right corner resizer (no idle OnUpdate,
-- pins TOPLEFT during drag, clamps to screen bounds, Right-click resets scale).
function UI:AttachCornerResizer(f, opts)
    opts = opts or {}
    local minScale = opts.minScale or 0.65
    local maxScale = opts.maxScale or 1.25
    local resizer = CreateFrame("Button", opts.name, f)
    resizer:SetSize(16, 16)
    resizer:SetPoint("BOTTOMRIGHT", -4, 4)
    resizer:SetFrameLevel(f:GetFrameLevel() + 40)
    resizer.tex = resizer:CreateTexture(nil, "ARTWORK")
    resizer.tex:SetAllPoints()
    resizer.tex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
    resizer.tex:SetVertexColor(0.92, 0.78, 0.42, 0.75)
    resizer:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight", "ADD")
    resizer:RegisterForClicks("LeftButtonUp", "RightButtonUp")

    resizer.pct = resizer:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    resizer.pct:SetPoint("RIGHT", resizer, "LEFT", -6, 1)
    resizer.pct:SetJustifyH("RIGHT")
    resizer.pct:Hide()

    local function dims()
        local w = (f.GetWidth and f:GetWidth()) or 0
        local h = (f.GetHeight and f:GetHeight()) or 0
        if w < 100 then w = opts.baseW or 1040 end
        if h < 100 then h = opts.baseH or 656 end
        return w, h
    end

    local function applyPinnedScale(newScale, leftUIP, topUIP)
        local bw, bh = dims()
        local uiW = (UIParent and UIParent:GetWidth()) or 1280
        local uiH = (UIParent and UIParent:GetHeight()) or 720
        local maxFit = math.min(maxScale, (uiW - 24) / bw, (uiH - 24) / bh)
        local effMin = math.min(minScale, maxFit)
        local s = math.max(effMin, math.min(maxFit, newScale))
        s = math.floor(s * 100 + 0.5) / 100
        local clampedLeft = math.max(4, math.min(leftUIP, uiW - bw * s - 4))
        local clampedTop = math.min(uiH - 4, math.max(topUIP, bh * s + 4))
        f:SetScale(s)
        f:ClearAllPoints()
        f:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", clampedLeft / s, clampedTop / s)
        if opts.onScaleChanged then opts.onScaleChanged(s) end
        return s
    end

    local dragState = nil
    local function stopCornerResize()
        resizer:SetScript("OnUpdate", nil)
        resizer.pct:Hide()
        if resizer.tex then resizer.tex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up") end
        if not dragState then return end
        local finalScale = dragState.lastScale or f:GetScale()
        dragState = nil
        local point, _, relativePoint, x, y = f:GetPoint(1)
        local pos = (point and type(x) == "number" and type(y) == "number")
            and {point = point, relativePoint = relativePoint, x = x, y = y} or nil
        if opts.onFinish then opts.onFinish(finalScale, pos) end
    end

    resizer:SetScript("OnMouseDown", function(btn, button)
        if button ~= "LeftButton" then return end
        if GameTooltip then GameTooltip:Hide() end
        if opts.onBeforeDrag then opts.onBeforeDrag() end
        local bw, bh = dims()
        local uiScale = (UIParent and UIParent:GetEffectiveScale()) or 1
        local curEff = f:GetEffectiveScale() or uiScale
        local curScale = f:GetScale() or 1
        local leftUIP = (f:GetLeft() or 0) * curEff / uiScale
        local topUIP = (f:GetTop() or 0) * curEff / uiScale
        local cx, cy = GetCursorPosition()
        cx, cy = cx / uiScale, cy / uiScale
        dragState = {
            bw = bw,
            bh = bh,
            leftUIP = leftUIP,
            topUIP = topUIP,
            offX = (leftUIP + bw * curScale) - cx,
            offY = cy - (topUIP - bh * curScale),
            lastScale = curScale,
        }
        resizer.pct:SetText("|cffffd100" .. math.floor(curScale * 100 + 0.5) .. "%|r")
        resizer.pct:Show()
        if resizer.tex then resizer.tex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down") end
        btn:SetScript("OnUpdate", function()
            if not dragState or not f:IsShown() or (IsMouseButtonDown and not IsMouseButtonDown("LeftButton")) then
                stopCornerResize()
                return
            end
            local u = (UIParent and UIParent:GetEffectiveScale()) or 1
            local mx, my = GetCursorPosition()
            mx, my = mx / u, my / u
            local wantW = (mx + dragState.offX) - dragState.leftUIP
            local wantH = dragState.topUIP - (my - dragState.offY)
            local targetScale = ((wantW / dragState.bw) + (wantH / dragState.bh)) * 0.5
            local s = applyPinnedScale(targetScale, dragState.leftUIP, dragState.topUIP)
            dragState.lastScale = s
            resizer.pct:SetText("|cffffd100" .. math.floor(s * 100 + 0.5) .. "%|r")
        end)
    end)

    resizer:SetScript("OnMouseUp", function(_, button)
        if button == "LeftButton" then
            stopCornerResize()
        elseif button == "RightButton" then
            local uiScale = (UIParent and UIParent:GetEffectiveScale()) or 1
            local curEff = f:GetEffectiveScale() or uiScale
            local leftUIP = (f:GetLeft() or 0) * curEff / uiScale
            local topUIP = (f:GetTop() or 0) * curEff / uiScale
            local resetTarget = (opts.getResetScale and opts.getResetScale()) or 1.0
            local s = applyPinnedScale(resetTarget, leftUIP, topUIP)
            local point, _, relativePoint, x, y = f:GetPoint(1)
            local pos = (point and type(x) == "number" and type(y) == "number")
                and {point = point, relativePoint = relativePoint, x = x, y = y} or nil
            if opts.onReset then
                opts.onReset(s, pos)
            elseif opts.onFinish then
                opts.onFinish(s, pos)
            end
        end
    end)

    resizer:SetScript("OnEnter", function(btn)
        if dragState or not GameTooltip then return end
        local curPct = math.floor((f:GetScale() or 1) * 100 + 0.5)
        GameTooltip:SetOwner(btn, "ANCHOR_TOPLEFT")
        GameTooltip:SetText(DJ.L["Resize Window"], 1, 0.86, 0.34)
        GameTooltip:AddLine(DJ:F("Current scale: {1}%", curPct), 0.75, 0.92, 0.75)
        GameTooltip:AddLine(DJ:F("Drag to scale window ({1}%–{2}%).\nRight-click to reset scale.", math.floor(minScale * 100), math.floor(maxScale * 100)), 0.90, 0.88, 0.82, true)
        GameTooltip:Show()
    end)
    resizer:SetScript("OnLeave", function()
        if GameTooltip then GameTooltip:Hide() end
    end)
    f:HookScript("OnHide", stopCornerResize)
    return resizer
end

function UI:ClampWindowScale(desiredScale, baseW, baseH, maxScale)
    local uiW = (UIParent and UIParent:GetWidth()) or 1280
    local uiH = (UIParent and UIParent:GetHeight()) or 720
    local maxFit = math.min(maxScale or 1.25, (uiW - 24) / (baseW or 1040), (uiH - 24) / (baseH or 656))
    return math.max(0.4, math.min(maxFit, desiredScale or 1))
end

function UI:Create()
    if self.frame then return end
    local f = CreateFrame("Frame", "DungeonJourneyWindow", UIParent)
    self.frame = f
    f:SetSize(1040, 656)
    self:Backdrop(f)
    f:SetBackdropColor(0.032, 0.028, 0.024, 0.98)
    f:SetBackdropBorderColor(0.72, 0.56, 0.25, 1)
    f:SetFrameStrata("DIALOG")
    f:SetToplevel(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:SetClampedToScreen(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", function(frame) frame:StartMoving() end)
    f:SetScript("OnDragStop", function(frame)
        frame:StopMovingOrSizing()
        local point, _, relativePoint, x, y = frame:GetPoint(1)
        DJ.db.position = {point = point, relativePoint = relativePoint, x = x, y = y}
    end)

    -- Warm Encounter-Journal header bar glow
    local headerBand = f:CreateTexture(nil, "BORDER")
    headerBand:SetTexture("Interface\\Buttons\\WHITE8X8")
    headerBand:SetPoint("TOPLEFT", 5, -5)
    headerBand:SetPoint("TOPRIGHT", -5, -5)
    headerBand:SetHeight(40)
    headerBand:SetVertexColor(0.14, 0.10, 0.055, 0.92)

    -- Global search box in the top-left corner (as in ForeverDungeonJournal)
    local searchWrap = CreateFrame("Frame", nil, f)
    searchWrap:SetSize(256, 24)
    searchWrap:SetPoint("TOPLEFT", 18, -12)
    searchWrap:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 10,
        insets = {left = 2, right = 2, top = 2, bottom = 2},
    })
    searchWrap:SetBackdropColor(0.04, 0.035, 0.03, 0.95)
    searchWrap:SetBackdropBorderColor(0.52, 0.40, 0.20, 1)

    local searchBox = CreateFrame("EditBox", "DungeonJourneyHeaderSearch", searchWrap)
    searchBox:SetPoint("TOPLEFT", 8, -3)
    searchBox:SetPoint("BOTTOMRIGHT", -22, 3)
    searchBox:SetAutoFocus(false)
    searchBox:SetFontObject("GameFontHighlightSmall")
    searchBox:SetMaxLetters(60)
    searchBox:SetTextColor(0.95, 0.90, 0.78)
    local placeholder = searchWrap:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    placeholder:SetPoint("LEFT", 8, 0)
    placeholder:SetText(DJ.L["Search dungeons or items..."])
    self.headerSearchPlaceholder = placeholder
    self.headerSearch = searchBox

    local clearSearch = CreateFrame("Button", nil, searchWrap)
    clearSearch:SetSize(16, 16)
    clearSearch:SetPoint("RIGHT", -4, 0)
    clearSearch.tex = clearSearch:CreateTexture(nil, "OVERLAY")
    clearSearch.tex:SetSize(12, 12)
    clearSearch.tex:SetPoint("CENTER")
    clearSearch.tex:SetTexture("Interface\\Buttons\\UI-GroupLoot-Pass-Up")
    clearSearch.tex:SetVertexColor(0.82, 0.78, 0.70, 0.80)
    clearSearch:SetScript("OnEnter", function(b) b.tex:SetVertexColor(1.0, 0.90, 0.50, 1.0) end)
    clearSearch:SetScript("OnLeave", function(b) b.tex:SetVertexColor(0.82, 0.78, 0.70, 0.80) end)
    clearSearch:Hide()
    clearSearch:SetScript("OnClick", function()
        searchBox:SetText("")
        searchBox:ClearFocus()
        UI.homeQuery = ""
        clearSearch:Hide()
        placeholder:Show()
        if UI.frame and UI.frame:IsShown() then UI:Refresh() end
    end)

    searchBox:SetScript("OnEditFocusGained", function(eb) eb._hasFocus = true; placeholder:Hide() end)
    searchBox:SetScript("OnEditFocusLost", function(eb)
        eb._hasFocus = false
        if (eb:GetText() or "") == "" then placeholder:Show() end
    end)
    local headerSearchTimer
    searchBox:SetScript("OnTextChanged", function(eb)
        local txt = eb:GetText() or ""
        Compat.SetShown(clearSearch, txt ~= "")
        if txt == "" and not eb._hasFocus then placeholder:Show() else placeholder:Hide() end
        if UI.homeQuery ~= txt then
            UI.homeQuery = txt
            if headerSearchTimer then headerSearchTimer:Cancel(); headerSearchTimer = nil end
            local delay = (txt == "") and 0.02 or 0.20
            headerSearchTimer = DJ.Timer.After(delay, function()
                headerSearchTimer = nil
                if UI.active == "Overview" or UI.active == "Dungeons" then
                    UI:Refresh()
                elseif UI.active == "LootSearch" then
                    UI.lootQuery = UI.homeQuery or ""
                    UI:Refresh()
                elseif UI.active == "Catalog" then
                    UI.catalogQuery = UI.homeQuery or ""
                    UI:Refresh()
                elseif UI.active == "Wishlist" then
                    UI.wishlistQuery = UI.homeQuery or ""
                    UI:Refresh()
                end
            end)
        end
    end)
    searchBox:SetScript("OnEnterPressed", function(eb)
        local txt = eb:GetText() or ""
        eb:ClearFocus()
        if txt ~= "" and UI.active ~= "Overview" then
            UI.lootQuery = txt
            UI:Show("LootSearch")
        elseif txt ~= "" then
            -- No dungeon matched on Overview: switch to the global item search
            local anyDungeon = false
            for _, k in ipairs(DJ.Data:GetDungeonOrder()) do
                if UI:IsDungeonVisible(k) then anyDungeon = true; break end
            end
            if not anyDungeon then
                UI.lootQuery = txt
                UI:Show("LootSearch")
            end
        end
    end)
    searchBox:SetScript("OnEscapePressed", function(eb) eb:ClearFocus() end)

    -- Centered Encounter-Journal Title
    local bookIcon = f:CreateTexture(nil, "OVERLAY")
    bookIcon:SetSize(22, 22)
    bookIcon:SetPoint("TOP", f, "TOP", -98, -13)
    bookIcon:SetTexture("Interface\\Icons\\INV_Misc_Book_07")
    bookIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    local title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("LEFT", bookIcon, "RIGHT", 8, 0)
    title:SetText("Dungeon Journal  |cffc0a8683.3.5a|r")
    title:SetFont(DJ:Font(MORPHEUS), 20, "OUTLINE")
    title:SetTextColor(1.00, 0.86, 0.34)
    self.windowTitle = title

    local titleRule = f:CreateTexture(nil, "ARTWORK")
    titleRule:SetTexture("Interface\\Buttons\\WHITE8X8")
    titleRule:SetVertexColor(0.68, 0.52, 0.22, 0.90)
    titleRule:SetHeight(1)
    titleRule:SetPoint("TOPLEFT", 14, -44)
    titleRule:SetPoint("TOPRIGHT", -14, -44)

    -- Top-right Language Selector Dropdown (instant live switch + auto-detects client locale)
    local langBtn = self:JournalButton(f, 110, 22)
    langBtn:SetPoint("TOPRIGHT", -38, -12)
    self:SetButtonIcon(langBtn, "RIGHT", "Interface\\Buttons\\UI-SortArrow", 9, 8, {0, 0.5625, 0, 1.0}, 0.95, 0.82, 0.42, 0.95, 7)
    self.langBtn = langBtn

    local langMenu = CreateFrame("Frame", "DungeonJourneyHeaderLangMenu", langBtn)
    langMenu:SetFrameStrata("TOOLTIP")
    langMenu:SetToplevel(true)
    langMenu:EnableMouse(true)
    langMenu:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 12,
        insets = {left = 3, right = 3, top = 3, bottom = 3},
    })
    langMenu:SetBackdropColor(0.05, 0.048, 0.04, 0.98)
    langMenu:SetBackdropBorderColor(0.75, 0.62, 0.30, 1)
    langMenu:SetPoint("TOPRIGHT", langBtn, "BOTTOMRIGHT", 0, -2)
    langMenu:Hide()
    langMenu.rows = {}
    self.langMenu = langMenu

    local function buildHeaderLangMenu()
        local entries = {{setting = "auto"}}
        for _, choice in ipairs(DJ:LanguageChoices()) do
            entries[#entries + 1] = {setting = choice.code}
        end
        local menuW = 216
        for i, entry in ipairs(entries) do
            local row = langMenu.rows[i]
            if not row then
                row = CreateFrame("Button", nil, langMenu)
                row:SetHeight(22)
                row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
                row.check = row:CreateTexture(nil, "OVERLAY")
                row.check:SetSize(12, 12)
                row.check:SetPoint("LEFT", 6, 0)
                row.check:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
                row.text = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                row.text:SetPoint("LEFT", 22, 0)
                row.text:SetPoint("RIGHT", -8, 0)
                row.text:SetJustifyH("LEFT")
                row:SetScript("OnClick", function(self)
                    langMenu:Hide()
                    if DJ.SettingsPanel and DJ.SettingsPanel.SetLanguage then
                        DJ.SettingsPanel:SetLanguage(self.setting)
                    end
                end)
                langMenu.rows[i] = row
            end
            row.setting = entry.setting
            row:SetPoint("TOPLEFT", langMenu, "TOPLEFT", 6, -6 - (i - 1) * 22)
            row:SetPoint("TOPRIGHT", langMenu, "TOPRIGHT", -6, -6 - (i - 1) * 22)
            local current = (DJ.global and DJ.global.language or "auto") == entry.setting
            local lbl = (DJ.SettingsPanel and DJ.SettingsPanel.LanguageLabel)
                and DJ.SettingsPanel:LanguageLabel(entry.setting)
                or entry.setting
            Compat.SetShown(row.check, current)
            row.text:SetText(current and ("|cffffd100" .. lbl .. "|r") or lbl)
            row:Show()
        end
        for i = #entries + 1, #langMenu.rows do langMenu.rows[i]:Hide() end
        langMenu:SetSize(menuW, 12 + #entries * 22)
    end

    langBtn:SetScript("OnClick", function()
        if langMenu:IsShown() then
            langMenu:Hide()
        else
            buildHeaderLangMenu()
            langMenu:SetFrameLevel(f:GetFrameLevel() + 50)
            langMenu:Show()
        end
    end)
    f:HookScript("OnHide", function() langMenu:Hide() end)

    self.mode = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    self.mode:SetPoint("RIGHT", langBtn, "LEFT", -10, 0)

    local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", -3, -3)
    close:SetScript("OnClick", function() f:Hide() end)
    table.insert(UISpecialFrames, "DungeonJourneyWindow")

    self.detailBack = self:JournalButton(f, 132, 26)
    self.detailBack:SetPoint("BOTTOMRIGHT", -24, 16)
    self.detailBack:SetText(DJ.L["Back"])
    self:SetButtonIcon(self.detailBack, "LEFT", "Interface\\MoneyFrame\\Arrow-Left-Up", 13, 13, nil, 1.00, 0.86, 0.36, 1.0, 10)
    self.detailBack:SetScript("OnClick", function() UI:Back() end)

    self.resizeGrip = self:AttachCornerResizer(f, {
        name = "DungeonJourneyResizeGrip",
        baseW = 1040,
        baseH = 656,
        minScale = 0.65,
        maxScale = 1.25,
        onScaleChanged = function(s)
            if UI.lootFilterWin and not (DJ.db and DJ.db.lootFilterScale) then
                UI.lootFilterWin:SetScale(UI:ClampWindowScale(s, 510, 670, 1.25))
            end
            if UI.mapWindow and not (DJ.db and DJ.db.mapScale) then
                UI.mapWindow:SetScale(UI:ClampWindowScale(s, UI.mapWindow:GetWidth() or 828, 578, 1.35))
            end
            if UI.report then
                UI.report:SetScale(UI:ClampWindowScale(s, 560, 400, 1.25))
            end
        end,
        onFinish = function(s, pos)
            DJ.db.scale = s
            if pos then DJ.db.position = pos end
        end,
    })

    local pane = CreateFrame("Frame", nil, f)
    self:Backdrop(pane, true)
    self.detailPane = self:BuildScrollArea(pane, PANE_CONTENT_WIDTH, "DungeonJourneyDetailScroll", 40 + PANE_EDGE_BUFFER, PANE_EDGE_BUFFER)
    self.detailPane.frame = pane
    self.detailPane.scroll:HookScript("OnSizeChanged", function()
        if UI.detailPane and UI.detailPane.frame and UI.detailPane.frame:IsShown() then
            UI:UpdateScrollBounds(UI.detailPane)
        end
    end)
    self.paneClose = CreateFrame("Button", nil, pane, "UIPanelCloseButton")
    self.paneClose:SetPoint("TOPRIGHT", -6, -6)
    self.paneClose:SetScript("OnClick", function() UI:CloseQuest() end)
    pane:Hide()

    self:CreateWideLootFrame(f)
    self:CreateRail(f)
    if self.CreateTabs then self:CreateTabs(f) end
    self:ResetPosition()
    f:Hide()
end

function UI:CreateWideLootFrame(f)
    local wf = CreateFrame("Frame", "DungeonJourneyWideLootFrame", f)
    self:Backdrop(wf, true)
    wf:Hide()
    self.wideLootFrame = wf

    -- Fixed top dungeon banner with art + navigation controls
    local banner = CreateFrame("Frame", nil, wf)
    banner:SetPoint("TOPLEFT", 6, -6)
    banner:SetPoint("TOPRIGHT", -6, -6)
    banner:SetSize(912, 46)
    banner:HookScript("OnSizeChanged", function(self) UI:CropDungeonBackground(self) end)
    banner.edge = banner:CreateTexture(nil, "BACKGROUND")
    banner.edge:SetTexture("Interface\\Buttons\\WHITE8X8")
    banner.edge:SetAllPoints()
    banner.edge:SetVertexColor(0.55, 0.42, 0.20, 0.92)
    banner.fill = banner:CreateTexture(nil, "BORDER")
    banner.fill:SetTexture("Interface\\Buttons\\WHITE8X8")
    banner.fill:SetPoint("TOPLEFT", 1, -1)
    banner.fill:SetPoint("BOTTOMRIGHT", -1, 1)
    banner.fill:SetVertexColor(0.08, 0.065, 0.045, 0.96)
    banner.background = banner:CreateTexture(nil, "BORDER")
    banner.background:SetPoint("TOPLEFT", 1, -1)
    banner.background:SetPoint("BOTTOMRIGHT", -1, 1)
    banner.shade = banner:CreateTexture(nil, "ARTWORK")
    banner.shade:SetTexture("Interface\\Buttons\\WHITE8X8")
    banner.shade:SetPoint("TOPLEFT", 1, -1)
    banner.shade:SetPoint("BOTTOMRIGHT", -1, 1)
    if banner.shade.SetGradientAlpha then
        pcall(banner.shade.SetGradientAlpha, banner.shade, "HORIZONTAL", 0, 0, 0, 0.84, 0, 0, 0, 0.28)
    else
        Compat.SetColorTexture(banner.shade, 0, 0, 0, 0.55)
    end
    banner.title = banner:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    banner.title:SetPoint("TOPLEFT", 12, -5)
    banner.title:SetJustifyH("LEFT")
    banner.title:SetTextColor(1.00, 0.86, 0.32)
    banner.title:SetShadowColor(0, 0, 0, 1)
    banner.title:SetShadowOffset(1, -1)
    banner.sub = banner:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    banner.sub:SetPoint("TOPLEFT", 12, -27)
    banner.sub:SetJustifyH("LEFT")
    banner.sub:SetTextColor(0.92, 0.88, 0.78)
    banner.sub:SetShadowColor(0, 0, 0, 1)
    banner.sub:SetShadowOffset(1, -1)

    wf.splitBtn = self:FilterPill(banner, 144, 22)
    wf.splitBtn:SetPoint("RIGHT", -10, 0)
    wf.splitBtn:SetFrameLevel(banner:GetFrameLevel() + 6)
    wf.splitBtn:LockHighlight()
    wf.splitBtn:SetScript("OnClick", function() UI:SetWideLootMode(false) end)

    wf.favBtn = CreateFrame("Button", nil, banner)
    wf.favBtn:SetSize(22, 22)
    wf.favBtn:SetPoint("RIGHT", wf.splitBtn, "LEFT", -8, 0)
    wf.favBtn:SetFrameLevel(banner:GetFrameLevel() + 6)
    wf.favBtn.tex = wf.favBtn:CreateTexture(nil, "OVERLAY")
    wf.favBtn.tex:SetAllPoints()
    wf.favBtn.tex:SetTexture("Interface\\AddOns\\DungeonJourney\\Media\\FavouriteStar")
    wf.favBtn:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")

    wf.mapBtn = self:JournalButton(banner, 84, 22)
    wf.mapBtn:SetPoint("RIGHT", wf.favBtn, "LEFT", -6, 0)
    wf.mapBtn:SetFrameLevel(banner:GetFrameLevel() + 6)
    wf.banner = banner

    -- Fixed control bar (difficulty tabs + Loot Filter + Query Server)
    local tb = CreateFrame("Frame", nil, wf)
    tb:SetPoint("TOPLEFT", 6, -56)
    tb:SetPoint("TOPRIGHT", -6, -56)
    tb:SetHeight(30)
    self:StyleFilterToolbar(tb)
    wf.toolbar = tb
    wf.modeBtns = {}

    wf.qsBtn = self:FilterPill(tb, 142, 22)
    wf.qsBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    wf.qsBtn:SetPoint("RIGHT", -6, 0)

    wf.lfBtn = self:FilterPill(tb, 220, 22)
    wf.lfBtn:SetPoint("RIGHT", wf.qsBtn, "LEFT", -6, 0)
    wf.lfBtn:SetScript("OnClick", function() UI:ToggleLootFilter() end)

    -- Left scrollable boss sidebar
    local bossBox = CreateFrame("Frame", nil, wf)
    bossBox:SetPoint("TOPLEFT", 6, -90)
    bossBox:SetPoint("BOTTOMLEFT", 6, 6)
    bossBox:SetWidth(246)
    bossBox.edge = bossBox:CreateTexture(nil, "BACKGROUND")
    bossBox.edge:SetTexture("Interface\\Buttons\\WHITE8X8")
    bossBox.edge:SetAllPoints()
    bossBox.edge:SetVertexColor(0.42, 0.32, 0.16, 0.85)
    bossBox.fill = bossBox:CreateTexture(nil, "BORDER")
    bossBox.fill:SetTexture("Interface\\Buttons\\WHITE8X8")
    bossBox.fill:SetPoint("TOPLEFT", 1, -1)
    bossBox.fill:SetPoint("BOTTOMRIGHT", -1, 1)
    bossBox.fill:SetVertexColor(0.055, 0.046, 0.036, 0.94)
    wf.bossBox = bossBox

    local bScroll = CreateFrame("ScrollFrame", "DungeonJourneyWideBossScroll", bossBox, "UIPanelScrollFrameTemplate")
    bScroll:SetPoint("TOPLEFT", 2, -4)
    bScroll:SetPoint("BOTTOMRIGHT", -24, 4)
    local bBar = _G["DungeonJourneyWideBossScrollScrollBar"]
    if bBar then
        bBar:ClearAllPoints()
        bBar:SetPoint("TOPRIGHT", bScroll, "TOPRIGHT", 20, -16)
        bBar:SetPoint("BOTTOMRIGHT", bScroll, "BOTTOMRIGHT", 20, 16)
    end
    local bContent = CreateFrame("Frame", nil, bScroll)
    bContent:SetSize(216, 1)
    bScroll:SetScrollChild(bContent)
    self:EnableSmoothScroll(bScroll, bContent)
    bScroll:EnableMouseWheel(true)
    bScroll:SetScript("OnMouseWheel", function(s, delta) UI:ScrollBy(s, bContent, -delta * 44) end)
    wf.bossScroll = bScroll
    wf.bossContent = bContent
    wf.bossRows = {}

    -- Right 2-column loot scroll panel
    local lootBox = CreateFrame("Frame", nil, wf)
    lootBox:SetPoint("TOPLEFT", 258, -90)
    lootBox:SetPoint("BOTTOMRIGHT", -6, 6)
    lootBox.edge = lootBox:CreateTexture(nil, "BACKGROUND")
    lootBox.edge:SetTexture("Interface\\Buttons\\WHITE8X8")
    lootBox.edge:SetAllPoints()
    lootBox.edge:SetVertexColor(0.42, 0.32, 0.16, 0.85)
    lootBox.fill = lootBox:CreateTexture(nil, "BORDER")
    lootBox.fill:SetTexture("Interface\\Buttons\\WHITE8X8")
    lootBox.fill:SetPoint("TOPLEFT", 1, -1)
    lootBox.fill:SetPoint("BOTTOMRIGHT", -1, 1)
    lootBox.fill:SetVertexColor(0.055, 0.046, 0.036, 0.94)
    wf.lootBox = lootBox

    wf.lootArea = self:BuildScrollArea(lootBox, 622, "DungeonJourneyWideLootScroll", 8, 8)
    wf.lootArea.scroll:ClearAllPoints()
    wf.lootArea.scroll:SetPoint("TOPLEFT", 2, -4)
    wf.lootArea.scroll:SetPoint("BOTTOMRIGHT", -28, 4)
    if wf.lootArea.topFade then wf.lootArea.topFade:Hide() end
    if wf.lootArea.bottomFade then wf.lootArea.bottomFade:Hide() end
    local lBar = _G["DungeonJourneyWideLootScrollScrollBar"]
    if lBar then
        lBar:ClearAllPoints()
        lBar:SetPoint("TOPRIGHT", wf.lootArea.scroll, "TOPRIGHT", 22, -16)
        lBar:SetPoint("BOTTOMRIGHT", wf.lootArea.scroll, "BOTTOMRIGHT", 22, 16)
    end
end

function UI:CreateRail(f)
    local rail = CreateFrame("Frame", nil, f)
    self.rail = rail
    rail:SetWidth(RAIL_WIDTH)
    rail.up = CreateFrame("Button", nil, rail, "UIPanelScrollUpButtonTemplate")
    rail.up:SetPoint("TOP", 0, 0)
    rail.up:SetScript("OnClick", function() UI:ScrollBy(rail.scroll, rail.content, -42) end)
    rail.down = CreateFrame("Button", nil, rail, "UIPanelScrollDownButtonTemplate")
    rail.down:SetPoint("BOTTOM", 0, 0)
    rail.down:SetScript("OnClick", function() UI:ScrollBy(rail.scroll, rail.content, 42) end)
    rail.slotPool = {}
    rail.scroll = CreateFrame("ScrollFrame", nil, rail)
    rail.scroll:SetPoint("TOPLEFT", 0, -24)
    rail.scroll:SetPoint("BOTTOMRIGHT", 0, 24)
    rail.content = CreateFrame("Frame", nil, rail.scroll)
    rail.content:SetSize(RAIL_WIDTH, 1)
    rail.scroll:SetScrollChild(rail.content)
    self:EnableSmoothScroll(rail.scroll, rail.content)
    -- The rail gets its real height one frame after it is first shown: redo scroll limits and culling then
    rail.scroll:SetScript("OnSizeChanged", function()
        UI:UpdateRailScroll()
        UI:CullRail()
    end)
    rail:EnableMouseWheel(true)
    rail:SetScript("OnMouseWheel", function(_, delta) UI:ScrollBy(rail.scroll, rail.content, -delta * 42) end)
end

function UI:UpdateRailScroll()
    local rail = self.rail
    if not rail or not rail.scroll then return end
    local viewH = rail.scroll:GetHeight() or 0
    local maxOffset = math.max(0, (rail.content:GetHeight() or 0) - viewH)
    if viewH >= 1 then
        rail.scroll:SetVerticalScroll(math.floor(math.min(rail.scroll:GetVerticalScroll(), maxOffset) + 0.5))
    end
    local canScroll = maxOffset > 0
    Compat.SetShown(rail.up, canScroll)
    Compat.SetShown(rail.down, canScroll)
    Compat.SetEnabled(rail.up, canScroll)
    Compat.SetEnabled(rail.down, canScroll)
end

function UI:CullRail()
    local rail = self.rail
    if not rail or not rail.scroll or not rail.slotPool then return end
    local vTop = rail.scroll:GetVerticalScroll() - 70
    -- Before the first layout pass GetHeight() is 0: assume the whole window height instead of culling all but two slots
    local viewH = rail.scroll:GetHeight() or 0
    if viewH < 1 then viewH = (self.frame and self.frame:GetHeight() or 0) end
    if viewH < 1 then viewH = 656 end
    local vBot = vTop + viewH + 140
    local count = rail.activeCount or 0
    for i, slot in ipairs(rail.slotPool) do
        if i <= count then
            local sTop = (i - 1) * (RAIL_SLOT + 6)
            local sBot = sTop + RAIL_SLOT
            Compat.SetShown(slot, sBot >= vTop and sTop <= vBot)
        else
            slot:Hide()
        end
    end
end

-- Instance name on the rail thumbnail: themed font, bottom-aligned, wraps to several lines; smaller for long names.
local function utf8len(s) return select(2, s:gsub("[^\128-\191]", "")) end

local function railNameSize(text)
    local n = utf8len(text)
    if n <= 12 then return 11 elseif n <= 20 then return 10 elseif n <= 28 then return 9 end
    return 8
end

local function ensureRailLabel(slot)
    if slot.nameText then return end
    slot.nameShade = slot:CreateTexture(nil, "OVERLAY")
    slot.nameShade:SetTexture("Interface\\Buttons\\WHITE8X8")
    slot.nameShade:SetPoint("BOTTOMLEFT", 2, 2)
    slot.nameShade:SetPoint("BOTTOMRIGHT", -2, 2)
    if slot.nameShade.SetGradientAlpha then
        pcall(slot.nameShade.SetGradientAlpha, slot.nameShade, "VERTICAL", 0, 0, 0, 0.92, 0, 0, 0, 0.0)
    else
        Compat.SetColorTexture(slot.nameShade, 0, 0, 0, 0.6)
    end
    slot.nameLayer = CreateFrame("Frame", nil, slot)
    slot.nameLayer:SetAllPoints()
    slot.nameLayer:SetFrameLevel(slot:GetFrameLevel() + 2)
    slot.nameText = slot.nameLayer:CreateFontString(nil, "OVERLAY")
    slot.nameText:SetFont(DJ:Font(MORPHEUS), 10, "OUTLINE")
    slot.nameText:SetPoint("BOTTOM", slot, "BOTTOM", 0, 4)
    slot.nameText:SetWidth(RAIL_SLOT - 6)
    slot.nameText:SetJustifyH("CENTER")
    slot.nameText:SetShadowColor(0, 0, 0, 1)
    slot.nameText:SetShadowOffset(1, -1)
end

function UI:SetRailLabel(slot, d, current)
    ensureRailLabel(slot)
    local text = DJ:Tr(d and d.name or "")
    slot.nameText:SetFont(DJ:Font(MORPHEUS), railNameSize(text), "OUTLINE")
    slot.nameText:SetText(text)
    if current then
        slot.nameText:SetTextColor(1.00, 0.86, 0.36)
    else
        slot.nameText:SetTextColor(0.96, 0.91, 0.78)
    end
    local h = slot.nameText:GetStringHeight() or 0
    slot.nameShade:SetHeight(math.min(RAIL_SLOT - 4, math.max(22, math.floor(h + 14))))
end

function UI:RefreshRail()
    local rail = self.rail
    local keys = {}
    for _, key in ipairs(self.GetSortedDungeonOrder and self:GetSortedDungeonOrder() or DJ.Data:GetDungeonOrder()) do
        if self:IsDungeonVisible(key) or key == self.selectedDungeon then
            keys[#keys + 1] = key
        end
    end
    local slotCount = #keys
    rail.activeCount = slotCount
    rail.content:SetHeight(math.max(1, slotCount * (RAIL_SLOT + 6) - 6))
    for i = #rail.slotPool + 1, slotCount do
        local slot = CreateFrame("Button", nil, rail.content)
        slot.bg = slot:CreateTexture(nil, "BACKGROUND")
        slot.bg:SetTexture("Interface\\Buttons\\WHITE8X8")
        slot.bg:SetAllPoints()
        slot.icon = slot:CreateTexture(nil, "ARTWORK")
        slot.icon:SetPoint("TOPLEFT", 2, -2)
        slot.icon:SetPoint("BOTTOMRIGHT", -2, 2)
        slot.favPip = slot:CreateTexture(nil, "OVERLAY")
        slot.favPip:SetSize(14, 14)
        slot.favPip:SetPoint("TOPRIGHT", -3, -3)
        slot.favPip:SetTexture("Interface\\AddOns\\DungeonJourney\\Media\\FavouriteStar")
        slot.favPip:SetVertexColor(1.0, 0.85, 0.20, 1.0)
        slot.favPip:Hide()
        slot:SetSize(RAIL_SLOT, RAIL_SLOT)
        slot:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
        slot:EnableMouseWheel(true)
        slot:SetScript("OnMouseWheel", function(_, delta) UI:ScrollBy(rail.scroll, rail.content, -delta * 68) end)
        rail.slotPool[i] = slot
    end
    for i, slot in ipairs(rail.slotPool) do
        slot:ClearAllPoints()
        if i <= slotCount then slot:SetPoint("TOP", rail.content, "TOP", 0, -(i - 1) * (RAIL_SLOT + 6)) end
    end
    self:UpdateRailScroll()

    for i, slot in ipairs(rail.slotPool) do
        local key = i <= slotCount and keys[i]
        if not key then
            slot:Hide()
        else
            slot.dungeonKey = key
            local d = DJ.Data:GetDungeon(key)
            local shown = false
            local artTex = d and (d.homeArt or (d.artwork and d.artwork.texture))
            if artTex then
                local ok, loaded = pcall(slot.icon.SetTexture, slot.icon, artTex)
                if ok and loaded then
                    local rc = d.railTexCoord
                    if rc then
                        slot.icon:SetTexCoord(rc[1], rc[2], rc[3], rc[4])
                    else
                        slot.icon:SetTexCoord(0.23, 0.77, 0.28, 0.82)
                    end
                    shown = true
                end
            end
            if not shown then
                local bIcon = DJ.BossArt and DJ.BossArt:IconForDungeon(key)
                slot.icon:SetTexture(bIcon or "Interface\\Icons\\INV_Misc_QuestionMark")
                slot.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            end
            local current = (key == self.selectedDungeon)
            self:SetRailLabel(slot, d, current)
            slot.bg:SetVertexColor(current and GOLD[1] or 0.34, current and GOLD[2] or 0.28, current and GOLD[3] or 0.18, 1)
            if not slot.favPip then
                slot.favPip = slot:CreateTexture(nil, "OVERLAY")
                slot.favPip:SetSize(14, 14)
                slot.favPip:SetPoint("TOPRIGHT", -3, -3)
                slot.favPip:SetTexture("Interface\\AddOns\\DungeonJourney\\Media\\FavouriteStar")
                slot.favPip:SetVertexColor(1.0, 0.85, 0.20, 1.0)
            end
            Compat.SetShown(slot.favPip, self:IsFavourite(key))
            local clickKey = key
            slot:SetScript("OnClick", function() UI:Prepare(clickKey) end)
            local wlCnt = DJ.Wishlist and DJ.Wishlist:GetDungeonCount(key) or 0
            local railTip = UI:FormatLevelLine(d)
            if wlCnt > 0 then
                railTip = railTip .. "\n|cffffd100" .. DJ:F("Wishlist items: {1}", wlCnt) .. "|r"
            end
            self:Tooltip(slot, DJ:Tr(d.name), railTip)
        end
    end
    self:CullRail()
end

function UI:ResetPosition()
    if not self.frame then return end
    local scale = self:ClampWindowScale(DJ.db.scale, 1040, 680, 1.25)
    self.frame:SetScale(scale)
    self.frame:ClearAllPoints()
    local p = DJ.db.position
    if p and type(p.x) == "number" and type(p.y) == "number" then
        self.frame:SetPoint(p.point or "CENTER", UIParent, p.relativePoint or "CENTER", p.x, p.y)
    else
        self.frame:SetPoint("CENTER")
    end
    if self.lootFilterWin then
        local lfScale = self:ClampWindowScale(DJ.db.lootFilterScale or scale, 510, 670, 1.25)
        self.lootFilterWin:SetScale(lfScale)
        self.lootFilterWin:ClearAllPoints()
        local lp = DJ.db.lootFilterPos
        if lp and type(lp.x) == "number" and type(lp.y) == "number" then
            self.lootFilterWin:SetPoint(lp.point or "CENTER", UIParent, lp.relativePoint or "CENTER", lp.x, lp.y)
        else
            self.lootFilterWin:SetPoint("CENTER", 140, 0)
        end
    end
    if self.mapWindow then
        local mScale = self:ClampWindowScale(DJ.db.mapScale or scale, self.mapWindow:GetWidth() or 828, 578, 1.35)
        self.mapWindow:SetScale(mScale)
        self.mapWindow:ClearAllPoints()
        local mp = DJ.db.mapPos
        if mp and type(mp.x) == "number" and type(mp.y) == "number" then
            self.mapWindow:SetPoint(mp.point or "CENTER", UIParent, mp.relativePoint or "CENTER", mp.x, mp.y)
        else
            self.mapWindow:SetPoint("CENTER")
        end
    end
    if self.report then
        self.report:SetScale(self:ClampWindowScale(scale, 560, 400, 1.25))
    end
end

-- Native 3.3.5a scrolling snapped to whole pixels, with culling of rows outside the viewport
function UI:EnableSmoothScroll(scroll, content, area)
    scroll:EnableMouseWheel(true)
    scroll:SetScript("OnMouseWheel", function(self, delta)
        local fast = IsShiftKeyDown and IsShiftKeyDown()
        local step = fast and 210 or 76
        UI:ScrollBy(self, content, -delta * step)
    end)
    scroll:HookScript("OnVerticalScroll", function()
        if area then
            if area.onVirtualScroll then
                area:onVirtualScroll()
            else
                UI:CullArea(area)
            end
        elseif self.rail and scroll == self.rail.scroll then
            UI:CullRail()
        end
    end)
end

function UI:ScrollBy(scroll, content, distance)
    local limit = math.max(0, math.floor((content:GetHeight() or 0) - (scroll:GetHeight() or 0) + 0.5))
    local target = math.floor(math.max(0, math.min(limit, (scroll:GetVerticalScroll() or 0) + distance)) + 0.5)
    local sName = scroll.GetName and scroll:GetName()
    local bar = sName and _G[sName .. "ScrollBar"]
    if bar and bar.SetValue then
        bar:SetValue(target)
    end
    if math.abs((scroll:GetVerticalScroll() or 0) - target) > 0.5 then
        scroll:SetVerticalScroll(target)
    end
    if self.rail and scroll == self.rail.scroll then
        self:CullRail()
    end
end

function UI:BuildScrollArea(parent, width, name, topInset, bottomInset)
    local area = {width = width}
    area.scroll = CreateFrame("ScrollFrame", name, parent, "UIPanelScrollFrameTemplate")
    area.scroll:SetPoint("TOPLEFT", 0, -(topInset or 0))
    area.scroll:SetPoint("BOTTOMRIGHT", -28, (bottomInset or 0))
    area.content = CreateFrame("Frame", nil, area.scroll)
    area.content:SetSize(area.width, 1)
    area.scroll:SetScrollChild(area.content)
    self:EnableSmoothScroll(area.scroll, area.content, area)
    return area
end

function UI:AddScrollFade(area)
    local BG = {0.035, 0.035, 0.03}
    local FADE_H = 16
    local fadeFrame = CreateFrame("Frame", nil, area.scroll)
    fadeFrame:SetAllPoints(area.scroll)
    fadeFrame:SetFrameLevel(area.content:GetFrameLevel() + 20)
    local function strip(point, bottomAlpha, topAlpha)
        local t = fadeFrame:CreateTexture(nil, "OVERLAY")
        t:SetTexture("Interface\\Buttons\\WHITE8X8")
        t:SetHeight(FADE_H)
        t:SetPoint("LEFT", fadeFrame, "LEFT", 0, 0)
        t:SetPoint("RIGHT", fadeFrame, "RIGHT", 0, 0)
        t:SetPoint(point, fadeFrame, point, 0, 0)
        if t.SetGradientAlpha then
            pcall(t.SetGradientAlpha, t, "VERTICAL", BG[1], BG[2], BG[3], bottomAlpha, BG[1], BG[2], BG[3], topAlpha)
        else
            t:Hide()
        end
        return t
    end
    area.topFade = strip("TOP", 0, 1)
    area.bottomFade = strip("BOTTOM", 1, 0)
end

function UI:Page(key)
    if self.views[key] then return self.views[key] end
    local frame = CreateFrame("Frame", nil, self.frame)
    frame:SetPoint("TOPLEFT", 18, -82)
    frame:SetPoint("BOTTOMRIGHT", -18, 20)
    local page = self:BuildScrollArea(frame, 960, "DungeonJourneyScroll" .. key)
    page.frame = frame
    self.views[key] = page
    return page
end

function UI:State()
    return {
        active = self.active,
        selectedDungeon = self.selectedDungeon,
        preparationTarget = self.preparationTarget,
        selectedQuest = self.selectedQuest,
    }
end

function UI:PushHistory(state)
    if not self.frame or not self.frame:IsShown() or not self.active then return end
    self.history = self.history or {}
    self.history[#self.history + 1] = state or self:State()
    if #self.history > 20 then table.remove(self.history, 1) end
end

function UI:Back()
    local state = self.history and table.remove(self.history)
    if not state then self:Show("Overview", true); return end
    self.selectedDungeon = state.selectedDungeon or self.selectedDungeon
    self.preparationTarget = state.preparationTarget
    self.selectedQuest = state.selectedQuest or self.selectedQuest
    self:Show(state.active or "Overview", true)
end

function UI:Show(key, skipHistory)
    self:Create()
    if DJ.Tracker and DJ.Tracker.EnsureFresh then DJ.Tracker:EnsureFresh() end
    local wasHidden = not self.frame:IsShown()
    if not key and wasHidden and DJ.global and DJ.global.filters and DJ.global.filters.autoSelectInstance then
        local detKey, detMode = DJ.ZoneMap and DJ.ZoneMap.DetectCurrentInstance and DJ.ZoneMap:DetectCurrentInstance()
        if detKey and DJ.Data and DJ.Data:GetDungeon(detKey) then
            self.selectedDungeon = detKey
            self.preparationTarget = nil
            self.selectedQuest = nil
            if detMode and DJ.db then
                DJ.db.lootMode = DJ.db.lootMode or {}
                DJ.db.lootMode[detKey] = detMode
            end
            key = "Preparation"
            skipHistory = true
        end
    end
    if not skipHistory and self.frame:IsShown() and self.active and key and key ~= self.active then
        self:PushHistory()
    end
    self.active = key or self.active or "Overview"
    self.frame:SetHeight(656)
    self.frame:Show()
    self:Refresh()
    local p = self:Page(self.active)
    local sName = p.scroll.GetName and p.scroll:GetName()
    local bar = sName and _G[sName .. "ScrollBar"]
    if bar and bar.SetValue then bar:SetValue(0) end
    p.scroll:SetVerticalScroll(0)
    if p.onVirtualScroll then p:onVirtualScroll() else self:CullArea(p) end
end

function UI:Toggle()
    self:Create()
    if self.frame:IsShown() then self.frame:Hide() else self:Show() end
end

local PANEABLE = {Preparation = true, Quests = true}

function UI:Refresh()
    if not self.frame then return end
    local page = self:Page(self.active or "Overview")
    local child = (self.active ~= "Overview") and not (self.TabPages and self.TabPages[self.active])
    Compat.SetShown(self.detailBack, child)
    if self.UpdateTabs then self:UpdateTabs() end

    local showingQuest = (self.selectedQuest ~= nil) and PANEABLE[self.active] or false
    local attCategory = self.AttunementPages and self.AttunementPages[self.active]
    local showWideLoot = (self.active == "Preparation") and (not showingQuest) and self:IsWideLootMode() and (self.wideLootFrame ~= nil)
    local showPane = (not showWideLoot) and (showingQuest or self.active == "Preparation" or attCategory ~= nil)
    local showBossHeader = showPane and (not showingQuest) and (not attCategory) and (self.active == "Preparation")
    local showBossRail = false
    if showBossHeader and self.selectedDungeon and self.VisibleBossEntries then
        local activeMode = self:ActiveLootMode(self.selectedDungeon)
        local vis = self:VisibleBossEntries(self.selectedDungeon, activeMode)
        showBossRail = (#vis >= 2)
    end
    local paneW = showBossRail and (PANE_WIDTH + BOSS_RAIL_WIDTH) or PANE_WIDTH
    local bottom = child and 56 or 20
    local showRail = self.active == "Preparation" or attCategory ~= nil

    Compat.SetShown(self.rail, showRail)
    self.rail:ClearAllPoints()
    self.rail:SetPoint("TOPLEFT", 18, -82)
    self.rail:SetPoint("BOTTOMLEFT", 18, bottom)
    if showRail then
        if attCategory then self:RefreshAttunementRail(attCategory) else self:RefreshRail() end
    end

    local leftEdge = showRail and (18 + RAIL_WIDTH + RAIL_GAP) or 18
    page.frame:ClearAllPoints()
    page.frameWidth = 1040 - leftEdge - (showPane and (18 + paneW + PANE_GAP) or 18)
    page.width = (showPane and (964 - paneW - PANE_GAP) or 964) - (showRail and (RAIL_WIDTH + RAIL_GAP) or 0)
    page.frame:SetPoint("TOPLEFT", leftEdge, -82)
    page.frame:SetPoint("BOTTOMRIGHT", showPane and -(18 + paneW + PANE_GAP) or -18, bottom)
    page.content:SetWidth(page.width)

    if self.wideLootFrame then
        self.wideLootFrame:ClearAllPoints()
        self.wideLootFrame:SetPoint("TOPLEFT", leftEdge, -82)
        self.wideLootFrame:SetPoint("BOTTOMRIGHT", -18, bottom)
        Compat.SetShown(self.wideLootFrame, showWideLoot)
    end

    self.detailPane.frame:ClearAllPoints()
    self.detailPane.frame:SetPoint("TOPRIGHT", -18, -82)
    self.detailPane.frame:SetPoint("BOTTOMRIGHT", -18, bottom)
    self.detailPane.frame:SetWidth(paneW)
    self.detailPane.paneWidth = paneW
    self.detailPane.hasBossRail = showBossRail
    Compat.SetShown(self.detailPane.frame, showPane)

    Compat.SetShown(self.paneClose, showingQuest and showPane)
    self.paneClose:SetFrameLevel(self.detailPane.scroll:GetFrameLevel() + 30)
    local detailBar = _G["DungeonJourneyDetailScrollScrollBar"]
    if detailBar then
        detailBar:ClearAllPoints()
        detailBar:SetPoint("TOPRIGHT", self.detailPane.scroll, "TOPRIGHT", 24, showingQuest and -36 or -16)
        detailBar:SetPoint("BOTTOMRIGHT", self.detailPane.scroll, "BOTTOMRIGHT", 24, 16)
    end
    self.detailPane.scroll:ClearAllPoints()
    self.detailPane.scroll:SetPoint("TOPLEFT", 0, -8)
    self.detailPane.scroll:SetPoint("BOTTOMRIGHT", -28, PANE_EDGE_BUFFER)
    if self.detailPane.topFade then self.detailPane.topFade:Hide() end
    if self.detailPane.bottomFade then self.detailPane.bottomFade:Hide() end
    if self.detailPane.bossHeaderFrame and not showBossHeader then
        self.detailPane.bossHeaderFrame:Hide()
    end
    if self.detailPane.bossRail and not showBossRail then
        self.detailPane.bossRail:Hide()
    end

    local paneContent = showPane and (
        showingQuest and ("quest:" .. tostring(self.selectedQuest))
        or attCategory and ("att:" .. tostring(self.attSelected[attCategory]) .. ":" .. tostring(self.attNode[attCategory]))
        or ("boss:" .. tostring(self.selectedDungeon) .. ":" .. tostring(self:ActiveLootMode(self.selectedDungeon)))
    ) or nil
    if paneContent ~= self.paneContent then
        if detailBar and detailBar.SetValue then detailBar:SetValue(0) end
        self.detailPane.scroll:SetVerticalScroll(0)
    end
    self.paneContent = paneContent

    for key, view in pairs(self.views) do
        Compat.SetShown(view.frame, (not showWideLoot) and (key == self.active))
    end
    self.mode:SetText(DJ.db.demo.enabled and ("|cffffa800" .. DJ.L["DEMO"] .. "|r") or "")
    if self.langBtn then
        local activeEntry = DJ.locales[DJ.activeLanguage]
        local shortLabel = (activeEntry and activeEntry.name) or DJ.activeLanguage
        self.langBtn:SetText(shortLabel)
        self:Tooltip(self.langBtn, DJ.L["Language"], DJ.L["Automatic follows your game client's language and falls back to English when DungeonJourney is not available in it."])
    end

    if showWideLoot then
        if self.RenderWideLoot then
            self:RenderWideLoot(self.wideLootFrame, self.selectedDungeon)
        end
    else
        self:Begin(page)
        local renderer = self["Render" .. self.active]
        if renderer then renderer(self, page) end
        self:Finish(page)

        if showPane then
            self:Begin(self.detailPane)
            if showingQuest then self:RenderQuestDetails(self.detailPane)
            elseif attCategory then self:RenderAttunementPane(self.detailPane)
            elseif self.active == "Preparation" then self:RenderBossPane(self.detailPane, self.selectedDungeon)
            end
            self:Finish(self.detailPane)
        end
    end
end

function UI:CloseQuest()
    self.selectedQuest = nil
    self:Refresh()
end

function UI:RefreshLanguageUI()
    if self.langMenu then self.langMenu:Hide() end
    if self.windowTitle then
        self.windowTitle:SetFont(DJ:Font(MORPHEUS), 20, "OUTLINE")
    end
    if self.headerSearchPlaceholder then
        self.headerSearchPlaceholder:SetText(DJ.L["Search dungeons or items..."])
    end
    if self.detailBack then
        self.detailBack:SetText(DJ.L["Back"])
    end
    if self.lootFilterWin then
        if self.lootFilterWin.title then
            self.lootFilterWin.title:SetFont(DJ:Font(MORPHEUS), 18, "OUTLINE")
        end
        if self.RefreshLootFilterWindow then
            self:RefreshLootFilterWindow()
        end
    end
    if self.UpdateTabs then self:UpdateTabs() end
    if self.mapWindow and self.mapWindow:IsShown() and (self._lastMapKey or self.selectedDungeon) then
        self:ShowMap(self._lastMapKey or self.selectedDungeon, self._lastMapPage or 1)
    end
    if self.frame and self.frame:IsShown() then
        self:Refresh()
    end
    if DJ.MapPins then DJ.MapPins:Refresh() end
    if DJ.DungeonMapPins then DJ.DungeonMapPins:Refresh() end
end

local wdmProbeTex
local function hasClientWorldMap(wmaID)
    if not wmaID then return false end
    if wmaID <= 609 then return true end -- Native WotLK 3.3.5a WorldMapArea.dbc (all 24 WotLK dungeons/raids)
    local entry = DJ.Data and DJ.Data.dungeonWma and DJ.Data.dungeonWma[wmaID]
    local name = entry and entry.areaName
    if not name or name == "" then return false end
    if not wdmProbeTex and UIParent then
        wdmProbeTex = UIParent:CreateTexture(nil, "BACKGROUND")
        wdmProbeTex:Hide()
    end
    if not wdmProbeTex then return false end
    wdmProbeTex:SetTexture(nil)
    if wdmProbeTex:SetTexture("Interface\\WorldMap\\" .. name .. "\\" .. name .. "1_1") then return true end
    wdmProbeTex:SetTexture(nil)
    if wdmProbeTex:SetTexture("Interface\\WorldMap\\" .. name .. "\\" .. name .. "1") then return true end
    return false
end

local function findWmaForDungeon(key)
    if not (DJ.Data and DJ.Data.dungeonWma) then return nil end
    for wmaID, entry in pairs(DJ.Data.dungeonWma) do
        for _, k in ipairs(entry.keys or {}) do
            if k == key then return wmaID end
        end
    end
    return nil
end

local function findBossIndexByNpc(key, npcID)
    if not (npcID and npcID > 0) then return nil end
    local comp = DJ.Data.companion and DJ.Data.companion[key]
    if not (comp and comp.bosses) then return nil end
    for bi, b in ipairs(comp.bosses) do
        if b.npcID == npcID then return bi end
    end
    return nil
end

-- Integrated standalone high-res .blp Dungeon/Raid Map Viewer (with scrollable Boss/Points legend & multi-floor support)
function UI:ShowMap(key, pageIdx)
    local d = key and DJ.Data:GetDungeon(key)
    local maps = d and d.atlasMaps
    if not maps or #maps == 0 then
        DJ:Print(DJ.L["Dungeon map unavailable."])
        return
    end
    pageIdx = math.max(1, math.min(#maps, tonumber(pageIdx) or 1))
    self._lastMapPage = pageIdx
    self._lastMapKey = key
    if not self.mapWindow then
        local mf = CreateFrame("Frame", "DungeonJourneyMapWindow", UIParent)
        self.mapWindow = mf
        self:Backdrop(mf)
        mf:SetSize(828, 578)
        mf:SetPoint("CENTER")
        mf:SetFrameStrata("FULLSCREEN_DIALOG")
        mf:SetToplevel(true)
        mf:EnableMouse(true)
        mf:SetMovable(true)
        mf:SetClampedToScreen(true)
        mf:RegisterForDrag("LeftButton")
        mf:SetScript("OnDragStart", mf.StartMoving)
        mf:SetScript("OnDragStop", function(frame)
            frame:StopMovingOrSizing()
            local point, _, relativePoint, x, y = frame:GetPoint(1)
            if point and type(x) == "number" and type(y) == "number" then
                DJ.db.mapPos = {point = point, relativePoint = relativePoint, x = x, y = y}
            end
        end)
        local close = CreateFrame("Button", "DungeonJourneyMapCloseBtn", mf, "UIPanelCloseButton")
        close:SetPoint("TOPRIGHT", -3, -3)
        mf.title = mf:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
        mf.title:SetPoint("TOPLEFT", 16, -14)
        mf.tex = mf:CreateTexture(nil, "ARTWORK")
        mf.tex:SetSize(512, 512)
        mf.tex:SetPoint("TOPLEFT", 16, -42)

        -- Scrollable Boss & Points Legend panel on the right (replaces Atlas legend)
        local legendBox = CreateFrame("Frame", nil, mf)
        legendBox:SetPoint("TOPLEFT", mf.tex, "TOPRIGHT", 10, 0)
        legendBox:SetPoint("BOTTOMRIGHT", mf, "BOTTOMRIGHT", -16, 42)
        legendBox.bg = legendBox:CreateTexture(nil, "BACKGROUND")
        legendBox.bg:SetTexture("Interface\\Buttons\\WHITE8X8")
        legendBox.bg:SetVertexColor(0.06, 0.05, 0.04, 0.75)
        legendBox.bg:SetAllPoints()
        mf.legendBox = legendBox

        mf.legendTitle = legendBox:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        mf.legendTitle:SetPoint("TOPLEFT", 8, -8)
        mf.legendTitle:SetTextColor(1, 0.84, 0.30)

        local lScroll = CreateFrame("ScrollFrame", "DungeonJourneyMapLegendScroll", legendBox, "UIPanelScrollFrameTemplate")
        lScroll:SetPoint("TOPLEFT", 4, -26)
        lScroll:SetPoint("BOTTOMRIGHT", -24, 6)
        local lContent = CreateFrame("Frame", nil, lScroll)
        lContent:SetWidth(240)
        lContent:SetHeight(1)
        lScroll:SetScrollChild(lContent)
        lScroll:EnableMouseWheel(true)
        lScroll:SetScript("OnMouseWheel", function(s, delta)
            local maxS = math.max(0, lContent:GetHeight() - s:GetHeight())
            local cur = s:GetVerticalScroll() or 0
            s:SetVerticalScroll(math.floor(math.max(0, math.min(maxS, cur - delta * 44)) + 0.5))
        end)
        mf.legendScroll = lScroll
        mf.legendContent = lContent
        mf.legendRows = {}

        mf.prevBtn = self:JournalButton(mf, 122, 22)
        mf.prevBtn:SetPoint("BOTTOMLEFT", 16, 10)
        self:SetButtonIcon(mf.prevBtn, "LEFT", "Interface\\MoneyFrame\\Arrow-Left-Up", 12, 12, nil, 1.00, 0.86, 0.36, 1.0, 7)
        mf.nextBtn = self:JournalButton(mf, 122, 22)
        mf.nextBtn:SetPoint("BOTTOMLEFT", 406, 10)
        self:SetButtonIcon(mf.nextBtn, "RIGHT", "Interface\\MoneyFrame\\Arrow-Right-Up", 12, 12, nil, 1.00, 0.86, 0.36, 1.0, 7)
        mf.pageText = mf:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        mf.pageText:SetPoint("BOTTOMLEFT", 232, 15)

        mf.worldMapBtn = self:JournalButton(mf, 230, 22)
        mf.worldMapBtn:SetPoint("BOTTOMRIGHT", -26, 10)
        mf.resizeGrip = self:AttachCornerResizer(mf, {
            name = "DungeonJourneyMapResizeGrip",
            baseW = 828,
            baseH = 578,
            minScale = 0.65,
            maxScale = 1.35,
            getResetScale = function()
                return (UI.frame and UI.frame:GetScale()) or 1.0
            end,
            onFinish = function(s, pos)
                DJ.db.mapScale = s
                if pos then DJ.db.mapPos = pos end
            end,
            onReset = function(_, pos)
                DJ.db.mapScale = nil
                if pos then DJ.db.mapPos = pos end
            end,
        })
        table.insert(UISpecialFrames, "DungeonJourneyMapWindow")
        if DJ.db and DJ.db.mapPos and type(DJ.db.mapPos.x) == "number" and type(DJ.db.mapPos.y) == "number" then
            mf:ClearAllPoints()
            mf:SetPoint(DJ.db.mapPos.point or "CENTER", UIParent, DJ.db.mapPos.relativePoint or "CENTER", DJ.db.mapPos.x, DJ.db.mapPos.y)
        end
    end
    local mf = self.mapWindow
    local desiredMapScale = (DJ.db and DJ.db.mapScale) or (self.frame and self.frame:GetScale()) or 1
    mf:SetScale(self:ClampWindowScale(desiredMapScale, mf:GetWidth() or 828, 578, 1.35))
    local mapKey = maps[pageIdx]
    local texPath = "Interface\\AddOns\\DungeonJourney\\Media\\Maps\\" .. mapKey
    local ok, loaded = pcall(mf.tex.SetTexture, mf.tex, texPath)
    if not ok or not loaded then
        DJ:Print(DJ.L["Dungeon map unavailable."])
        return
    end

    local legend = (DJ.activeLanguage == "ruRU" and DJ.Data.atlasLegendsRu and DJ.Data.atlasLegendsRu[mapKey])
        or (DJ.Data.atlasLegends and DJ.Data.atlasLegends[mapKey])
    local qIndex = DJ.DungeonMapPins and DJ.DungeonMapPins.DungeonQuestIndex and DJ.DungeonMapPins:DungeonQuestIndex(key) or { byNpc = {}, activeList = {} }
    local hasLegend = (legend and #legend > 0) or (#qIndex.activeList > 0)
    mf:SetWidth(hasLegend and 828 or 548)
    Compat.SetShown(mf.legendBox, hasLegend)

    if hasLegend then
        mf.legendTitle:SetText(DJ.L["Map Legend & Bosses"])
        local y = 2
        local rowW = 240
        local rowCount = 0

        local function nextLegendRow()
            rowCount = rowCount + 1
            local row = mf.legendRows[rowCount]
            if not row then
                row = CreateFrame("Button", nil, mf.legendContent)
                row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
                row.fs = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                row.fs:SetPoint("TOPLEFT", 4, -2)
                row.fs:SetPoint("TOPRIGHT", -4, -2)
                row.fs:SetJustifyH("LEFT")
                if row.fs.SetWordWrap then row.fs:SetWordWrap(true) end
                mf.legendRows[rowCount] = row
            end
            return row
        end

        -- 1. Active and ready dungeon quests (including ground items/objects and trash targets)
        if #qIndex.activeList > 0 then
            local hdr = nextLegendRow()
            hdr.fs:SetWidth(rowW - 8)
            hdr.fs:SetText("|cff38c8ff" .. DJ.L["Active Quests"] .. "|r")
            local hH = math.max(16, math.ceil(hdr.fs:GetStringHeight() or 16) + 4)
            hdr:SetSize(rowW, hH)
            hdr:ClearAllPoints()
            hdr:SetPoint("TOPLEFT", 0, -y)
            hdr:EnableMouse(false)
            hdr:SetScript("OnClick", nil); hdr:SetScript("OnEnter", nil); hdr:SetScript("OnLeave", nil)
            hdr:Show()
            y = y + hH + 1

            for _, aq in ipairs(qIndex.activeList) do
                local row = nextLegendRow()
                local tag = aq.status == "objective_complete" and "|cff58f078?|r " or "|cff38c8ff•|r "
                local label = tag .. "|cffffe699" .. DJ.Tracker:Title(aq.id) .. "|r"
                if aq.targets and #aq.targets > 0 then
                    local parts = {}
                    for ti = 1, math.min(3, #aq.targets) do
                        local t = aq.targets[ti]
                        local tName = t.label or DJ:Tr(t.name)
                        if t.isItem then
                            parts[#parts + 1] = "|cffffc850[" .. DJ.L["Item"] .. "]|r " .. tName
                        elseif t.isTurnIn then
                            parts[#parts + 1] = "|cff58f078[?]|r " .. tName
                        else
                            parts[#parts + 1] = tName
                        end
                    end
                    label = label .. "\n   |cffb0aa9c" .. table.concat(parts, ", ") .. "|r"
                end
                row.fs:SetWidth(rowW - 8)
                row.fs:SetText(label)
                local textH = math.max(16, math.ceil(row.fs:GetStringHeight() or 16) + 5)
                row:SetSize(rowW, textH)
                row:ClearAllPoints()
                row:SetPoint("TOPLEFT", 0, -y)
                y = y + textH + 2
                local clickQ = aq.id
                row:EnableMouse(true)
                row:SetScript("OnClick", function()
                    if DJ.UI and DJ.UI.Quest then DJ.UI:Quest(clickQ) end
                end)
                self:Tooltip(row, DJ.Tracker:Title(aq.id), DJ.L["Click: Open quest in DungeonJourney"])
                row:Show()
            end
            y = y + 6
        end

        -- 2. Numbered Atlas Map Legend with inline quest badges + rich boss/quest tooltips
        for _, entry in ipairs(legend or {}) do
            local row = nextLegendRow()
            local npcQuests = entry.n and qIndex.byNpc[entry.n] or nil
            local badge = ""
            if npcQuests and #npcQuests > 0 then
                local hasDone, hasActive = false, false
                for _, qe in ipairs(npcQuests) do
                    if qe.status == "objective_complete" then hasDone = true
                    elseif qe.status == "accepted" then hasActive = true end
                end
                if hasDone then
                    badge = " |cff58f078[?]|r"
                elseif hasActive then
                    badge = " |cff38c8ff[•]|r"
                else
                    badge = " |cffffd100[!]|r"
                end
            end

            row.fs:SetWidth(rowW - 8)
            row.fs:SetText((entry.t or "") .. badge)
            local textH = math.max(15, math.ceil(row.fs:GetStringHeight() or 15) + 4)
            row:SetSize(rowW, textH)
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", 0, -y)
            y = y + textH + 1

            local bossIdx = findBossIndexByNpc(key, entry.n)
            if bossIdx or (npcQuests and #npcQuests > 0) then
                row:EnableMouse(true)
                local clickKey, clickIdx, clickQuests, cleanTitle = key, bossIdx, npcQuests, (entry.t or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
                row:SetScript("OnClick", function()
                    if clickIdx then
                        UI:PrepareBoss(clickKey, clickIdx)
                    elseif clickQuests and clickQuests[1] and DJ.UI and DJ.UI.Quest then
                        DJ.UI:Quest(clickQuests[1].id)
                    end
                end)
                row:SetScript("OnEnter", function(s)
                    if DJ.DungeonMapPins and DJ.DungeonMapPins.PopulateLegendTooltip then
                        DJ.DungeonMapPins:PopulateLegendTooltip(s, clickKey, clickIdx, cleanTitle, clickQuests)
                    end
                end)
                row:SetScript("OnLeave", function() GameTooltip:Hide() end)
            else
                row:EnableMouse(false)
                row:SetScript("OnClick", nil)
                row:SetScript("OnEnter", nil)
                row:SetScript("OnLeave", nil)
            end
            row:Show()
        end
        for idx = rowCount + 1, #mf.legendRows do
            mf.legendRows[idx]:Hide()
        end
        mf.legendContent:SetHeight(math.max(1, y + 8))
        mf.legendScroll:SetVerticalScroll(0)
    end

    local wmaID = findWmaForDungeon(key)
    local canOpenWorldMap = wmaID ~= nil and SetMapByID ~= nil and hasClientWorldMap(wmaID)
    Compat.SetShown(mf.worldMapBtn, canOpenWorldMap)
    if canOpenWorldMap then
        mf.worldMapBtn:SetText(DJ.L["Open Interactive Map (M)"])
        local targetWma = wmaID
        mf.worldMapBtn:SetScript("OnClick", function()
            mf:Hide()
            if WorldMapFrame and not WorldMapFrame:IsShown() then
                if ToggleFrame then ToggleFrame(WorldMapFrame) else WorldMapFrame:Show() end
            end
            pcall(SetMapByID, targetWma)
            if DJ.DungeonMapPins then DJ.DungeonMapPins:Refresh() end
        end)
    end

    mf.title:SetText(DJ:Tr(d.name))
    mf.prevBtn:SetText(DJ.L["Prev Map"])
    mf.nextBtn:SetText(DJ.L["Next Map"])
    Compat.SetShown(mf.prevBtn, #maps > 1)
    Compat.SetShown(mf.nextBtn, #maps > 1)
    Compat.SetShown(mf.pageText, #maps > 1)
    Compat.SetEnabled(mf.prevBtn, pageIdx > 1)
    Compat.SetEnabled(mf.nextBtn, pageIdx < #maps)
    mf.pageText:SetText(DJ:F("Map {1}/{2}", pageIdx, #maps))
    mf.prevBtn:SetScript("OnClick", function() UI:ShowMap(key, pageIdx - 1) end)
    mf.nextBtn:SetScript("OnClick", function() UI:ShowMap(key, pageIdx + 1) end)
    mf:Show()
end

function UI:Report(title, lines)
    if not self.report then
        local f = CreateFrame("Frame", "DungeonJourneyReport", UIParent)
        self.report = f
        self:Backdrop(f)
        f:SetSize(780, 470)
        f:SetPoint("CENTER")
        f:SetFrameStrata("FULLSCREEN_DIALOG")
        f:SetToplevel(true)
        f:EnableMouse(true)
        f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
        f.title:SetPoint("TOPLEFT", 18, -18)
        local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
        close:SetPoint("TOPRIGHT")
        close:SetScript("OnClick", function() f:Hide() end)
        local s = CreateFrame("ScrollFrame", "DungeonJourneyReportScroll", f, "UIPanelScrollFrameTemplate")
        s:SetPoint("TOPLEFT", 18, -50)
        s:SetPoint("BOTTOMRIGHT", -38, 18)
        local edit = CreateFrame("EditBox", nil, s)
        edit:SetMultiLine(true)
        edit:SetAutoFocus(false)
        edit:SetFontObject("ChatFontNormal")
        edit:SetWidth(710)
        edit:SetHeight(380)
        edit:SetScript("OnTextChanged", function(box)
            local txt = box:GetText() or ""
            local _, nl = txt:gsub("\n", "\n")
            box:SetHeight(math.max(380, (nl + 1) * 16 + 16))
        end)
        edit:SetScript("OnEscapePressed", function() f:Hide() end)
        s:SetScrollChild(edit)
        f.edit, f.scroll = edit, s
        table.insert(UISpecialFrames, "DungeonJourneyReport")
    end
    self.report:SetScale(self.frame and self.frame:GetScale() or math.min(1, UIParent:GetWidth() / 800))
    self.report.title:SetText(title)
    self.report.edit:SetText(table.concat(lines, "\n"))
    self.report.edit:SetCursorPosition(0)
    self.report.scroll:SetVerticalScroll(0)
    self.report:Show()
end
