-- Settings: one builder used twice, for the Settings page inside the main window and for the
-- panel in Blizzard's Options > AddOns list. Both stay in sync through Settings:Refresh().
local addonName, ns = ...

local W = ns.Widgets
local S = { instances = {} }
ns.Settings = S

local OPTIONS = {
  { key = "minimap", label = "Show minimap button",
    get = function() return not ns.db.minimap.hide end,
    set = function(v) ns.Minimap:SetShown(v) end },
  { key = "lockWindow", label = "Lock window (no moving or resizing)",
    get = function() return ns.db.lockWindow end,
    set = function(v) ns.db.lockWindow = v end },
  { key = "useTomTom", label = "Also send map pins to TomTom (when installed)",
    get = function() return ns.db.useTomTom end,
    set = function(v) ns.db.useTomTom = v end },
  { key = "showOtherFaction", label = "Show trainers and vendors of the other faction",
    get = function() return ns.db.showOtherFaction end,
    set = function(v) ns.db.showOtherFaction = v; ns:RequestRefresh() end },
}

local ACTIONS = {
  { label = "Rescan professions", tip = "Re-read your skills and known recipes.", run = function() ns:Rescan() end },
  { label = "Reset window", tip = "Move the window back to the centre at its default size.", run = function() ns:ResetWindow() end },
  { label = "Reset all settings", tip = "Restore every option on this page to its default.", run = function() ns:ResetSettings() end },
  { label = "Reload UI", tip = "Reload the interface (same as /reload).", run = function() ReloadUI() end },
}

local function checkbox(parent, opt)
  local cb = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
  cb:SetSize(26, 26)
  local label = W.Label(cb, "GameFontHighlight", opt.label)
  label:SetPoint("LEFT", cb, "RIGHT", 4, 1)
  cb:SetScript("OnClick", function(self)
    opt.set(self:GetChecked() and true or false)
    S:Refresh()
  end)
  cb.opt = opt
  return cb
end

-- Builds the controls into `parent`; returns the instance.
function S:Build(parent)
  local inst = { checks = {} }

  local title = W.Label(parent, "GameFontNormalLarge", ns.title .. " settings")
  title:SetPoint("TOPLEFT", 16, -16)

  local y = -48
  for _, opt in ipairs(OPTIONS) do
    local cb = checkbox(parent, opt)
    cb:SetPoint("TOPLEFT", 14, y)
    inst.checks[#inst.checks + 1] = cb
    y = y - 30
  end

  y = y - 12
  local actionsTitle = W.Label(parent, "GameFontNormal", "Actions")
  actionsTitle:SetPoint("TOPLEFT", 16, y)
  y = y - 24
  local x = 16
  for i, a in ipairs(ACTIONS) do
    local b = W.Button(parent, a.label, 150, 24, a.run)
    b:SetPoint("TOPLEFT", x, y)
    b:SetScript("OnEnter", function(self)
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      GameTooltip:SetText(a.label, 1, 1, 1)
      GameTooltip:AddLine(a.tip, 0.8, 0.8, 0.8, true)
      GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    if i % 2 == 0 then
      x, y = 16, y - 30
    else
      x = x + 158
    end
  end

  y = y - 20
  local about = W.Label(parent, "GameFontDisableSmall")
  about:SetPoint("TOPLEFT", 16, y)
  about:SetPoint("RIGHT", parent, "RIGHT", -16, 0)
  about:SetWordWrap(true)
  local version = C_AddOns and C_AddOns.GetAddOnMetadata and C_AddOns.GetAddOnMetadata(addonName, "Version") or "?"
  about:SetText("Version " .. tostring(version) .. ".  Commands: /pb, /pb config, /pb minimap, /pb reset, /pb scan.\n"
    .. "Leveling routes are based on the WoW Forever guides at wow-professions.com.")

  self.instances[#self.instances + 1] = inst
  self:Refresh()
  return inst
end

function S:Refresh()
  for _, inst in ipairs(self.instances) do
    for _, cb in ipairs(inst.checks) do
      cb:SetChecked(cb.opt.get() and true or false)
    end
  end
end

-- Adds a panel to Blizzard's Options > AddOns list (guarded: the Settings API has changed over time).
function S:Register()
  if self.registered then return end
  self.registered = true
  local panel = CreateFrame("Frame")
  panel.name = ns.title
  self:Build(panel)
  if Settings and Settings.RegisterCanvasLayoutCategory and Settings.RegisterAddOnCategory then
    local ok, category = pcall(Settings.RegisterCanvasLayoutCategory, panel, ns.title)
    if ok and category then
      pcall(Settings.RegisterAddOnCategory, category)
      self.category = category
    end
  elseif InterfaceOptions_AddCategory then
    InterfaceOptions_AddCategory(panel)
  end
end

-- Opens the settings page inside the main window.
function S:Open()
  ns.UI:ShowSettings()
end
