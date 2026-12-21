local _, DJ = ...
local UI = DJ.UI
local LF = DJ.LootFilter
local Compat = DJ.Compat

local GOLD = {0.85, 0.72, 0.38}

local function countKeys(tbl)
    local n = 0
    for _, v in pairs(tbl or {}) do
        if v then n = n + 1 end
    end
    return n
end

local function makeDropdownMenu(parent, width, height)
    local m = CreateFrame("Frame", nil, parent)
    m:SetSize(width, height)
    m:SetFrameStrata("TOOLTIP")
    m:SetToplevel(true)
    m:EnableMouse(true)
    m:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 12,
        insets = {left = 3, right = 3, top = 3, bottom = 3},
    })
    m:SetBackdropColor(0.05, 0.048, 0.04, 0.98)
    m:SetBackdropBorderColor(0.75, 0.62, 0.30, 1)
    m:Hide()
    return m
end

local function makeCheckRow(parent, x, y, width, onClick)
    local btn = CreateFrame("Button", nil, parent)
    btn:SetSize(width, 22)
    btn:SetPoint("TOPLEFT", x, y)
    btn:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
    btn.box = btn:CreateTexture(nil, "ARTWORK")
    btn.box:SetSize(18, 18)
    btn.box:SetPoint("LEFT", 2, 0)
    btn.box:SetTexture("Interface\\Buttons\\UI-CheckBox-Up")
    btn.check = btn:CreateTexture(nil, "OVERLAY")
    btn.check:SetAllPoints(btn.box)
    btn.check:SetTexture("Interface\\Buttons\\UI-CheckBox-Check")
    btn.check:Hide()
    btn.label = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    btn.label:SetPoint("LEFT", btn.box, "RIGHT", 4, 0)
    btn.label:SetPoint("RIGHT", btn, "RIGHT", -2, 0)
    btn.label:SetJustifyH("LEFT")
    btn:SetScript("OnClick", onClick)
    return btn
end

function UI:HideLootFilterMenus()
    local w = self.lootFilterWin
    if not w or not w.menus then return end
    for _, m in ipairs(w.menus) do
        m:Hide()
    end
end

local function notifyFilterChanged()
    UI:RefreshLootFilterWindow()
    if UI.UpdateTabs then UI:UpdateTabs() end
    if UI.frame and UI.frame:IsShown() then
        UI:Refresh()
    end
end

