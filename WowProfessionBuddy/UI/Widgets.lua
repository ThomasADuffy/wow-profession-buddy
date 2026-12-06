-- Reusable UI pieces: a scrolling list of simple "lines", embedded tooltips, buttons.
local _, ns = ...

local W = {}
ns.Widgets = W

local LINE_H = 18
local ICON = 16

-- Tooltip helpers ------------------------------------------------------------
-- tip = { kind = "item"|"spell"|"text", id = n, lines = { "..." } }
function W.ShowTooltip(owner, tip)
  if not tip then return end
  GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
  if tip.kind == "item" and tip.id then
    GameTooltip:SetItemByID(tip.id)
  elseif tip.kind == "spell" and tip.id then
    GameTooltip:SetSpellByID(tip.id)
  end
  if tip.lines then
    if tip.kind == "text" or not tip.id then
      GameTooltip:SetText(tip.lines[1] or "", 1, 1, 1)
      for i = 2, #tip.lines do GameTooltip:AddLine(tip.lines[i], 0.8, 0.8, 0.8, true) end
    else
      for _, l in ipairs(tip.lines) do GameTooltip:AddLine(l, 0.8, 0.8, 0.8, true) end
    end
  end
  GameTooltip:Show()
end

-- Embedded tooltip that lives inside our window (used by the Recipes tab).
local embedCount = 0
function W.CreateEmbeddedTooltip(parent)
  embedCount = embedCount + 1
  local tt = CreateFrame("GameTooltip", "WowProfessionBuddyEmbedTooltip" .. embedCount, parent, "GameTooltipTemplate")
  tt:SetFrameStrata(parent:GetFrameStrata())
  tt:SetFrameLevel(parent:GetFrameLevel() + 10)
  return tt
end

function W.FillEmbeddedTooltip(tt, anchor, kind, id)
  tt:SetOwner(anchor, "ANCHOR_NONE")
  tt:ClearAllPoints()
  tt:SetPoint("TOPLEFT", anchor, "TOPLEFT", 0, 0)
  if kind == "item" and id then
    tt:SetItemByID(id)
  elseif kind == "spell" and id then
    tt:SetSpellByID(id)
  else
    tt:Hide()
    return
  end
  tt:Show()
end

-- Buttons --------------------------------------------------------------------
function W.Button(parent, text, width, height, onClick)
  local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
  b:SetSize(width or 90, height or 22)
  b:SetText(text)
  if onClick then b:SetScript("OnClick", onClick) end
  return b
end

function W.Label(parent, font, text)
  local fs = parent:CreateFontString(nil, "OVERLAY", font or "GameFontNormal")
  fs:SetJustifyH("LEFT")
  if text then fs:SetText(text) end
  return fs
end

