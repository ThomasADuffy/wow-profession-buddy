-- Main window, laid out like a journal: profession list on the left, a page on the right with a
-- header (icon, name, skill, next step), tab content, and tabs along the bottom edge.
-- Movable, resizable, minimizable; position/size/tab/profession are saved.
local _, ns = ...

local W, U = ns.Widgets, ns.Util
local UI = { tabs = {}, tabOrder = {}, tabButtons = {}, navButtons = {}, mode = "tab" }
ns.UI = UI

local MIN_W, MIN_H = 720, 420
local NAV_W = 214
local NAV_ROW_H = 46
local HEADER_H = 74
local TOP = 24 -- space taken by the title bar

-- Tab modules call this at file load: UI:RegisterTab("leveling", "Leveling", module)
function UI:RegisterTab(key, label, module)
  module.key, module.label = key, label
  self.tabs[key] = module
  self.tabOrder[#self.tabOrder + 1] = key
end

-- Selected profession --------------------------------------------------------------------
-- Catalog entry for the selected profession (always set).
function UI:GetSelectedEntry()
  local sel = ns.char.selectedProfession and ns.Data:CatalogEntry(ns.char.selectedProfession)
  if sel then return sel end
  -- Default: first profession the player has that has a guide, then any the player has, then the first guide.
  local fallback
  for _, c in ipairs(ns.Data.catalog) do
    local _, _, has = ns.Professions:Get(c)
    if has and ns.Data:Get(c.skillLine) then return c end
    if has and not fallback then fallback = c end
  end
  return fallback or ns.Data:CatalogEntry(ns.Data.order[1]) or ns.Data.catalog[1]
end

-- Guide data for the selected profession, or nil if there is no guide yet.
function UI:GetProfession()
  return ns.Data:Get(self:GetSelectedEntry().skillLine)
end

function UI:SetProfession(skillLine)
  ns.char.selectedProfession = skillLine
  self.mode = "tab"
  self:Refresh()
end

-- Window state ----------------------------------------------------------------------------
local function savePosition(f)
  local point, _, relPoint, x, y = f:GetPoint(1)
  local s = ns.db.window
  s.point, s.relPoint, s.x, s.y = point, relPoint, x, y
  if not s.minimized then
    s.w, s.h = f:GetWidth(), f:GetHeight()
  end
end

local function restorePosition(f)
  local s = ns.db.window
  f:ClearAllPoints()
  if s.point then
    f:SetPoint(s.point, UIParent, s.relPoint or s.point, s.x or 0, s.y or 0)
  else
    f:SetPoint("CENTER")
  end
  f:SetSize(math.max(s.w or 900, MIN_W), math.max(s.h or 580, MIN_H))
end

function UI:ResetPosition()
  if self.frame then
    restorePosition(self.frame)
    self:SetMinimized(false)
  end
end

function UI:SetMinimized(minimized)
  local f = self.frame
  ns.db.window.minimized = minimized
  if minimized then
    f.body:Hide()
    f.grip:Hide()
    f:SetHeight(TOP + 6)
    f.minBtn:SetText("+")
  else
    f:SetHeight(math.max(ns.db.window.h or 580, MIN_H))
    f.body:Show()
    f.grip:Show()
    f.minBtn:SetText("-")
    self:Refresh()
  end
end

-- Construction ----------------------------------------------------------------------------
local function createWindow()
  -- Blizzard's portrait frame gives the native border, title and close button. Fall back to a
  -- plain backdrop if the template isn't available on this client.
  local ok, f = pcall(CreateFrame, "Frame", "WowProfessionBuddyFrame", UIParent, "PortraitFrameTemplate")
  if ok and f then
    f.native = true
  else
    f = CreateFrame("Frame", "WowProfessionBuddyFrame", UIParent, "BackdropTemplate")
    f:SetBackdrop({
      bgFile = "Interface\\Buttons\\WHITE8x8",
      edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
      edgeSize = 14,
      insets = { left = 3, right = 3, top = 3, bottom = 3 },
    })
    f:SetBackdropColor(0.04, 0.04, 0.06, 0.95)
    f:SetBackdropBorderColor(0.6, 0.6, 0.6, 1)
  end
  return f
end

function UI:SetTitle(text)
  local f = self.frame
  if f.native and f.SetTitle then
    f:SetTitle(text)
  else
    f.fallbackTitle:SetText(text)
  end
end

function UI:SetPortrait(icon)
  local f = self.frame
  if f.native and f.SetPortraitToAsset then
    pcall(f.SetPortraitToAsset, f, icon)
  end
end

local function createNav(self, body)
  local ok, nav = pcall(CreateFrame, "Frame", nil, body, "InsetFrameTemplate")
  if not ok or not nav then
    nav = CreateFrame("Frame", nil, body)
    local bg = nav:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(0, 0, 0, 0.4)
  end
  nav:SetPoint("TOPLEFT", 0, 0)
  nav:SetPoint("BOTTOMLEFT", 0, 0)
  nav:SetWidth(NAV_W)

  -- The native portrait overlaps the top-left corner, so start the heading to its right.
  local native = self.frame.native
  local heading = W.Label(nav, "GameFontNormal", "Professions")
  heading:SetPoint("TOPLEFT", native and 58 or 10, -8)

  -- Scrollable list (12 professions don't fit at small window sizes).
  local scroll = CreateFrame("ScrollFrame", nil, nav, "UIPanelScrollFrameTemplate")
  scroll:SetPoint("TOPLEFT", 4, native and -34 or -26)
  scroll:SetPoint("BOTTOMRIGHT", -24, 34)
  local list = CreateFrame("Frame", nil, scroll)
  list:SetSize(NAV_W - 30, 1)
  scroll:SetScrollChild(list)
  scroll:SetScript("OnSizeChanged", function(_, w) list:SetWidth(w) end)
  nav.list = list

  local settings = W.Button(nav, "Settings", NAV_W - 16, 24, function()
    if UI.mode == "settings" then UI.mode = "tab" else UI.mode = "settings" end
    UI:Refresh()
  end)
  settings:SetPoint("BOTTOM", 0, 6)
  local gear = settings:CreateTexture(nil, "OVERLAY")
  gear:SetTexture("Interface\\Icons\\Trade_Engineering")
  gear:SetSize(16, 16)
  gear:SetPoint("LEFT", 8, 0)
  nav.settings = settings
  return nav
end

local function createNavButton(parent)
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(NAV_ROW_H)

  b.bg = b:CreateTexture(nil, "BACKGROUND")
  b.bg:SetAllPoints()
  b.bg:SetColorTexture(1, 1, 1, 0.03)

  b.sel = b:CreateTexture(nil, "BORDER")
  b.sel:SetAllPoints()
  b.sel:SetColorTexture(1, 0.82, 0, 0.18)

  local hl = b:CreateTexture(nil, "HIGHLIGHT")
  hl:SetAllPoints()
  hl:SetColorTexture(1, 1, 1, 0.08)

  b.icon = b:CreateTexture(nil, "ARTWORK")
  b.icon:SetSize(34, 34)
  b.icon:SetPoint("LEFT", 6, 0)

  b.name = W.Label(b, "GameFontNormal")
  b.name:SetPoint("TOPLEFT", b.icon, "TOPRIGHT", 8, -1)

  b.sub = W.Label(b, "GameFontHighlightSmall")
  b.sub:SetPoint("TOPLEFT", b.name, "BOTTOMLEFT", 0, -3)

  b.bar = CreateFrame("StatusBar", nil, b)
  b.bar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
  b.bar:SetStatusBarColor(0.25, 0.65, 1)
  b.bar:SetMinMaxValues(0, 300)
  b.bar:SetHeight(3)
  b.bar:SetPoint("BOTTOMLEFT", b.icon, "BOTTOMRIGHT", 8, 0)
  b.bar:SetPoint("RIGHT", -8, 0)
  local barBg = b.bar:CreateTexture(nil, "BACKGROUND")
  barBg:SetAllPoints()
  barBg:SetColorTexture(0, 0, 0, 0.6)
  return b
end

local function createPage(self, body)
  local page = CreateFrame("Frame", nil, body)
  page:SetPoint("TOPLEFT", NAV_W + 6, 0)
  page:SetPoint("BOTTOMRIGHT", 0, 0)

  -- Page background: a parchment-like atlas if the client has one, else a warm dark tone.
  local bg = page:CreateTexture(nil, "BACKGROUND", nil, -8)
  bg:SetAllPoints()
  U.SetAtlasOrColor(bg, { "QuestBG-Parchment" }, 0.10, 0.08, 0.06, 0.96)
  local shade = page:CreateTexture(nil, "BACKGROUND", nil, -7)
  shade:SetAllPoints()
  shade:SetColorTexture(0, 0, 0, 0.55) -- keeps light text readable on any background

  -- Header
  local header = CreateFrame("Frame", nil, page)
  header:SetPoint("TOPLEFT", 0, 0)
  header:SetPoint("TOPRIGHT", 0, 0)
  header:SetHeight(HEADER_H)
  local hbg = header:CreateTexture(nil, "BACKGROUND")
  hbg:SetAllPoints()
  hbg:SetColorTexture(0, 0, 0, 0.35)
  local rule = header:CreateTexture(nil, "ARTWORK")
  rule:SetPoint("BOTTOMLEFT", 8, 0)
  rule:SetPoint("BOTTOMRIGHT", -8, 0)
  rule:SetHeight(1)
  rule:SetColorTexture(1, 0.82, 0, 0.45)

  header.icon = header:CreateTexture(nil, "ARTWORK")
  header.icon:SetSize(48, 48)
  header.icon:SetPoint("TOPLEFT", 12, -12)

  header.title = W.Label(header, "GameFontNormalHuge")
  header.title:SetPoint("TOPLEFT", header.icon, "TOPRIGHT", 12, -2)

  header.sub = W.Label(header, "GameFontHighlight")
  header.sub:SetPoint("TOPLEFT", header.title, "BOTTOMLEFT", 0, -4)
  header.sub:SetPoint("RIGHT", header, "RIGHT", -12, 0)
  header.sub:SetWordWrap(false)

  local bar = CreateFrame("StatusBar", nil, header)
  bar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
  bar:SetStatusBarColor(0.25, 0.65, 1)
  bar:SetMinMaxValues(0, 300)
  bar:SetHeight(12)
  bar:SetPoint("BOTTOMLEFT", header.icon, "BOTTOMRIGHT", 12, 0)
  bar:SetPoint("RIGHT", header, "RIGHT", -12, 0)
  local barBg = bar:CreateTexture(nil, "BACKGROUND")
  barBg:SetAllPoints()
  barBg:SetColorTexture(0, 0, 0, 0.6)
  bar.text = W.Label(bar, "GameFontHighlightSmall")
  bar.text:SetPoint("CENTER")
  header.bar = bar
  page.header = header

  -- Content area for tabs / settings / "no guide yet"
  local content = CreateFrame("Frame", nil, page)
  content:SetPoint("TOPLEFT", 10, -HEADER_H - 8)
  content:SetPoint("BOTTOMRIGHT", -6, 6)
  page.content = content

  local empty = CreateFrame("Frame", nil, content)
  empty:SetAllPoints()
  empty.text = W.Label(empty, "GameFontHighlight")
  empty.text:SetPoint("TOP", 0, -40)
  empty.text:SetWidth(380)
  empty.text:SetJustifyH("CENTER")
  empty:Hide()
  page.empty = empty

  local settings = CreateFrame("Frame", nil, content)
  settings:SetAllPoints()
  settings:Hide()
  ns.Settings:Build(settings)
  page.settings = settings
  return page
end

local function createTabs(self, f)
  local prev
  for i, key in ipairs(self.tabOrder) do
    local mod = self.tabs[key]
    local ok, tab = pcall(CreateFrame, "Button", "WowProfessionBuddyFrameTab" .. i, f.body, "PanelTabButtonTemplate")
    if not ok or not tab then
      tab = W.Button(f.body, mod.label, 100, 24)
    else
      tab:SetText(mod.label)
      if PanelTemplates_TabResize then pcall(PanelTemplates_TabResize, tab, 0) end
      tab.native = true
    end
    tab:SetID(i)
    tab:SetScript("OnClick", function() UI:SelectTab(key) end)
    if prev then
      tab:SetPoint("LEFT", prev, "RIGHT", tab.native and 3 or 4, 0)
    else
      tab:SetPoint("TOPLEFT", f, "BOTTOMLEFT", 12, tab.native and 2 or -2)
    end
    prev = tab
    self.tabButtons[key] = tab
  end
end

local function setTabSelected(tab, selected)
  if tab.native and PanelTemplates_SelectTab and PanelTemplates_DeselectTab then
    if selected then PanelTemplates_SelectTab(tab) else PanelTemplates_DeselectTab(tab) end
  elseif selected then
    tab:LockHighlight()
  else
    tab:UnlockHighlight()
  end
end

function UI:Create()
  if self.frame then return self.frame end

  local f = createWindow()
  self.frame = f
  f:SetFrameStrata("HIGH")
  f:SetToplevel(true)
  f:SetClampedToScreen(true)
  f:SetMovable(true)
  f:SetResizable(true)
  if f.SetResizeBounds then
    f:SetResizeBounds(MIN_W, MIN_H, 1800, 1300)
  elseif f.SetMinResize then
    f:SetMinResize(MIN_W, MIN_H)
  end
  f:EnableMouse(true)
  f:Hide()
  tinsert(UISpecialFrames, "WowProfessionBuddyFrame") -- Esc closes

  -- Title bar drag handle (leaves room for portrait, minimize and close buttons)
  local drag = CreateFrame("Frame", nil, f)
  drag:SetPoint("TOPLEFT", f.native and 58 or 4, 0)
  drag:SetPoint("TOPRIGHT", -50, 0)
  drag:SetHeight(TOP - 2)
  drag:EnableMouse(true)
  drag:RegisterForDrag("LeftButton")
  drag:SetScript("OnDragStart", function()
    if not ns.db.lockWindow then f:StartMoving() end
  end)
  drag:SetScript("OnDragStop", function() f:StopMovingOrSizing(); savePosition(f) end)

  if not f.native then
    f.fallbackTitle = W.Label(f, "GameFontNormal")
    f.fallbackTitle:SetPoint("TOP", 0, -7)
  end

  local close = f.CloseButton
  if not close then
    close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", 0, 0)
  end
  close:SetScript("OnClick", function() f:Hide() end)

  local minBtn = W.Button(f, "-", 22, 18, function()
    UI:SetMinimized(not ns.db.window.minimized)
  end)
  minBtn:SetPoint("RIGHT", close, "LEFT", -2, 0)
  minBtn:SetFrameLevel(close:GetFrameLevel())
  minBtn:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_TOP")
    GameTooltip:SetText(ns.db.window.minimized and "Expand" or "Minimize")
    GameTooltip:Show()
  end)
  minBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
  f.minBtn = minBtn

  -- Resize grip
  local grip = CreateFrame("Button", nil, f)
  grip:SetSize(16, 16)
  grip:SetPoint("BOTTOMRIGHT", -3, 3)
  grip:SetFrameLevel(f:GetFrameLevel() + 20)
  grip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
  grip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
  grip:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
  grip:SetScript("OnMouseDown", function()
    if not ns.db.lockWindow then f:StartSizing("BOTTOMRIGHT") end
  end)
  grip:SetScript("OnMouseUp", function()
    f:StopMovingOrSizing()
    savePosition(f)
    UI:Refresh()
  end)
  f.grip = grip

  -- Body: nav + page (+ tabs hanging under the frame)
  local body = CreateFrame("Frame", nil, f)
  body:SetPoint("TOPLEFT", f.native and 6 or 8, -TOP - 4)
  body:SetPoint("BOTTOMRIGHT", -6, 8)
  f.body = body

  f.nav = createNav(self, body)
  f.page = createPage(self, body)

  for _, key in ipairs(self.tabOrder) do
    local mod = self.tabs[key]
    local panel = CreateFrame("Frame", nil, f.page.content)
    panel:SetAllPoints()
    panel:Hide()
    mod.panel = panel
    mod:Create(panel)
  end
  createTabs(self, f)

  f:SetScript("OnSizeChanged", function()
    if f.body:IsShown() then ns:RequestRefresh() end
  end)
  f:SetScript("OnShow", function()
    ns.Professions:Scan()
    UI:Refresh()
  end)

  restorePosition(f)
  self:SetMinimized(ns.db.window.minimized)
  return f
end

-- Refresh ---------------------------------------------------------------------------------
function UI:RefreshNav()
  local list = self.frame.nav.list
  local selected = self:GetSelectedEntry()

  -- Player's professions first, then the rest in catalog order.
  local mine, others = {}, {}
  for _, c in ipairs(ns.Data.catalog) do
    local _, _, has = ns.Professions:Get(c)
    if has then
      mine[#mine + 1] = c
    elseif ns.Data:ClassOK(c) then
      others[#others + 1] = c
    end
  end
  local ordered = {}
  for _, c in ipairs(mine) do ordered[#ordered + 1] = c end
  for _, c in ipairs(others) do ordered[#ordered + 1] = c end

  for i, c in ipairs(ordered) do
    local b = self.navButtons[i]
    if not b then
      b = createNavButton(list)
      self.navButtons[i] = b
    end
    local skill, maxSkill, has = ns.Professions:Get(c)
    local player = ns.Professions.player[c.skillLine] or ns.Professions.player[c.name]
    local hasGuide = ns.Data:Get(c.skillLine) ~= nil

    b:ClearAllPoints()
    b:SetPoint("TOPLEFT", 0, -(i - 1) * (NAV_ROW_H + 2))
    b:SetPoint("RIGHT", list, "RIGHT", 0, 0)
    b.icon:SetTexture((player and player.icon) or c.icon)
    b.icon:SetDesaturated(not has)
    b.name:SetText(has and c.name or U.Color("note", c.name))
    if has then
      b.sub:SetText(string.format("%d / %d", skill, maxSkill) .. (hasGuide and "" or U.Color("note", "  - no guide yet")))
      b.bar:SetValue(skill)
      b.bar:Show()
    else
      b.sub:SetText(U.Color("note", hasGuide and "Not learned" or "No guide yet"))
      b.bar:Hide()
    end
    b.sel:SetShown(self.mode ~= "settings" and c == selected)
    b:SetScript("OnClick", function() UI:SetProfession(c.skillLine) end)
    b:Show()
  end
  for i = #ordered + 1, #self.navButtons do self.navButtons[i]:Hide() end
  list:SetHeight(math.max(#ordered * (NAV_ROW_H + 2), 1))

  local s = self.frame.nav.settings
  if self.mode == "settings" then s:LockHighlight() else s:UnlockHighlight() end
end

-- "Next: ..." line for the page header.
local function nextStepText(prof, skill, maxSkill)
  local rows = ns.Route.Evaluate(prof, skill, maxSkill)
  for _, row in ipairs(rows) do
    local step = row.step
    if row.status == "available" and step.type == "train" then
      local other = row.prof and row.prof ~= prof and (" " .. row.prof.name) or ""
      return U.Color("orange", "Train " .. step.rank .. other .. " now")
    elseif row.status == "current" and step.type == "craft" then
      local recipe = (row.prof or prof).recipeBySpell[step.spell]
      return string.format("Next: craft %s x%d", recipe and recipe.name or "?", row.remaining)
    elseif row.status == "current" and step.type == "gather" then
      return string.format("Next: %s (until %d)", step.zone, step.to)
    end
  end
  if skill >= 300 then return U.Color("ok", "Maxed out!") end
  return ""
end

function UI:RefreshHeader()
  local header = self.frame.page.header
  local entry = self:GetSelectedEntry()
  local prof = self:GetProfession()
  local skill, maxSkill, has = ns.Professions:Get(entry)
  local player = ns.Professions.player[entry.skillLine] or ns.Professions.player[entry.name]
  local icon = (player and player.icon) or entry.icon

  if self.mode == "settings" then
    header.icon:SetTexture("Interface\\Icons\\Trade_Engineering")
    header.title:SetText("Settings")
    header.sub:SetText(U.Color("note", "Options for " .. ns.title))
    header.bar:Hide()
    self:SetPortrait("Interface\\Icons\\INV_Misc_Book_09")
    self:SetTitle(ns.title)
    return
  end

  header.icon:SetTexture(icon)
  header.title:SetText(entry.name)
  self:SetPortrait(icon)
  self:SetTitle(ns.title .. " - " .. entry.name)
  header.bar:Show()
  header.bar:SetValue(skill)
  if has then
    header.bar.text:SetText(string.format("%d / %d  (current cap %d)", skill, 300, maxSkill))
  else
    header.bar.text:SetText("Not learned on this character")
  end
  if prof then
    local sub = has and nextStepText(prof, skill, maxSkill) or U.Color("note", "Learn it from any Apprentice trainer (see Training).")
    header.sub:SetText(sub)
  else
    header.sub:SetText(U.Color("note", "No leveling guide for this profession yet."))
  end
end

function UI:SelectTab(key)
  ns.db.window.tab = key
  self.mode = "tab"
  self:Refresh()
end

function UI:ShowSettings()
  self:Create()
  self.mode = "settings"
  if not self.frame:IsShown() then self.frame:Show() end
  if ns.db.window.minimized then self:SetMinimized(false) end
  self:Refresh()
end

function UI:Refresh()
  local f = self.frame
  if not f or not f:IsShown() or ns.db.window.minimized then return end
  local key = ns.db.window.tab
  if not self.tabs[key] then key = self.tabOrder[1] end
  local mod = self.tabs[key]
  local prof = self:GetProfession()
  local settingsMode = self.mode == "settings"

  for k, tab in pairs(self.tabButtons) do
    setTabSelected(tab, not settingsMode and k == key)
  end

  self:RefreshNav()
  self:RefreshHeader()

  local page = f.page
  page.settings:SetShown(settingsMode)
  if settingsMode then ns.Settings:Refresh() end

  -- Tabs that need guide data show a placeholder when the profession has none yet.
  local showTab = not settingsMode and (prof ~= nil or mod.worksWithoutGuide)
  for k, m in pairs(self.tabs) do
    m.panel:SetShown(showTab and k == key)
  end
  page.empty:SetShown(not settingsMode and not showTab)
  if not settingsMode and not showTab then
    local entry = self:GetSelectedEntry()
    page.empty.text:SetText(string.format(
      "There's no %s guide in Profession Buddy yet.\n\n"
      .. "The Recipes tab can still search every profession that has data.", entry.name))
  end
  if showTab then mod:Refresh() end
end

function UI:Toggle()
  local f = self:Create()
  if f:IsShown() then
    f:Hide()
  else
    self.mode = "tab"
    f:Show()
  end
end
