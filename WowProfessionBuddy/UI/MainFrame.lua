-- Main popup window: movable, resizable, minimizable, with tabs.
local _, ns = ...

local W = ns.Widgets
local UI = { tabs = {}, tabOrder = {}, tabButtons = {}, profButtons = {} }
ns.UI = UI

local TITLE_H = 26
local MIN_W, MIN_H = 520, 320

-- Tab modules call this at file load: UI:RegisterTab("leveling", "Leveling", module)
function UI:RegisterTab(key, label, module, usesProfession)
  module.key, module.label, module.usesProfession = key, label, usesProfession
  self.tabs[key] = module
  self.tabOrder[#self.tabOrder + 1] = key
end

-- Selected profession ----------------------------------------------------------
function UI:GetProfession()
  local all = ns.Data:All()
  local sel = ns.char.selectedProfession and ns.Data:Get(ns.char.selectedProfession)
  if sel then return sel end
  for _, p in ipairs(all) do
    local _, _, has = ns.Professions:Get(p)
    if has then return p end
  end
  return all[1]
end

function UI:SetProfession(skillLine)
  ns.char.selectedProfession = skillLine
  self:Refresh()
end

-- Window state -----------------------------------------------------------------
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
  f:SetSize(s.w or 760, s.h or 520)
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
    f:SetHeight(TITLE_H + 4)
    f.minBtn:SetText("+")
  else
    f:SetHeight(ns.db.window.h or 520)
    f.body:Show()
    f.grip:Show()
    f.minBtn:SetText("-")
    self:Refresh()
  end
end

-- Construction -------------------------------------------------------------------
function UI:Create()
  if self.frame then return self.frame end

  local f = CreateFrame("Frame", "WowProfessionBuddyFrame", UIParent, "BackdropTemplate")
  f:SetFrameStrata("HIGH")
  f:SetToplevel(true)
  f:SetClampedToScreen(true)
  f:SetMovable(true)
  f:SetResizable(true)
  if f.SetResizeBounds then
    f:SetResizeBounds(MIN_W, MIN_H, 1600, 1200)
  elseif f.SetMinResize then
    f:SetMinResize(MIN_W, MIN_H)
  end
  f:SetBackdrop({
    bgFile = "Interface\\Buttons\\WHITE8x8",
    edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
    edgeSize = 14,
    insets = { left = 3, right = 3, top = 3, bottom = 3 },
  })
  f:SetBackdropColor(0.04, 0.04, 0.06, 0.94)
  f:SetBackdropBorderColor(0.6, 0.6, 0.6, 1)
  f:Hide()
  tinsert(UISpecialFrames, "WowProfessionBuddyFrame") -- Esc closes

  -- Title bar (drag handle)
  local title = CreateFrame("Frame", nil, f)
  title:SetPoint("TOPLEFT", 4, -4)
  title:SetPoint("TOPRIGHT", -4, -4)
  title:SetHeight(TITLE_H - 4)
  title:EnableMouse(true)
  title:RegisterForDrag("LeftButton")
  title:SetScript("OnDragStart", function() f:StartMoving() end)
  title:SetScript("OnDragStop", function() f:StopMovingOrSizing(); savePosition(f) end)
  local titleBg = title:CreateTexture(nil, "BACKGROUND")
  titleBg:SetAllPoints()
  titleBg:SetColorTexture(1, 1, 1, 0.05)
  local titleText = W.Label(title, "GameFontNormal", ns.title)
  titleText:SetPoint("LEFT", 8, 0)
  f.titleText = titleText

  local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
  close:SetPoint("TOPRIGHT", 0, 0)
  close:SetScript("OnClick", function() f:Hide() end)

  local minBtn = W.Button(f, "-", 22, 18, function()
    UI:SetMinimized(not ns.db.window.minimized)
  end)
  minBtn:SetPoint("RIGHT", close, "LEFT", 0, 0)
  f.minBtn = minBtn

  -- Resize grip
  local grip = CreateFrame("Button", nil, f)
  grip:SetSize(16, 16)
  grip:SetPoint("BOTTOMRIGHT", -3, 3)
  grip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
  grip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
  grip:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
  grip:SetScript("OnMouseDown", function() f:StartSizing("BOTTOMRIGHT") end)
  grip:SetScript("OnMouseUp", function()
    f:StopMovingOrSizing()
    savePosition(f)
    UI:Refresh()
  end)
  f.grip = grip

  -- Body: tab bar, profession bar, tab content
  local body = CreateFrame("Frame", nil, f)
  body:SetPoint("TOPLEFT", 8, -TITLE_H - 4)
  body:SetPoint("BOTTOMRIGHT", -8, 20)
  f.body = body

  local x = 0
  for _, key in ipairs(self.tabOrder) do
    local mod = self.tabs[key]
    local b = W.Button(body, mod.label, 100, 22, function() UI:SelectTab(key) end)
    b:SetPoint("TOPLEFT", x, 0)
    x = x + 104
    self.tabButtons[key] = b
  end

  local profBar = CreateFrame("Frame", nil, body)
  profBar:SetPoint("TOPLEFT", 0, -28)
  profBar:SetPoint("TOPRIGHT", 0, -28)
  profBar:SetHeight(22)
  f.profBar = profBar

  local content = CreateFrame("Frame", nil, body)
  f.content = content

  for _, key in ipairs(self.tabOrder) do
    local mod = self.tabs[key]
    local panel = CreateFrame("Frame", nil, content)
    panel:SetAllPoints()
    panel:Hide()
    mod.panel = panel
    mod:Create(panel)
  end

  f:SetScript("OnSizeChanged", function()
    if f.body:IsShown() then ns:RequestRefresh() end
  end)
  f:SetScript("OnShow", function()
    ns.Professions:Scan()
    UI:Refresh()
  end)

  self.frame = f
  restorePosition(f)
  self:SetMinimized(ns.db.window.minimized)
  return f
end

function UI:RefreshProfessionBar()
  local bar = self.frame.profBar
  local current = self:GetProfession()
  local x = 0
  for i, prof in ipairs(ns.Data:All()) do
    local b = self.profButtons[i]
    if not b then
      b = W.Button(bar, "", 120, 20)
      self.profButtons[i] = b
    end
    local skill, maxSkill, has = ns.Professions:Get(prof)
    local label = prof.name
    if has then label = string.format("%s %d/%d", prof.name, skill, maxSkill) end
    b:SetText(label)
    b:SetWidth(math.max(110, b:GetFontString():GetStringWidth() + 20))
    b:ClearAllPoints()
    b:SetPoint("LEFT", bar, "LEFT", x, 0)
    x = x + b:GetWidth() + 4
    b:SetScript("OnClick", function() UI:SetProfession(prof.skillLine) end)
    if prof == current then b:LockHighlight() else b:UnlockHighlight() end
    b:Show()
  end
end

function UI:SelectTab(key)
  ns.db.window.tab = key
  for k, mod in pairs(self.tabs) do
    mod.panel:SetShown(k == key)
    if k == key then self.tabButtons[k]:LockHighlight() else self.tabButtons[k]:UnlockHighlight() end
  end
  self:Refresh()
end

function UI:Refresh()
  local f = self.frame
  if not f or not f:IsShown() or ns.db.window.minimized then return end
  local key = ns.db.window.tab
  if not self.tabs[key] then key = self.tabOrder[1] end
  local mod = self.tabs[key]

  for k, m in pairs(self.tabs) do
    m.panel:SetShown(k == key)
    if k == key then self.tabButtons[k]:LockHighlight() else self.tabButtons[k]:UnlockHighlight() end
  end

  f.content:ClearAllPoints()
  if mod.usesProfession then
    f.profBar:Show()
    self:RefreshProfessionBar()
    f.content:SetPoint("TOPLEFT", f.body, "TOPLEFT", 0, -54)
  else
    f.profBar:Hide()
    f.content:SetPoint("TOPLEFT", f.body, "TOPLEFT", 0, -28)
  end
  f.content:SetPoint("BOTTOMRIGHT", f.body, "BOTTOMRIGHT", 0, 0)

  mod:Refresh()
end

function UI:Toggle()
  local f = self:Create()
  if f:IsShown() then f:Hide() else f:Show() end
end
