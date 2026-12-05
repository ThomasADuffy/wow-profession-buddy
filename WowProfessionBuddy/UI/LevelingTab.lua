-- Leveling tab: the full 1-300 route (crafts, training, recipe purchases) + shopping list.
local _, ns = ...

local W, U = ns.Widgets, ns.Util
local Tab = {}

local SHOP_W = 240
local expanded = {} -- [step] = true/false (user toggled)

local STATUS_MARK = {
  done = "|TInterface\\RaidFrame\\ReadyCheck-Ready:12|t ",
  current = "|TInterface\\Buttons\\UI-SpellbookIcon-NextPage-Up:12|t ",
  available = "|TInterface\\GossipFrame\\AvailableQuestIcon:12|t ",
  todo = "",
}

function Tab:Create(panel)
  local header = W.Label(panel, "GameFontNormalLarge")
  header:SetPoint("TOPLEFT", 2, -2)
  self.header = header

  local bar = CreateFrame("StatusBar", nil, panel)
  bar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
  bar:SetStatusBarColor(0.2, 0.6, 1)
  bar:SetHeight(14)
  bar:SetPoint("TOPLEFT", 2, -24)
  bar:SetPoint("TOPRIGHT", -2, -24)
  bar:SetMinMaxValues(0, 300)
  local barBg = bar:CreateTexture(nil, "BACKGROUND")
  barBg:SetAllPoints()
  barBg:SetColorTexture(0, 0, 0, 0.5)
  bar.text = W.Label(bar, "GameFontHighlightSmall")
  bar.text:SetPoint("CENTER")
  self.bar = bar

  local shopTitle = W.Label(panel, "GameFontNormal", "Materials still needed")
  shopTitle:SetPoint("TOPLEFT", panel, "TOPRIGHT", -SHOP_W, -44)
  self.shopTitle = shopTitle

  local route = W.CreateScrollList(panel)
  route:SetPoint("TOPLEFT", 0, -44)
  route:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -SHOP_W - 30, 0)
  self.route = route

  local shop = W.CreateScrollList(panel)
  shop:SetPoint("TOPLEFT", panel, "TOPRIGHT", -SHOP_W, -62)
  shop:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -24, 0)
  self.shop = shop
end

local function haveNeed(have, need)
  local key = have >= need and "ok" or "bad"
  return U.Color(key, string.format("%d/%d", math.min(have, need), need))
end

local function reagentLines(lines, recipe, crafts, indent)
  for _, r in ipairs(recipe.reagents or {}) do
    local need = r.n * crafts
    local have = U.GetItemCount(r.id)
    local tag = r.vendor and U.Color("note", " (vendor)") or (r.crafted and U.Color("note", " (crafted)") or "")
    lines[#lines + 1] = {
      indent = indent,
      icon = U.GetItemIcon(r.id),
      text = r.name .. tag,
      right = haveNeed(have, need),
      tooltip = { kind = "item", id = r.id },
    }
  end
end

