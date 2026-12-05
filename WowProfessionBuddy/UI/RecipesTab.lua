-- Recipes tab: search all recipes, see where they come from, with recipe + item tooltips.
local _, ns = ...

local W, U = ns.Widgets, ns.Util
local Tab = { profFilter = nil, sourceFilter = nil, query = "", selected = nil }

local SOURCE_TYPES = { "trainer", "vendor", "drop", "quest", "other" }
local SOURCE_LABEL = { trainer = "Trainer", vendor = "Vendor", drop = "Drop", quest = "Quest", other = "Other" }

-- nil -> first -> ... -> last -> nil ("All")
local function cycle(list, current)
  if current == nil then return list[1] end
  for i, v in ipairs(list) do
    if v == current then return list[i + 1] end
  end
  return nil
end

function Tab:Create(panel)
  local search = CreateFrame("EditBox", nil, panel, "InputBoxTemplate")
  search:SetSize(220, 20)
  search:SetPoint("TOPLEFT", 6, 0)
  search:SetAutoFocus(false)
  search:SetScript("OnTextChanged", function(box)
    Tab.query = (box:GetText() or ""):lower()
    Tab:Refresh()
  end)
  search:SetScript("OnEscapePressed", function(box) box:ClearFocus() end)
  search:SetScript("OnEnterPressed", function(box) box:ClearFocus() end)
  local hint = W.Label(search, "GameFontDisableSmall", "Search recipes, reagents, vendors...")
  hint:SetPoint("LEFT", 2, 0)
  search:HookScript("OnTextChanged", function(box) hint:SetShown(box:GetText() == "") end)
  self.search = search

  local profBtn = W.Button(panel, "", 140, 20, function()
    local ids = {}
    for _, p in ipairs(ns.Data:All()) do ids[#ids + 1] = p.skillLine end
    Tab.profFilter = cycle(ids, Tab.profFilter)
    Tab:Refresh()
  end)
  profBtn:SetPoint("LEFT", search, "RIGHT", 10, 0)
  self.profBtn = profBtn

  local srcBtn = W.Button(panel, "", 120, 20, function()
    Tab.sourceFilter = cycle(SOURCE_TYPES, Tab.sourceFilter)
    Tab:Refresh()
  end)
  srcBtn:SetPoint("LEFT", profBtn, "RIGHT", 6, 0)
  self.srcBtn = srcBtn

  local count = W.Label(panel, "GameFontDisableSmall")
  count:SetPoint("LEFT", srcBtn, "RIGHT", 10, 0)
  self.count = count

  -- Left: result list
  local list = W.CreateScrollList(panel)
  list:SetPoint("TOPLEFT", 0, -28)
  list:SetPoint("BOTTOMLEFT", 0, 0)
  list:SetWidth(280)
  self.list = list

  -- Right: details + embedded tooltips
  local detail = CreateFrame("Frame", nil, panel)
  detail:SetPoint("TOPLEFT", list, "TOPRIGHT", 30, 0)
  detail:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", 0, 0)
  detail:SetClipsChildren(true)
  self.detail = detail

  local info = W.CreateScrollList(detail)
  info:SetPoint("TOPLEFT", 0, 0)
  info:SetPoint("TOPRIGHT", -24, 0)
  info:SetHeight(150)
  self.info = info

  local tipArea = CreateFrame("Frame", nil, detail)
  tipArea:SetPoint("TOPLEFT", info, "BOTTOMLEFT", 0, -8)
  tipArea:SetPoint("BOTTOMRIGHT", detail, "BOTTOMRIGHT", 0, 0)
  self.tipArea = tipArea

  self.recipeTip = W.CreateEmbeddedTooltip(tipArea)
  self.itemTip = W.CreateEmbeddedTooltip(tipArea)

  panel:SetScript("OnSizeChanged", function(p, w)
    list:SetWidth(math.max(220, math.floor(w * 0.42)))
  end)
  panel:SetScript("OnHide", function()
    Tab.recipeTip:Hide()
    Tab.itemTip:Hide()
  end)
end

local function sourceMatches(recipe, filter)
  if not filter then return true end
  for _, s in ipairs(recipe.sources or {}) do
    if s.type == filter then return true end
  end
  return false
end

local function textMatches(recipe, q)
  if q == "" then return true end
  if recipe.name:lower():find(q, 1, true) then return true end
  for _, r in ipairs(recipe.reagents or {}) do
    if r.name:lower():find(q, 1, true) then return true end
  end
  for _, s in ipairs(recipe.sources or {}) do
    for _, field in ipairs({ s.npc, s.zone, s.note, s.rank }) do
      if field and field:lower():find(q, 1, true) then return true end
    end
  end
  return false
end

local function sourceSummary(recipe)
  local kinds, seen = {}, {}
  for _, s in ipairs(recipe.sources or {}) do
    if not seen[s.type] then
      seen[s.type] = true
      kinds[#kinds + 1] = SOURCE_LABEL[s.type] or s.type
    end
  end
  return table.concat(kinds, "/")
end

function Tab:ShowDetail(recipe)
  self.selected = recipe
  local lines = {}
  if not recipe then
    lines[1] = { text = U.Color("note", "Select a recipe to see where it comes from.") }
    W.SetLines(self.info, lines)
    self.recipeTip:Hide()
    self.itemTip:Hide()
    return
  end

  local prof = recipe.profession
  local known = ns.Professions:IsRecipeKnown(recipe.spell)
  lines[#lines + 1] = {
    header = true,
    icon = (recipe.item and U.GetItemIcon(recipe.item)) or U.GetSpellIcon(recipe.spell),
    text = recipe.name,
    right = known and U.Color("ok", "Known") or nil,
  }
  lines[#lines + 1] = {
    text = U.Color("note", string.format("%s - requires skill %d", prof.name, recipe.skill or 0)),
  }
  for _, s in ipairs(recipe.sources or {}) do
    local label = SOURCE_LABEL[s.type] or s.type
    local text
    if s.type == "trainer" then
      text = string.format("%s: %s trainer", label, s.rank or "any")
    else
      text = label .. ": " .. (s.npc or "") .. (s.zone and (" - " .. s.zone) or "")
    end
    if s.faction and s.faction ~= "Both" then text = text .. U.Color("note", " [" .. s.faction .. "]") end
    if s.note then text = text .. U.Color("note", " (" .. s.note .. ")") end
    lines[#lines + 1] = {
      indent = 1, wrap = true,
      text = U.FactionOK(s.faction) and text or U.Color("done", text),
      right = s.cost and U.Money(s.cost) or nil,
    }
  end
  if recipe.note then
    lines[#lines + 1] = { wrap = true, text = U.Color("orange", recipe.note) }
  end
  local reagentText = {}
  for _, r in ipairs(recipe.reagents or {}) do
    reagentText[#reagentText + 1] = r.n .. "x " .. r.name
  end
  if #reagentText > 0 then
    lines[#lines + 1] = { wrap = true, text = U.Color("note", "Reagents: " .. table.concat(reagentText, ", ")) }
  end
  W.SetLines(self.info, lines)

  -- Embedded tooltips: recipe (scroll item if it has one, else the spell), then the crafted item.
  local rt, it = self.recipeTip, self.itemTip
  if recipe.recipeItem then
    W.FillEmbeddedTooltip(rt, self.tipArea, "item", recipe.recipeItem)
  else
    W.FillEmbeddedTooltip(rt, self.tipArea, "spell", recipe.spell)
  end
  if recipe.item then
    it:SetOwner(self.tipArea, "ANCHOR_NONE")
    it:ClearAllPoints()
    if rt:IsShown() then
      it:SetPoint("TOPLEFT", rt, "TOPRIGHT", 8, 0)
    else
      it:SetPoint("TOPLEFT", self.tipArea, "TOPLEFT")
    end
    it:SetItemByID(recipe.item)
    it:Show()
    -- Not enough room side by side? Stack underneath instead.
    if rt:IsShown() and (rt:GetWidth() + it:GetWidth() + 8) > self.tipArea:GetWidth() then
      it:ClearAllPoints()
      it:SetPoint("TOPLEFT", rt, "BOTTOMLEFT", 0, -6)
    end
  else
    it:Hide()
  end
end

function Tab:Refresh()
  local profName = "All professions"
  if self.profFilter then
    local p = ns.Data:Get(self.profFilter)
    profName = p and p.name or profName
  end
  self.profBtn:SetText(profName)
  self.srcBtn:SetText(self.sourceFilter and SOURCE_LABEL[self.sourceFilter] or "All sources")

  local results = {}
  for _, recipe in ipairs(ns.Data:AllRecipes()) do
    if (not self.profFilter or recipe.profession.skillLine == self.profFilter)
      and sourceMatches(recipe, self.sourceFilter)
      and textMatches(recipe, self.query) then
      results[#results + 1] = recipe
    end
  end
  table.sort(results, function(a, b)
    if a.profession.name ~= b.profession.name then return a.profession.name < b.profession.name end
    if (a.skill or 0) ~= (b.skill or 0) then return (a.skill or 0) < (b.skill or 0) end
    return a.name < b.name
  end)
  self.count:SetText(#results .. " recipes")

  local lines = {}
  for _, recipe in ipairs(results) do
    local known = ns.Professions:IsRecipeKnown(recipe.spell)
    lines[#lines + 1] = {
      icon = (recipe.item and U.GetItemIcon(recipe.item)) or U.GetSpellIcon(recipe.spell),
      text = string.format("%s %s", U.Color("note", "[" .. (recipe.skill or 0) .. "]"),
        known and U.Color("done", recipe.name) or recipe.name),
      right = U.Color("note", sourceSummary(recipe)),
      highlight = recipe == self.selected,
      tooltip = recipe.item and { kind = "item", id = recipe.item } or { kind = "spell", id = recipe.spell },
      onClick = function()
        Tab:ShowDetail(recipe)
        Tab:Refresh()
      end,
    }
  end
  W.SetLines(self.list, lines)

  local stillVisible = false
  for _, r in ipairs(results) do if r == self.selected then stillVisible = true end end
  if not stillVisible then self.selected = nil end
  if not self.selected or not self.recipeTip:IsShown() then
    self:ShowDetail(self.selected)
  end
end

ns.UI:RegisterTab("recipes", "Recipes", Tab, false)
