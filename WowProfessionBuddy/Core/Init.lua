-- Profession Buddy: bootstrap, SavedVariables, events, slash command.
local addonName, ns = ...

ns.name = addonName
ns.title = "Profession Buddy"

local accountDefaults = {
  window = { w = 900, h = 580, minimized = false, tab = "leveling" },
  minimap = { hide = false, angle = 215 },
  lockWindow = false,
  useTomTom = true,
  showOtherFaction = false,
}
local charDefaults = {
  selectedProfession = nil, -- skillLine id
  known = {},               -- [recipeSpellID] = true, learned recipes seen in the trade skill window
}

local function applyDefaults(db, defaults)
  for k, v in pairs(defaults) do
    if db[k] == nil then
      if type(v) == "table" then
        db[k] = {}
        applyDefaults(db[k], v)
      else
        db[k] = v
      end
    elseif type(v) == "table" and type(db[k]) == "table" then
      applyDefaults(db[k], v)
    end
  end
end

function ns:Print(...)
  print("|cff33ff99" .. ns.title .. "|r:", ...)
end

-- Coalesce many events into one UI refresh.
local refreshPending = false
function ns:RequestRefresh()
  if refreshPending then return end
  refreshPending = true
  C_Timer.After(0.15, function()
    refreshPending = false
    if ns.UI and ns.UI.frame and ns.UI.frame:IsShown() then
      ns.UI:Refresh()
    end
  end)
end

local events = CreateFrame("Frame")
events:SetScript("OnEvent", function(self, event, ...)
  if self[event] then self[event](self, ...) end
end)

function events:ADDON_LOADED(name)
  if name ~= addonName then return end
  WowProfessionBuddyDB = WowProfessionBuddyDB or {}
  WowProfessionBuddyCharDB = WowProfessionBuddyCharDB or {}
  applyDefaults(WowProfessionBuddyDB, accountDefaults)
  applyDefaults(WowProfessionBuddyCharDB, charDefaults)
  ns.db = WowProfessionBuddyDB
  ns.char = WowProfessionBuddyCharDB
  self:UnregisterEvent("ADDON_LOADED")
end

function events:PLAYER_LOGIN()
  ns.Professions:Scan()
  ns.Minimap:Create()
  ns.Settings:Register()
end

function events:SKILL_LINES_CHANGED()
  ns.Professions:Scan()
  ns:RequestRefresh()
end

function events:TRADE_SKILL_LIST_UPDATE()
  ns.Professions:ScanKnownRecipes()
  ns:RequestRefresh()
end

function events:LEARNED_SPELL_IN_TAB()
  ns:RequestRefresh()
end

function events:BAG_UPDATE_DELAYED() ns:RequestRefresh() end
function events:PLAYERBANKSLOTS_CHANGED() ns:RequestRefresh() end
function events:QUEST_TURNED_IN() ns:RequestRefresh() end
function events:PLAYER_LEVEL_UP() ns:RequestRefresh() end

local function safeRegister(frame, event)
  -- Some events may not exist on every client; don't error if one is missing.
  pcall(frame.RegisterEvent, frame, event)
end

for _, e in ipairs({
  "ADDON_LOADED", "PLAYER_LOGIN", "SKILL_LINES_CHANGED", "TRADE_SKILL_LIST_UPDATE",
  "LEARNED_SPELL_IN_TAB", "BAG_UPDATE_DELAYED", "PLAYERBANKSLOTS_CHANGED",
  "QUEST_TURNED_IN", "PLAYER_LEVEL_UP",
}) do
  safeRegister(events, e)
end

-- Shared actions (slash commands, settings panel, minimap menu) ---------------
function ns:ResetWindow()
  ns.db.window = nil
  applyDefaults(ns.db, accountDefaults)
  ns.UI:ResetPosition()
  ns:Print("Window position and size reset.")
end

function ns:Rescan()
  ns.Professions:Scan()
  ns.Professions:ScanKnownRecipes()
  ns:RequestRefresh()
  ns:Print("Professions rescanned. Open each profession window once to update known recipes.")
end

function ns:ResetSettings()
  for k in pairs(accountDefaults) do ns.db[k] = nil end
  applyDefaults(ns.db, accountDefaults)
  ns.Minimap:Update()
  ns.UI:ResetPosition()
  ns.Settings:Refresh()
  ns:Print("Settings reset to defaults.")
end

-- Slash commands ------------------------------------------------------------
SLASH_WOWPROFESSIONBUDDY1 = "/pb"
SLASH_WOWPROFESSIONBUDDY2 = "/profbuddy"
SlashCmdList.WOWPROFESSIONBUDDY = function(msg)
  local cmd = (msg or ""):match("^(%S*)"):lower()
  if cmd == "reset" then
    ns:ResetWindow()
  elseif cmd == "scan" then
    ns:Rescan()
  elseif cmd == "config" or cmd == "settings" or cmd == "options" then
    ns.Settings:Open()
  elseif cmd == "minimap" then
    ns.Minimap:SetShown(ns.db.minimap.hide)
    ns:Print("Minimap button " .. (ns.db.minimap.hide and "hidden" or "shown") .. ".")
  elseif cmd == "help" then
    ns:Print("/pb - toggle window, /pb config - settings, /pb minimap - show/hide minimap button, "
      .. "/pb reset - reset window, /pb scan - rescan professions")
  else
    ns.UI:Toggle()
  end
end

-- Addon compartment (minimap addon menu) -------------------------------------
function WowProfessionBuddy_OnAddonCompartmentClick(_, buttonName)
  if buttonName == "RightButton" then
    ns.Settings:Open()
  else
    ns.UI:Toggle()
  end
end

function WowProfessionBuddy_OnAddonCompartmentEnter(_, menuButtonFrame)
  GameTooltip:SetOwner(menuButtonFrame or UIParent, "ANCHOR_LEFT")
  GameTooltip:AddLine(ns.title)
  GameTooltip:AddLine("Left-click: toggle the window", 1, 1, 1)
  GameTooltip:AddLine("Right-click: settings", 1, 1, 1)
  GameTooltip:Show()
end

function WowProfessionBuddy_OnAddonCompartmentLeave()
  GameTooltip:Hide()
end
