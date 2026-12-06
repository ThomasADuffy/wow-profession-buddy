-- Minimap button: left-click toggles the window, right-click opens settings, drag to move it
-- around the minimap edge. Built natively (same textures LibDBIcon uses), no libraries.
local _, ns = ...

local M = {}
ns.Minimap = M

-- The Professions icon from the game's micro menu (same art as its Professions button);
-- falls back to a classic profession icon if this client lacks the atlas.
local ICON_ATLAS = "UI-HUD-MicroMenu-Professions-Up" -- verify in game
local ICON_FALLBACK = "Interface\\Icons\\Trade_BlackSmithing"

local function updatePosition(button)
  local angle = math.rad(ns.db.minimap.angle or 215)
  local radius = (Minimap:GetWidth() / 2) + 5
  button:ClearAllPoints()
  button:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * radius, math.sin(angle) * radius)
end

local function onDragUpdate(button)
  local mx, my = Minimap:GetCenter()
  local scale = Minimap:GetEffectiveScale()
  local cx, cy = GetCursorPosition()
  cx, cy = cx / scale, cy / scale
  ns.db.minimap.angle = math.deg(math.atan2(cy - my, cx - mx)) % 360
  updatePosition(button)
end

function M:Create()
  if self.button then return end
  local b = CreateFrame("Button", "WowProfessionBuddyMinimapButton", Minimap)
  b:SetSize(31, 31)
  b:SetFrameStrata("MEDIUM")
  b:SetFrameLevel(Minimap:GetFrameLevel() + 8)
  b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
  b:RegisterForDrag("LeftButton")
  b:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

  local bg = b:CreateTexture(nil, "BACKGROUND")
  bg:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
  bg:SetSize(20, 20)
  bg:SetPoint("TOPLEFT", 7, -5)

  local icon = b:CreateTexture(nil, "ARTWORK")
  if C_Texture and C_Texture.GetAtlasInfo and C_Texture.GetAtlasInfo(ICON_ATLAS) then
    icon:SetAtlas(ICON_ATLAS)
    icon:SetSize(18, 23)
    icon:SetPoint("CENTER", b, "TOPLEFT", 16, -15)
  else
    icon:SetTexture(ICON_FALLBACK)
    icon:SetSize(17, 17)
    icon:SetPoint("TOPLEFT", 7, -6)
    icon:SetTexCoord(0.05, 0.95, 0.05, 0.95)
  end
  b.icon = icon

  local border = b:CreateTexture(nil, "OVERLAY")
  border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
  border:SetSize(53, 53)
  border:SetPoint("TOPLEFT")

  b:SetScript("OnClick", function(_, button)
    if button == "RightButton" then
      ns.Settings:Open()
    else
      ns.UI:Toggle()
    end
  end)
  b:SetScript("OnDragStart", function(self)
    self:SetScript("OnUpdate", onDragUpdate)
  end)
  b:SetScript("OnDragStop", function(self)
    self:SetScript("OnUpdate", nil)
  end)
  b:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:AddLine(ns.title)
    GameTooltip:AddLine("Left-click: toggle the window", 1, 1, 1)
    GameTooltip:AddLine("Right-click: settings", 1, 1, 1)
    GameTooltip:AddLine("Drag: move this button", 0.7, 0.7, 0.7)
    GameTooltip:Show()
  end)
  b:SetScript("OnLeave", function() GameTooltip:Hide() end)

  self.button = b
  self:Update()
end

function M:Update()
  if not self.button then return end
  updatePosition(self.button)
  self.button:SetShown(not ns.db.minimap.hide)
end

function M:SetShown(show)
  ns.db.minimap.hide = not show
  self:Update()
  if ns.Settings then ns.Settings:Refresh() end
end