-- NPC line (trainer / vendor / quest giver): shows zone + coordinates; click sets a map pin.
-- opts = { indent?, faction?, prefix?, suffix?, cost? }
function W.NPCLine(npc, zone, opts)
  opts = opts or {}
  local U = ns.Util
  local loc = ns.Data:Location(npc)
  local text = (opts.prefix or "") .. npc
  if opts.faction and opts.faction ~= "Both" then
    text = text .. U.Color("note", " [" .. opts.faction .. "]")
  end
  text = text .. (opts.suffix or "")
  if not U.FactionOK(opts.faction) then text = U.Color("done", text) end
  local right = U.LocationRight(zone or "", loc)
  if opts.cost then right = right .. "  " .. U.Money(opts.cost) end

  local tipLines = { npc, zone }
  if loc then
    tipLines[#tipLines + 1] = "|cff66bbffCoordinates " .. U.CoordText(loc) .. "|r"
    tipLines[#tipLines + 1] = "Click to put a pin on your map."
  end
  return {
    indent = opts.indent,
    icon = loc and "Interface\\Icons\\INV_Misc_Map_01" or nil,
    text = text,
    right = right,
    tooltip = { kind = "text", lines = tipLines },
    onClick = loc and function() U.SetWaypoint(loc, npc) end or nil,
  }
end

-- Scrolling line list ----------------------------------------------------------
-- line data: { text, right?, icon?, indent?, tooltip?, onClick?, highlight?, header?, wrap? }
local function createLine(content)
  local line = CreateFrame("Button", nil, content)
  line:SetHeight(LINE_H)

  line.bg = line:CreateTexture(nil, "BACKGROUND")
  line.bg:SetAllPoints()
  line.bg:SetColorTexture(1, 0.82, 0, 0.12)
  line.bg:Hide()

  line.hl = line:CreateTexture(nil, "HIGHLIGHT")
  line.hl:SetAllPoints()
  line.hl:SetColorTexture(1, 1, 1, 0.06)

  line.icon = line:CreateTexture(nil, "ARTWORK")
  line.icon:SetSize(ICON, ICON)
  line.icon:SetPoint("TOPLEFT", 2, -1)

  line.right = line:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  line.right:SetPoint("TOPRIGHT", -4, -3)
  line.right:SetJustifyH("RIGHT")

  line.text = line:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  line.text:SetJustifyH("LEFT")
  line.text:SetJustifyV("TOP")

  line:SetScript("OnEnter", function(self)
    if self.data and self.data.tooltip then W.ShowTooltip(self, self.data.tooltip) end
  end)
  line:SetScript("OnLeave", function() GameTooltip:Hide() end)
  line:SetScript("OnClick", function(self, button)
    if self.data and self.data.onClick then self.data.onClick(self, button) end
  end)
  return line
end

function W.CreateScrollList(parent)
  local scroll = CreateFrame("ScrollFrame", nil, parent, "UIPanelScrollFrameTemplate")
  local content = CreateFrame("Frame", nil, scroll)
  content:SetSize(1, 1)
  scroll:SetScrollChild(content)
  scroll.content = content
  scroll.lines = {}
  scroll:SetScript("OnSizeChanged", function(self, w)
    content:SetWidth(w)
    if self.data then W.SetLines(self, self.data) end
  end)
  return scroll
end

function W.SetLines(scroll, data)
  scroll.data = data
  local content = scroll.content
  local width = math.max(scroll:GetWidth(), 50)
  content:SetWidth(width)
  local y = 0
  for i, d in ipairs(data) do
    local line = scroll.lines[i]
    if not line then
      line = createLine(content)
      scroll.lines[i] = line
    end
    line.data = d
    local indent = (d.indent or 0) * 14

    line:ClearAllPoints()
    line:SetPoint("TOPLEFT", content, "TOPLEFT", indent, -y)
    line:SetPoint("RIGHT", content, "RIGHT", 0, 0)

    local textLeft = 4
    if d.icon then
      line.icon:SetTexture(d.icon)
      line.icon:Show()
      textLeft = ICON + 6
    else
      line.icon:Hide()
    end

    line.right:SetText(d.right or "")
    local rightW = d.right and (line.right:GetStringWidth() + 8) or 0

    line.text:SetFontObject(d.header and "GameFontNormal" or "GameFontHighlightSmall")
    line.text:ClearAllPoints()
    line.text:SetPoint("TOPLEFT", line, "TOPLEFT", textLeft, -3)
    line.text:SetWidth(math.max(width - indent - textLeft - rightW, 20))
    line.text:SetWordWrap(d.wrap and true or false)
    line.text:SetText(d.text or "")

    local h = LINE_H
    if d.header then h = LINE_H + 4 end
    if d.wrap then h = math.max(LINE_H, line.text:GetStringHeight() + 6) end
    if d.spacer then h = d.spacer end
    line:SetHeight(h)

    line.bg:SetShown(d.highlight and true or false)
    line:EnableMouse(d.tooltip ~= nil or d.onClick ~= nil)
    line:Show()
    y = y + h
  end
  for i = #data + 1, #scroll.lines do
    scroll.lines[i]:Hide()
    scroll.lines[i].data = nil
  end
  content:SetHeight(math.max(y, 1))
end