function UI:CreateLootFilterWindow()
    if self.lootFilterWin then return self.lootFilterWin end
    local L = DJ.L

    local w = CreateFrame("Frame", "DungeonJourneyLootFilterWindow", UIParent)
    self.lootFilterWin = w
    self:Backdrop(w)
    w:SetBackdropBorderColor(0.85, 0.70, 0.35, 1)
    w:SetSize(510, 670)
    local lp = DJ.db and DJ.db.lootFilterPos
    if lp and type(lp.x) == "number" and type(lp.y) == "number" then
        w:SetPoint(lp.point or "CENTER", UIParent, lp.relativePoint or "CENTER", lp.x, lp.y)
    else
        w:SetPoint("CENTER", 140, 0)
    end
    w:SetFrameStrata("FULLSCREEN_DIALOG")
    w:SetToplevel(true)
    w:EnableMouse(true)
    w:SetMovable(true)
    w:SetClampedToScreen(true)
    w:RegisterForDrag("LeftButton")
    w:SetScript("OnDragStart", function(f)
        UI:HideLootFilterMenus()
        f:StartMoving()
    end)
    w:SetScript("OnDragStop", function(f)
        f:StopMovingOrSizing()
        if DJ.db then
            local point, _, relativePoint, x, y = f:GetPoint(1)
            if point and type(x) == "number" and type(y) == "number" then
                DJ.db.lootFilterPos = {point = point, relativePoint = relativePoint, x = x, y = y}
            end
        end
    end)
    w:SetScript("OnHide", function() UI:HideLootFilterMenus() end)
    table.insert(UISpecialFrames, "DungeonJourneyLootFilterWindow")

    w.menus = {}

    -- Header
    w.title = w:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    w.title:SetPoint("TOPLEFT", 16, -14)
    w.title:SetFont(DJ:Font("Fonts\\MORPHEUS.TTF"), 18, "OUTLINE")
    w.title:SetTextColor(unpack(GOLD))

    local close = CreateFrame("Button", nil, w, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", -3, -3)
    close:SetScript("OnClick", function() w:Hide() end)

    w.masterBtn = UI:JournalButton(w, 112, 22)
    w.masterBtn:SetPoint("TOPRIGHT", -34, -12)
    w.masterBtn:SetScript("OnClick", function()
        local db = LF:Settings()
        db.enabled = not db.enabled
        notifyFilterChanged()
    end)

    w.resetBtn = UI:JournalButton(w, 88, 22)
    w.resetBtn:SetPoint("RIGHT", w.masterBtn, "LEFT", -6, 0)
    w.resetBtn:SetScript("OnClick", function()
        UI:HideLootFilterMenus()
        LF:Reset()
        notifyFilterChanged()
    end)

    local topRule = w:CreateTexture(nil, "ARTWORK")
    topRule:SetTexture("Interface\\Buttons\\WHITE8X8")
    topRule:SetVertexColor(0.75, 0.60, 0.28, 0.85)
    topRule:SetHeight(1)
    topRule:SetPoint("TOPLEFT", 14, -40)
    topRule:SetPoint("TOPRIGHT", -14, -40)

    -- Row 1: Class Selector & Spec Selector
    w.classBtn = UI:JournalButton(w, 236, 24)
    w.classBtn:SetPoint("TOPLEFT", 14, -48)
    UI:SetButtonIcon(w.classBtn, "RIGHT", "Interface\\Buttons\\UI-SortArrow", 9, 8, {0, 0.5625, 0, 1.0}, 0.95, 0.82, 0.42, 0.92, 8)

    w.specBtn = UI:JournalButton(w, 236, 24)
    w.specBtn:SetPoint("TOPRIGHT", -14, -48)
    UI:SetButtonIcon(w.specBtn, "RIGHT", "Interface\\Buttons\\UI-SortArrow", 9, 8, {0, 0.5625, 0, 1.0}, 0.95, 0.82, 0.42, 0.92, 8)

    -- Class Menu
    local classMenu = makeDropdownMenu(w.classBtn, 236, 12 * 22 + 12)
    classMenu:SetPoint("TOPLEFT", w.classBtn, "BOTTOMLEFT", 0, -2)
    w.menus[#w.menus + 1] = classMenu
    w.classMenu = classMenu
    classMenu.rows = {}

    local classChoices = {
        {key = "PLAYER", isAuto = true},
        {key = "ALL",    isAll = true},
    }
    for _, c in ipairs(LF.CLASSES) do classChoices[#classChoices + 1] = c end

    for i, entry in ipairs(classChoices) do
        local r = CreateFrame("Button", nil, classMenu)
        r:SetSize(224, 21)
        r:SetPoint("TOPLEFT", 6, -6 - (i - 1) * 22)
        r:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
        r.icon = r:CreateTexture(nil, "ARTWORK")
        r.icon:SetSize(16, 16)
        r.icon:SetPoint("LEFT", 4, 0)
        r.check = r:CreateTexture(nil, "OVERLAY")
        r.check:SetSize(12, 12)
        r.check:SetPoint("RIGHT", -6, 0)
        r.check:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
        r.check:Hide()
        r.text = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        r.text:SetPoint("LEFT", 24, 0)
        r.text:SetPoint("RIGHT", -22, 0)
        r.text:SetJustifyH("LEFT")
        r.entry = entry
        r:SetScript("OnClick", function()
            local db = LF:Settings()
            db.classKey = entry.key
            db.enabled = true
            local resolved = LF:ResolvedClass(db)
            if db.specKey and LF.SPEC_BY_KEY[db.specKey] and resolved and LF.SPEC_BY_KEY[db.specKey].class ~= resolved then
                db.specKey = nil
            end
            classMenu:Hide()
            notifyFilterChanged()
        end)
        classMenu.rows[i] = r
    end

    w.classBtn:SetScript("OnClick", function()
        local wasShown = classMenu:IsShown()
        UI:HideLootFilterMenus()
        if not wasShown then
            classMenu:SetFrameLevel(w:GetFrameLevel() + 40)
            classMenu:Show()
        end
    end)

    -- Spec Menu (rebuilt dynamically on open depending on resolved class)
    local specMenu = makeDropdownMenu(w.specBtn, 250, 160)
    specMenu:SetPoint("TOPRIGHT", w.specBtn, "BOTTOMRIGHT", 0, -2)
    w.menus[#w.menus + 1] = specMenu
    w.specMenu = specMenu
    specMenu.pool = {}

    w.specBtn:SetScript("OnClick", function()
        local wasShown = specMenu:IsShown()
        UI:HideLootFilterMenus()
        if not wasShown then
            UI:PopulateSpecMenu()
            specMenu:SetFrameLevel(w:GetFrameLevel() + 40)
            specMenu:Show()
        end
    end)

    -- Row 2: Armor, Slot, Weapon Dropdowns
    w.armorBtn = UI:JournalButton(w, 154, 24)
    w.armorBtn:SetPoint("TOPLEFT", 14, -78)
    UI:SetButtonIcon(w.armorBtn, "RIGHT", "Interface\\Buttons\\UI-SortArrow", 9, 8, {0, 0.5625, 0, 1.0}, 0.95, 0.82, 0.42, 0.92, 7)

    w.slotBtn = UI:JournalButton(w, 154, 24)
    w.slotBtn:SetPoint("LEFT", w.armorBtn, "RIGHT", 10, 0)
    UI:SetButtonIcon(w.slotBtn, "RIGHT", "Interface\\Buttons\\UI-SortArrow", 9, 8, {0, 0.5625, 0, 1.0}, 0.95, 0.82, 0.42, 0.92, 7)

    w.weaponBtn = UI:JournalButton(w, 154, 24)
    w.weaponBtn:SetPoint("TOPRIGHT", -14, -78)
    UI:SetButtonIcon(w.weaponBtn, "RIGHT", "Interface\\Buttons\\UI-SortArrow", 9, 8, {0, 0.5625, 0, 1.0}, 0.95, 0.82, 0.42, 0.92, 7)

    -- Armor multi-select menu
    local armorMenu = makeDropdownMenu(w.armorBtn, 180, (#LF.ARMOR_CHOICES + 1) * 22 + 12)
    armorMenu:SetPoint("TOPLEFT", w.armorBtn, "BOTTOMLEFT", 0, -2)
    w.menus[#w.menus + 1] = armorMenu
    armorMenu.rows = {}
    for i, ch in ipairs(LF.ARMOR_CHOICES) do
        local key = ch.key
        local r = makeCheckRow(armorMenu, 6, -6 - (i - 1) * 22, 168, function()
            local db = LF:Settings()
            db.armorTypes[key] = not db.armorTypes[key] or nil
            db.enabled = true
            notifyFilterChanged()
        end)
        r.choice = ch
        armorMenu.rows[i] = r
    end
    armorMenu.clearBtn = UI:JournalButton(armorMenu, 164, 20)
    armorMenu.clearBtn:SetPoint("BOTTOM", 0, 6)
    armorMenu.clearBtn:SetScript("OnClick", function()
        wipe(LF:Settings().armorTypes)
        notifyFilterChanged()
    end)
    w.armorMenu = armorMenu
    w.armorBtn:SetScript("OnClick", function()
        local wasShown = armorMenu:IsShown()
        UI:HideLootFilterMenus()
        if not wasShown then armorMenu:SetFrameLevel(w:GetFrameLevel() + 40); armorMenu:Show() end
    end)

    -- Slot 2-column multi-select menu
    local slotRows = math.ceil(#LF.SLOT_CHOICES / 2)
    local slotMenu = makeDropdownMenu(w.slotBtn, 310, slotRows * 22 + 34)
    slotMenu:SetPoint("TOP", w.slotBtn, "BOTTOM", 0, -2)
    w.menus[#w.menus + 1] = slotMenu
    slotMenu.rows = {}
    for i, ch in ipairs(LF.SLOT_CHOICES) do
        local key = ch.key
        local col = (i - 1) % 2
        local row = math.floor((i - 1) / 2)
        local r = makeCheckRow(slotMenu, 6 + col * 150, -6 - row * 22, 146, function()
            local db = LF:Settings()
            db.slots[key] = not db.slots[key] or nil
            db.enabled = true
            notifyFilterChanged()
        end)
        r.choice = ch
        slotMenu.rows[i] = r
    end
    slotMenu.clearBtn = UI:JournalButton(slotMenu, 180, 20)
    slotMenu.clearBtn:SetPoint("BOTTOM", 0, 6)
    slotMenu.clearBtn:SetScript("OnClick", function()
        wipe(LF:Settings().slots)
        notifyFilterChanged()
    end)
    w.slotMenu = slotMenu
    w.slotBtn:SetScript("OnClick", function()
        local wasShown = slotMenu:IsShown()
        UI:HideLootFilterMenus()
        if not wasShown then slotMenu:SetFrameLevel(w:GetFrameLevel() + 40); slotMenu:Show() end
    end)

    -- Weapon 2-column multi-select menu
    local wepRows = math.ceil(#LF.WEAPON_CHOICES / 2)
    local weaponMenu = makeDropdownMenu(w.weaponBtn, 326, wepRows * 22 + 34)
    weaponMenu:SetPoint("TOPRIGHT", w.weaponBtn, "BOTTOMRIGHT", 0, -2)
    w.menus[#w.menus + 1] = weaponMenu
    weaponMenu.rows = {}
    for i, ch in ipairs(LF.WEAPON_CHOICES) do
        local key = ch.key
        local col = (i - 1) % 2
        local row = math.floor((i - 1) / 2)
        local r = makeCheckRow(weaponMenu, 6 + col * 158, -6 - row * 22, 154, function()
            local db = LF:Settings()
            db.weaponTypes[key] = not db.weaponTypes[key] or nil
            db.enabled = true
            notifyFilterChanged()
        end)
        r.choice = ch
        weaponMenu.rows[i] = r
    end
    weaponMenu.clearBtn = UI:JournalButton(weaponMenu, 180, 20)
    weaponMenu.clearBtn:SetPoint("BOTTOM", 0, 6)
    weaponMenu.clearBtn:SetScript("OnClick", function()
        wipe(LF:Settings().weaponTypes)
        notifyFilterChanged()
    end)
    w.weaponMenu = weaponMenu
    w.weaponBtn:SetScript("OnClick", function()
        local wasShown = weaponMenu:IsShown()
        UI:HideLootFilterMenus()
        if not wasShown then weaponMenu:SetFrameLevel(w:GetFrameLevel() + 40); weaponMenu:Show() end
    end)

    -- Row 3 & 4: Core Toggles
    w.strictArmorChk = makeCheckRow(w, 14, -110, 236, function()
        local db = LF:Settings()
        db.strictArmor = not db.strictArmor
        notifyFilterChanged()
    end)
    w.bisOnlyChk = makeCheckRow(w, 260, -110, 236, function()
        local db = LF:Settings()
        db.bisOnly = not db.bisOnly
        if db.bisOnly then db.enabled = true end
        notifyFilterChanged()
    end)
    w.hideModeChk = makeCheckRow(w, 14, -134, 236, function()
        local db = LF:Settings()
        db.mode = (db.mode == "hide") and "dim" or "hide"
        notifyFilterChanged()
    end)
    w.hideRecipesChk = makeCheckRow(w, 260, -134, 236, function()
        local db = LF:Settings()
        db.hideRecipes = not db.hideRecipes
        if db.hideRecipes then db.enabled = true end
        notifyFilterChanged()
    end)

    w.noLegendariesChk = makeCheckRow(w, 14, -158, 482, function()
        local db = LF:Settings()
        db.noLegendaries = not db.noLegendaries
        if db.noLegendaries then db.enabled = true end
        notifyFilterChanged()
    end)
    w.noLegendariesChk:SetScript("OnEnter", function(self)
        if not GameTooltip then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(DJ:F("BiS without {1} Shadowmourne & {2} Val'anyr", LF.LEGENDARY_ICONS.sm, LF.LEGENDARY_ICONS.val), 1, 0.85, 0.30)
        GameTooltip:AddLine(DJ.L["Excludes Shadowmourne, Val'anyr, and legendary-only off-pieces (e.g. Fury Warrior SM boots/wrists) from BiS highlights and BiS-only results, keeping non-legendary BiS picks (Glorenzelg, Cryptmaker, Oathbinder, Returning Footfalls, Royal Scepter)."], 0.90, 0.88, 0.82, true)
        GameTooltip:Show()
    end)
    w.noLegendariesChk:SetScript("OnLeave", function()
        if GameTooltip then GameTooltip:Hide() end
    end)

    w.onlyMatchingDungeonsChk = makeCheckRow(w, 14, -182, 482, function()
        local db = LF:Settings()
        db.onlyMatchingDungeons = not db.onlyMatchingDungeons
        if db.onlyMatchingDungeons then db.enabled = true end
        notifyFilterChanged()
    end)

    -- Row 5: equipment level range (1-80) and leveling brackets
    local function makeSmallEditBox(parent, width, height)
        local wrap = CreateFrame("Frame", nil, parent)
        wrap:SetSize(width, height)
        wrap:SetBackdrop({
            bgFile = "Interface\\Buttons\\WHITE8X8",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            tile = true, tileSize = 16, edgeSize = 10,
            insets = {left = 2, right = 2, top = 2, bottom = 2},
        })
        wrap:SetBackdropColor(0.04, 0.035, 0.03, 0.96)
        wrap:SetBackdropBorderColor(0.55, 0.42, 0.20, 1)
        local eb = CreateFrame("EditBox", nil, wrap)
        eb:SetPoint("TOPLEFT", 4, -2)
        eb:SetPoint("BOTTOMRIGHT", -4, 2)
        eb:SetAutoFocus(false)
        eb:SetFontObject("GameFontHighlightSmall")
        eb:SetMaxLetters(2)
        if eb.SetJustifyH then eb:SetJustifyH("CENTER") end
        eb:SetTextColor(1.0, 0.88, 0.38)
        eb.wrap = wrap
        return eb
    end

    w.reqLvlLabel = w:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    w.reqLvlLabel:SetPoint("TOPLEFT", 16, -214)
    w.reqLvlLabel:SetTextColor(0.92, 0.82, 0.50)

    local function applyTypedReqRange()
        local lo = tonumber(w.reqMinBox:GetText()) or 0
        local hi = tonumber(w.reqMaxBox:GetText()) or 0
        LF:SetReqLevelRange(lo, hi)
        notifyFilterChanged()
    end

    w.reqMinMinus = UI:JournalButton(w, 20, 20)
    w.reqMinMinus:SetPoint("TOPLEFT", 148, -210)
    UI:SetButtonIcon(w.reqMinMinus, "CENTER", "Interface\\Buttons\\UI-MinusButton-Up", 13, 13, nil, 1.00, 0.86, 0.36, 1.0)
    w.reqMinMinus:SetScript("OnClick", function()
        local db = LF:Settings()
        local step = (IsShiftKeyDown and IsShiftKeyDown()) and 5 or 1
        local cur = (db.minReqLevel and db.minReqLevel > 0) and db.minReqLevel or 1
        LF:SetReqLevelRange(math.max(0, cur - step), db.maxReqLevel)
        notifyFilterChanged()
    end)

    w.reqMinBox = makeSmallEditBox(w, 36, 20)
    w.reqMinBox.wrap:SetPoint("LEFT", w.reqMinMinus, "RIGHT", 2, 0)
    w.reqMinBox:SetScript("OnEnterPressed", function(eb) eb:ClearFocus(); applyTypedReqRange() end)
    w.reqMinBox:SetScript("OnEscapePressed", function(eb) eb:ClearFocus(); UI:RefreshLootFilterWindow() end)
    w.reqMinBox:SetScript("OnEditFocusLost", function() applyTypedReqRange() end)

    w.reqMinPlus = UI:JournalButton(w, 20, 20)
    w.reqMinPlus:SetPoint("LEFT", w.reqMinBox.wrap, "RIGHT", 2, 0)
    UI:SetButtonIcon(w.reqMinPlus, "CENTER", "Interface\\Buttons\\UI-PlusButton-Up", 13, 13, nil, 1.00, 0.86, 0.36, 1.0)
    w.reqMinPlus:SetScript("OnClick", function()
        local db = LF:Settings()
        local step = (IsShiftKeyDown and IsShiftKeyDown()) and 5 or 1
        local lo = math.min(80, (db.minReqLevel or 0) + step)
        local hi = db.maxReqLevel or 0
        if hi > 0 and hi < lo then hi = lo end
        LF:SetReqLevelRange(lo, hi)
        notifyFilterChanged()
    end)

    local dash = w:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    dash:SetPoint("LEFT", w.reqMinPlus, "RIGHT", 5, 0)
    dash:SetText("–")

    w.reqMaxMinus = UI:JournalButton(w, 20, 20)
    w.reqMaxMinus:SetPoint("LEFT", dash, "RIGHT", 5, 0)
    UI:SetButtonIcon(w.reqMaxMinus, "CENTER", "Interface\\Buttons\\UI-MinusButton-Up", 13, 13, nil, 1.00, 0.86, 0.36, 1.0)
    w.reqMaxMinus:SetScript("OnClick", function()
        local db = LF:Settings()
        local step = (IsShiftKeyDown and IsShiftKeyDown()) and 5 or 1
        local cur = (db.maxReqLevel and db.maxReqLevel > 0) and db.maxReqLevel or 80
        local hi = math.max(1, cur - step)
        local lo = db.minReqLevel or 0
        if lo > hi then lo = hi end
        LF:SetReqLevelRange(lo, hi)
        notifyFilterChanged()
    end)

    w.reqMaxBox = makeSmallEditBox(w, 36, 20)
    w.reqMaxBox.wrap:SetPoint("LEFT", w.reqMaxMinus, "RIGHT", 2, 0)
    w.reqMaxBox:SetScript("OnEnterPressed", function(eb) eb:ClearFocus(); applyTypedReqRange() end)
    w.reqMaxBox:SetScript("OnEscapePressed", function(eb) eb:ClearFocus(); UI:RefreshLootFilterWindow() end)
    w.reqMaxBox:SetScript("OnEditFocusLost", function() applyTypedReqRange() end)

    w.reqMaxPlus = UI:JournalButton(w, 20, 20)
    w.reqMaxPlus:SetPoint("LEFT", w.reqMaxBox.wrap, "RIGHT", 2, 0)
    UI:SetButtonIcon(w.reqMaxPlus, "CENTER", "Interface\\Buttons\\UI-PlusButton-Up", 13, 13, nil, 1.00, 0.86, 0.36, 1.0)
    w.reqMaxPlus:SetScript("OnClick", function()
        local db = LF:Settings()
        local step = (IsShiftKeyDown and IsShiftKeyDown()) and 5 or 1
        local cur = (db.maxReqLevel and db.maxReqLevel > 0) and db.maxReqLevel or math.max(1, db.minReqLevel or 1)
        LF:SetReqLevelRange(db.minReqLevel, math.min(80, cur + step))
        notifyFilterChanged()
    end)

    w.reqMyLvlBtn = UI:JournalButton(w, 92, 20)
    w.reqMyLvlBtn:SetPoint("LEFT", w.reqMaxPlus, "RIGHT", 8, 0)
    w.reqMyLvlBtn:SetScript("OnClick", function()
        LF:SetPlayerLevelBracket()
        notifyFilterChanged()
    end)

    w.reqAllBtn = UI:JournalButton(w, 56, 20)
    w.reqAllBtn:SetPoint("TOPRIGHT", -14, -210)
    w.reqAllBtn:SetScript("OnClick", function()
        LF:SetReqLevelRange(0, 0)
        notifyFilterChanged()
    end)

    w.reqBrackets = {}
    local lvlBrackets = {
        {lo = 10, hi = 20, label = "10–20"},
        {lo = 20, hi = 30, label = "20–30"},
        {lo = 30, hi = 40, label = "30–40"},
        {lo = 40, hi = 50, label = "40–50"},
        {lo = 50, hi = 59, label = "50–59"},
        {lo = 60, hi = 60, label = "60"},
        {lo = 61, hi = 69, label = "61–69"},
        {lo = 70, hi = 79, label = "70–79"},
        {lo = 80, hi = 80, label = "80"},
    }
    local bx = 14
    for i, br in ipairs(lvlBrackets) do
        local bw = (br.lo == br.hi) and 42 or 52
        local bb = UI:JournalButton(w, bw, 20)
        bb:SetPoint("TOPLEFT", bx, -235)
        bb:SetText(br.label)
        bb.lo, bb.hi = br.lo, br.hi
        bb:SetScript("OnClick", function()
            local db = LF:Settings()
            if db.minReqLevel == br.lo and db.maxReqLevel == br.hi then
                LF:SetReqLevelRange(0, 0)
            else
                LF:SetReqLevelRange(br.lo, br.hi)
            end
            notifyFilterChanged()
        end)
        w.reqBrackets[i] = bb
        bx = bx + bw + 4
    end

    -- Row 6: Min iLvl Quick Selector
    w.ilvlLabel = w:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    w.ilvlLabel:SetPoint("TOPLEFT", 16, -266)
    w.ilvlLabel:SetTextColor(0.92, 0.82, 0.50)

    w.ilvlMinus = UI:JournalButton(w, 24, 20)
    w.ilvlMinus:SetPoint("TOPLEFT", 156, -262)
    UI:SetButtonIcon(w.ilvlMinus, "CENTER", "Interface\\Buttons\\UI-MinusButton-Up", 13, 13, nil, 1.00, 0.86, 0.36, 1.0)
    w.ilvlMinus:SetScript("OnClick", function()
        local db = LF:Settings()
        db.minIlvl = math.max(0, (db.minIlvl or 0) - 10)
        notifyFilterChanged()
    end)

    w.ilvlVal = w:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    w.ilvlVal:SetSize(48, 20)
    w.ilvlVal:SetPoint("LEFT", w.ilvlMinus, "RIGHT", 2, 0)
    w.ilvlVal:SetJustifyH("CENTER")

    w.ilvlPlus = UI:JournalButton(w, 24, 20)
    w.ilvlPlus:SetPoint("LEFT", w.ilvlVal, "RIGHT", 2, 0)
    UI:SetButtonIcon(w.ilvlPlus, "CENTER", "Interface\\Buttons\\UI-PlusButton-Up", 13, 13, nil, 1.00, 0.86, 0.36, 1.0)
    w.ilvlPlus:SetScript("OnClick", function()
        local db = LF:Settings()
        db.minIlvl = math.min(284, (db.minIlvl or 0) + 10)
        db.enabled = true
        notifyFilterChanged()
    end)

    w.ilvlPresets = {}
    local presets = {0, 60, 115, 200, 232, 251}
    local px = 262
    for i, val in ipairs(presets) do
        local pb = UI:JournalButton(w, 38, 20)
        pb:SetPoint("TOPLEFT", px, -262)
        pb:SetText(val == 0 and L["All"] or tostring(val))
        pb.val = val
        pb:SetScript("OnClick", function()
            local db = LF:Settings()
            db.minIlvl = val
            if val > 0 then db.enabled = true end
            notifyFilterChanged()
        end)
        w.ilvlPresets[i] = pb
        px = px + 39
    end

    -- Divider before Stats
    local midRule = w:CreateTexture(nil, "ARTWORK")
    midRule:SetTexture("Interface\\Buttons\\WHITE8X8")
    midRule:SetVertexColor(0.6, 0.48, 0.22, 0.7)
    midRule:SetHeight(1)
    midRule:SetPoint("TOPLEFT", 14, -290)
    midRule:SetPoint("TOPRIGHT", -14, -290)

    -- Stats Header + AND/OR Switch + Copy-from-Spec Button
    w.statsTitle = w:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    w.statsTitle:SetPoint("TOPLEFT", 16, -299)
    w.statsTitle:SetTextColor(unpack(GOLD))

    w.matchModeBtn = UI:JournalButton(w, 156, 20)
    w.matchModeBtn:SetPoint("TOPRIGHT", -14, -296)
    w.matchModeBtn:SetScript("OnClick", function()
        local db = LF:Settings()
        db.matchAllStats = not db.matchAllStats
        notifyFilterChanged()
    end)

    w.clearStatsBtn = UI:JournalButton(w, 112, 20)
    w.clearStatsBtn:SetPoint("RIGHT", w.matchModeBtn, "LEFT", -6, 0)
    w.clearStatsBtn:SetScript("OnClick", function()
        wipe(LF:Settings().stats)
        notifyFilterChanged()
    end)

    -- 18 Stat Checkboxes (2 columns x 9 rows)
    w.statChks = {}
    for i, st in ipairs(LF.STATS_ORDER) do
        local key = st.key
        local col = (i - 1) % 2
        local row = math.floor((i - 1) / 2)
        local chk = makeCheckRow(w, 16 + col * 244, -323 - row * 24, 232, function()
            local db = LF:Settings()
            db.stats[key] = not db.stats[key] or nil
            db.enabled = true
            notifyFilterChanged()
        end)
        chk.stat = st
        w.statChks[i] = chk
    end

    -- Bottom Divider & Footer Buttons
    local botRule = w:CreateTexture(nil, "ARTWORK")
    botRule:SetTexture("Interface\\Buttons\\WHITE8X8")
    botRule:SetVertexColor(0.75, 0.60, 0.28, 0.85)
    botRule:SetHeight(1)
    botRule:SetPoint("TOPLEFT", 14, -547)
    botRule:SetPoint("TOPRIGHT", -14, -547)

    w.specHint = w:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    w.specHint:SetPoint("TOPLEFT", 16, -555)
    w.specHint:SetPoint("TOPRIGHT", -16, -555)
    w.specHint:SetJustifyH("LEFT")
    w.specHint:SetTextColor(0.82, 0.80, 0.72)

    w.fillSpecBtn = UI:JournalButton(w, 236, 24)
    w.fillSpecBtn:SetPoint("TOPLEFT", 14, -594)
    w.fillSpecBtn:SetScript("OnClick", function()
        local db = LF:Settings()
        if db.specKey then
            LF:ApplySpecToCheckboxes(db.specKey)
            db.enabled = true
            notifyFilterChanged()
        end
    end)

    w.warmBtn = UI:JournalButton(w, 236, 24)
    w.warmBtn:SetPoint("TOPRIGHT", -14, -594)
    w.warmBtn:SetScript("OnClick", function()
        if LF.warmer.running then
            LF:StopWarmer()
            UI:RefreshLootFilterWindow()
            return
        end
        local dKey = UI.selectedDungeon
        if not dKey then return end
        LF:StartDungeonWarmer(dKey, function(done, total, finished)
            if UI.lootFilterWin and UI.lootFilterWin:IsShown() then
                if finished then
                    UI:RefreshLootFilterWindow()
                else
                    UI.lootFilterWin.warmBtn:SetText(DJ:F("Caching {1}/{2}...", done, total))
                end
            end
        end)
        UI:RefreshLootFilterWindow()
    end)

    w.browseBtn = UI:JournalButton(w, 464, 28)
    w.browseBtn:SetPoint("BOTTOMLEFT", 14, 14)
    w.browseBtn:SetScript("OnClick", function()
        local db = LF:Settings()
        db.enabled = true
        UI:HideLootFilterMenus()
        UI:Show("LootSearch")
        UI:RefreshLootFilterWindow()
    end)

    if UI.AttachCornerResizer then
        w.resizeGrip = UI:AttachCornerResizer(w, {
            name = "DungeonJourneyLootFilterResizeGrip",
            baseW = 510,
            baseH = 670,
            minScale = 0.65,
            maxScale = 1.25,
            onBeforeDrag = function() UI:HideLootFilterMenus() end,
            getResetScale = function()
                return (UI.frame and UI.frame:GetScale()) or 1.0
            end,
            onFinish = function(s, pos)
                if DJ.db then
                    DJ.db.lootFilterScale = s
                    if pos then DJ.db.lootFilterPos = pos end
                end
            end,
            onReset = function(_, pos)
                if DJ.db then
                    DJ.db.lootFilterScale = nil
                    if pos then DJ.db.lootFilterPos = pos end
                end
            end,
        })
    end

    w:Hide()
    return w
end

local function applyIcon(tex, path, tc)
    tex:SetTexture(path or "Interface\\Icons\\INV_Misc_QuestionMark")
    if tc then
        tex:SetTexCoord(tc[1], tc[2], tc[3], tc[4])
    else
        tex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    end
end

function UI:PopulateSpecMenu()
    local w = self.lootFilterWin
    if not w then return end
    local L = DJ.L
    local db = LF:Settings()
    local specMenu = w.specMenu
    for _, r in ipairs(specMenu.pool) do r:Hide() end

    local function takeRow(idx)
        local r = specMenu.pool[idx]
        if not r then
            r = CreateFrame("Button", nil, specMenu)
            r:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
            r.icon = r:CreateTexture(nil, "ARTWORK")
            r.icon:SetSize(16, 16)
            r.icon:SetPoint("LEFT", 4, 0)
            r.text = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            r.text:SetPoint("LEFT", 24, 0)
            r.text:SetJustifyH("LEFT")
            specMenu.pool[idx] = r
        end
        r:Show()
        return r
    end

    local resolvedClass = LF:ResolvedClass(db)
    if resolvedClass and LF.SPECS_BY_CLASS[resolvedClass] then
        local specs = LF.SPECS_BY_CLASS[resolvedClass]
        local cDef = LF.CLASS_BY_KEY[resolvedClass]
        specMenu:SetSize(236, (#specs + 1) * 22 + 12)

        local rAll = takeRow(1)
        rAll:SetSize(224, 21)
        rAll:ClearAllPoints()
        rAll:SetPoint("TOPLEFT", 6, -6)
        applyIcon(rAll.icon, cDef and cDef.icon, cDef and cDef.texCoord)
        rAll.text:SetText((db.specKey == nil and UI.icons.check or "") .. L["All Class Specs"])
        rAll:SetScript("OnClick", function()
            db.specKey = nil
            db.enabled = true
            specMenu:Hide()
            notifyFilterChanged()
        end)

        for i, sp in ipairs(specs) do
            local r = takeRow(i + 1)
            r:SetSize(224, 21)
            r:ClearAllPoints()
            r:SetPoint("TOPLEFT", 6, -6 - i * 22)
            applyIcon(r.icon, sp.icon, nil)
            local active = (db.specKey == sp.key)
            r.text:SetText((active and UI.icons.check or "") .. (cDef and cDef.color or "") .. L[sp.label] .. "|r")
            local spKey = sp.key
            r:SetScript("OnClick", function()
                db.specKey = spKey
                db.enabled = true
                specMenu:Hide()
                notifyFilterChanged()
            end)
        end
    else
        -- All 32 specs in 2 columns, so any spec can be picked directly
        local rows = math.ceil((#LF.SPECS + 1) / 2)
        specMenu:SetSize(420, rows * 21 + 12)
        local rAll = takeRow(1)
        rAll:SetSize(200, 20)
        rAll:ClearAllPoints()
        rAll:SetPoint("TOPLEFT", 6, -6)
        applyIcon(rAll.icon, "Interface\\Icons\\INV_Misc_Book_09", nil)
        rAll.text:SetText((db.specKey == nil and UI.icons.check or "") .. L["Any Specialization"])
        rAll:SetScript("OnClick", function()
            db.specKey = nil
            specMenu:Hide()
            notifyFilterChanged()
        end)

        for i, sp in ipairs(LF.SPECS) do
            local idx = i + 1
            local col = (idx - 1) % 2
            local row = math.floor((idx - 1) / 2)
            local r = takeRow(idx)
            r:SetSize(202, 20)
            r:ClearAllPoints()
            r:SetPoint("TOPLEFT", 6 + col * 204, -6 - row * 21)
            applyIcon(r.icon, sp.icon, nil)
            local cDef = LF.CLASS_BY_KEY[sp.class]
            r.text:SetText((db.specKey == sp.key and UI.icons.check or "") .. (cDef and cDef.color or "") .. L[cDef and cDef.label or sp.class] .. ": " .. L[sp.label] .. "|r")
            local spKey = sp.key
            local spClass = sp.class
            r:SetScript("OnClick", function()
                db.classKey = spClass
                db.specKey = spKey
                db.enabled = true
                specMenu:Hide()
                notifyFilterChanged()
            end)
        end
    end
end

function UI:RefreshLootFilterWindow()
    local w = self.lootFilterWin
    if not w then return end
    local L = DJ.L
    local db = LF:Settings()

    local desiredScale = (DJ.db and DJ.db.lootFilterScale) or (self.frame and self.frame:GetScale()) or 1
    w:SetScale(UI.ClampWindowScale and UI:ClampWindowScale(desiredScale, 510, 670, 1.25) or desiredScale)
    w.title:SetText(L["Loot Filter"])
    w.masterBtn:SetText(db.enabled and ("|cff40ff40" .. L["Filter: ON"] .. "|r") or ("|cffaaaaaa" .. L["Filter: OFF"] .. "|r"))
    if db.enabled then w.masterBtn:LockHighlight() else w.masterBtn:UnlockHighlight() end
    w.resetBtn:SetText(L["Reset"])

    -- Class button text & class menu rows
    local resolvedClass = LF:ResolvedClass(db)
    if db.classKey == "ALL" then
        w.classBtn:SetText(L["Class"] .. ": " .. L["All Classes"])
    elseif db.classKey == "PLAYER" then
        local cDef = resolvedClass and LF.CLASS_BY_KEY[resolvedClass]
        local cName = cDef and (cDef.color .. L[cDef.label] .. "|r") or L["My Class"]
        w.classBtn:SetText(L["Class"] .. ": " .. cName .. " (" .. L["Auto"] .. ")")
    else
        local cDef = LF.CLASS_BY_KEY[db.classKey]
        w.classBtn:SetText(L["Class"] .. ": " .. (cDef and (cDef.color .. L[cDef.label] .. "|r") or db.classKey))
    end

    for _, r in ipairs(w.classMenu.rows) do
        local e = r.entry
        local selected = (db.classKey == e.key)
        Compat.SetShown(r.check, selected)
        if e.isAuto then
            local _, pCls = UnitClass("player")
            local pDef = LF.CLASS_BY_KEY[pCls]
            applyIcon(r.icon, pDef and pDef.icon, pDef and pDef.texCoord)
            r.text:SetText(L["My Class (Auto)"] .. (pDef and (" - " .. pDef.color .. L[pDef.label] .. "|r") or ""))
        elseif e.isAll then
            applyIcon(r.icon, "Interface\\Icons\\INV_Misc_GroupLooking", nil)
            r.text:SetText(L["All Classes"])
        else
            applyIcon(r.icon, e.icon, e.texCoord)
            r.text:SetText(e.color .. L[e.label] .. "|r")
        end
    end

    -- Spec button text
    if db.specKey and LF.SPEC_BY_KEY[db.specKey] then
        local sp = LF.SPEC_BY_KEY[db.specKey]
        local cDef = LF.CLASS_BY_KEY[sp.class]
        w.specBtn:SetText(L["Spec"] .. ": " .. (cDef and cDef.color or "") .. L[sp.label] .. "|r")
    else
        w.specBtn:SetText(L["Spec"] .. ": " .. L["All Specs"])
    end

    -- Armor / Slot / Weapon dropdown buttons & checkmarks
    local nArmor = countKeys(db.armorTypes)
    w.armorBtn:SetText(L["Armor"] .. ": " .. (nArmor == 0 and L["All"] or ("|cffffd100" .. nArmor .. "|r")))
    for _, r in ipairs(w.armorMenu.rows) do
        r.label:SetText(L[r.choice.label])
        Compat.SetShown(r.check, db.armorTypes[r.choice.key] == true)
    end
    w.armorMenu.clearBtn:SetText(L["Clear Armor"])

    local nSlot = countKeys(db.slots)
    w.slotBtn:SetText(L["Slot"] .. ": " .. (nSlot == 0 and L["All"] or ("|cffffd100" .. nSlot .. "|r")))
    for _, r in ipairs(w.slotMenu.rows) do
        r.label:SetText(L[r.choice.label])
        Compat.SetShown(r.check, db.slots[r.choice.key] == true)
    end
    w.slotMenu.clearBtn:SetText(L["Clear Slots"])

    local nWep = countKeys(db.weaponTypes)
    w.weaponBtn:SetText(L["Weapons"] .. ": " .. (nWep == 0 and L["All"] or ("|cffffd100" .. nWep .. "|r")))
    for _, r in ipairs(w.weaponMenu.rows) do
        r.label:SetText(L[r.choice.label])
        Compat.SetShown(r.check, db.weaponTypes[r.choice.key] == true)
    end
    w.weaponMenu.clearBtn:SetText(L["Clear Weapons"])

    -- Toggles
    w.strictArmorChk.label:SetText(L["Strict armor tier (Plate/Mail...)"])
    Compat.SetShown(w.strictArmorChk.check, db.strictArmor == true)

    w.bisOnlyChk.label:SetText("|cffffd100" .. L["BiS items only (WotLK)"] .. "|r")
    Compat.SetShown(w.bisOnlyChk.check, db.bisOnly == true)

    w.hideModeChk.label:SetText(L["Hide non-matching items"])
    Compat.SetShown(w.hideModeChk.check, db.mode == "hide")

    w.hideRecipesChk.label:SetText(L["Hide recipes & patterns"])
    Compat.SetShown(w.hideRecipesChk.check, db.hideRecipes == true)

    w.noLegendariesChk.label:SetText(DJ:F("BiS without {1} Shadowmourne & {2} Val'anyr", LF.LEGENDARY_ICONS.sm, LF.LEGENDARY_ICONS.val))
    Compat.SetShown(w.noLegendariesChk.check, db.noLegendaries == true)

    w.onlyMatchingDungeonsChk.label:SetText(L["Hide instances without matching loot on Overview"])
    Compat.SetShown(w.onlyMatchingDungeonsChk.check, db.onlyMatchingDungeons == true)

    -- Character Equipment Level Range
    w.reqLvlLabel:SetText(L["Equip Level (1-80):"])
    w.reqMinBox:SetText((db.minReqLevel and db.minReqLevel > 0) and tostring(db.minReqLevel) or "")
    w.reqMaxBox:SetText((db.maxReqLevel and db.maxReqLevel > 0) and tostring(db.maxReqLevel) or "")
    w.reqMyLvlBtn:SetText(L["My Level"])
    w.reqAllBtn:SetText(L["All"])
    if not LF:HasReqLevelFilter(db) then w.reqAllBtn:LockHighlight() else w.reqAllBtn:UnlockHighlight() end
    for _, bb in ipairs(w.reqBrackets) do
        if db.minReqLevel == bb.lo and db.maxReqLevel == bb.hi then
            bb:LockHighlight()
        else
            bb:UnlockHighlight()
        end
    end

    -- Min iLvl
    w.ilvlLabel:SetText(L["Min Item Level (iLvl):"])
    w.ilvlVal:SetText((db.minIlvl and db.minIlvl > 0) and ("|cffffd100" .. db.minIlvl .. "+|r") or L["All"])
    for _, pb in ipairs(w.ilvlPresets) do
        pb:SetText(pb.val == 0 and L["All"] or tostring(pb.val))
        if (db.minIlvl or 0) == pb.val then pb:LockHighlight() else pb:UnlockHighlight() end
    end

    -- Stats grid
    w.statsTitle:SetText(L["Item Stats"])
    w.matchModeBtn:SetText(db.matchAllStats and L["Match: ALL stats"] or L["Match: ANY stat"])
    w.clearStatsBtn:SetText(L["Clear Stats"])
    for _, chk in ipairs(w.statChks) do
        chk.label:SetText(L[chk.stat.label])
        Compat.SetShown(chk.check, db.stats[chk.stat.key] == true)
    end

    -- Spec hint & footer buttons
    if db.specKey and LF.SPEC_BY_KEY[db.specKey] then
        local sp = LF.SPEC_BY_KEY[db.specKey]
        w.specHint:SetText(DJ:F("Selected spec ({1}) automatically filters usable armor, weapons & role stats.", L[sp.label]))
        Compat.SetEnabled(w.fillSpecBtn, true)
    else
        w.specHint:SetText(L["Tip: Pick a Class & Spec above for automatic filtering, or tick specific Armor, Weapons & Stats."])
        Compat.SetEnabled(w.fillSpecBtn, false)
    end
    w.fillSpecBtn:SetText(L["Copy Spec to Checkboxes"])

    if LF.warmer.running then
        w.warmBtn:SetText(L["Stop Caching"])
        Compat.SetEnabled(w.warmBtn, true)
    else
        local uncached = self.selectedDungeon and #(LF:UncachedItemsForDungeon(self.selectedDungeon)) or 0
        if uncached > 0 then
            w.warmBtn:SetText(DJ:F("Cache Dungeon Stats ({1})", uncached))
            Compat.SetEnabled(w.warmBtn, true)
        else
            w.warmBtn:SetText(L["Dungeon Items Cached"])
            Compat.SetEnabled(w.warmBtn, false)
        end
    end

    w.browseBtn:SetText(L["Browse All Matching Loot Across Dungeons & Raids"])
end

function UI:ToggleLootFilter()
    local w = self:CreateLootFilterWindow()
    if w:IsShown() then
        w:Hide()
    else
        self:RefreshLootFilterWindow()
        w:Show()
    end
end