local function trainersText(prof, rank)
  local names = {}
  for _, t in ipairs(ns.Route.TrainersFor(prof, rank)) do
    names[#names + 1] = t.name .. " (" .. t.zone .. ")"
  end
  return #names > 0 and table.concat(names, ", ") or "see Training tab"
end

local function isExpanded(step, status)
  if expanded[step] ~= nil then return expanded[step] end
  return status == "current"
end

function Tab:BuildRouteLines(prof, rows, skill)
  local lines = {}
  for _, row in ipairs(rows) do
    local step, status = row.step, row.status
    local mark = STATUS_MARK[status] or ""
    local colorKey = (status == "done") and "done" or (status == "current" and "current" or "white")

    if step.type == "craft" then
      local recipe = prof.recipeBySpell[step.spell] or { name = "Spell " .. tostring(step.spell) }
      local range = string.format("%d-%d", step.from, step.to)
      local label = string.format("%s  %s x%d", range, recipe.name, step.count)
      local right
      if status ~= "done" and row.remaining > 0 then
        right = U.Color(status == "current" and "current" or "note", row.remaining .. " left")
      end
      local open = isExpanded(step, status)
      lines[#lines + 1] = {
        text = mark .. U.Color(colorKey, label),
        right = right,
        icon = (recipe.item and U.GetItemIcon(recipe.item)) or U.GetSpellIcon(step.spell),
        highlight = status == "current",
        tooltip = recipe.item and { kind = "item", id = recipe.item } or { kind = "spell", id = step.spell },
        onClick = function()
          expanded[step] = not open
          ns.UI:Refresh()
        end,
      }
      if open and status ~= "done" then
        reagentLines(lines, recipe, math.max(row.remaining, 0), 2)
      end
      if step.note and status ~= "done" then
        lines[#lines + 1] = { indent = 2, wrap = true, text = U.Color("note", step.note) }
      end
      if step.alt and status ~= "done" then
        lines[#lines + 1] = { indent = 2, wrap = true, text = U.Color("blue", "Alternative: ") .. U.Color("note", step.alt) }
      end

    elseif step.type == "train" then
      local rank
      for _, r in ipairs(prof.ranks) do if r.name == step.rank then rank = r end end
      local reqs = string.format("skill %d, level %d, %s", step.at, step.reqLevel or 1, U.Money(step.cost))
      local levelOK = U.PlayerLevel() >= (step.reqLevel or 0)
      local label = string.format("Train %s (%d-%d)", step.rank, rank and rank.min or 0, rank and rank.max or 0)
      lines[#lines + 1] = {
        text = mark .. U.Color(status == "done" and "done" or "orange", label),
        right = status ~= "done" and U.Color(levelOK and "note" or "bad", reqs) or nil,
        icon = "Interface\\Icons\\INV_Misc_Book_11",
        highlight = status == "available",
        tooltip = { kind = "text", lines = { "Train " .. step.rank, "Requires " .. reqs, "Trainers: " .. trainersText(prof, step.rank) } },
      }
      if status ~= "done" then
        lines[#lines + 1] = { indent = 2, wrap = true, text = U.Color("note", "Trainers: " .. trainersText(prof, step.rank)) }
      end

    elseif step.type == "recipe" then
      local recipe = step.spell and prof.recipeBySpell[step.spell]
      local where = ""
      if recipe and recipe.sources then
        local parts = {}
        for _, s in ipairs(recipe.sources) do
          if s.type == "vendor" and U.FactionOK(s.faction) then
            parts[#parts + 1] = s.npc .. " (" .. s.zone .. ")" .. (s.cost and (" " .. U.Money(s.cost)) or "")
          end
        end
        where = table.concat(parts, ", ")
      end
      local label = string.format("Buy %s%s", step.name, step.optional and " (optional)" or "")
      lines[#lines + 1] = {
        text = mark .. U.Color(status == "done" and "done" or "blue", label),
        right = status ~= "done" and U.Color("note", "at " .. step.at) or nil,
        icon = U.GetItemIcon(step.recipeItem),
        highlight = status == "available" and not step.optional,
        tooltip = { kind = "item", id = step.recipeItem },
      }
      if status ~= "done" then
        if where ~= "" then
          lines[#lines + 1] = { indent = 2, wrap = true, text = U.Color("note", "Sold by: " .. where) }
        end
        if step.note then
          lines[#lines + 1] = { indent = 2, wrap = true, text = U.Color("note", step.note) }
        end
      end

    elseif step.type == "note" then
      lines[#lines + 1] = { wrap = true, text = U.Color("note", step.text) }
    end
  end
  return lines
end

function Tab:Refresh()
  local prof = ns.UI:GetProfession()
  if not prof then
    self.header:SetText("No profession data loaded.")
    W.SetLines(self.route, {})
    W.SetLines(self.shop, {})
    return
  end

  local skill, maxSkill, has = ns.Professions:Get(prof)
  self.header:SetText(prof.name .. (has and "" or U.Color("note", "  (not learned on this character)")))
  self.bar:SetValue(skill)
  self.bar.text:SetText(string.format("%d / %d  (cap %d)", skill, 300, maxSkill))

  local rows, shopping = ns.Route.Evaluate(prof, skill, maxSkill)
  W.SetLines(self.route, self:BuildRouteLines(prof, rows, skill))

  local shopLines = {}
  for _, e in ipairs(shopping) do
    shopLines[#shopLines + 1] = {
      icon = U.GetItemIcon(e.id),
      text = e.name .. (e.vendor and U.Color("note", " (vendor)") or ""),
      right = haveNeed(e.have, e.need),
      tooltip = { kind = "item", id = e.id },
    }
  end
  if #shopLines == 0 then
    shopLines[1] = { text = U.Color("ok", "Nothing left to gather!") }
  end
  W.SetLines(self.shop, shopLines)
end

ns.UI:RegisterTab("leveling", "Leveling", Tab, true)
