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
  local routeTitle = W.Label(panel, "GameFontNormal", "Route 1-300")
  routeTitle:SetPoint("TOPLEFT", 2, 0)
  self.routeTitle = routeTitle

  -- Switch between alternative routes (e.g. Fishing + Cooking together); hidden when there's only one.
  local routeBtn = W.Button(panel, "Switch route", 104, 18, function() Tab:NextRoute() end)
  routeBtn:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -SHOP_W - 34, 2)
  routeBtn:SetScript("OnEnter", function(b)
    local prof = ns.UI:GetProfession()
    if not prof then return end
    local active = ns.Data:ActiveRoute(prof)
    local tip = { "Leveling routes" }
    for _, r in ipairs(ns.Data:Routes(prof)) do
      tip[#tip + 1] = (r == active and U.Color("ok", "> ") or "   ") .. r.name
    end
    tip[#tip + 1] = U.Color("note", "Click to switch. Saved per character.")
    W.ShowTooltip(b, { kind = "text", lines = tip })
  end)
  routeBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
  self.routeBtn = routeBtn

  local hint = W.Label(panel, "GameFontDisableSmall", "Click a step to show its materials; click an NPC to pin it on your map.")
  hint:SetPoint("LEFT", routeTitle, "RIGHT", 10, 0)
  hint:SetPoint("RIGHT", routeBtn, "LEFT", -6, 0)
  hint:SetWordWrap(false)

  local route = W.CreateScrollList(panel)
  route:SetPoint("TOPLEFT", 0, -20)
  route:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -SHOP_W - 34, 0)
  self.route = route

  -- Right column: shopping list on a slightly darker strip
  local strip = panel:CreateTexture(nil, "BACKGROUND")
  strip:SetPoint("TOPLEFT", panel, "TOPRIGHT", -SHOP_W - 8, 0)
  strip:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", 0, 0)
  strip:SetColorTexture(0, 0, 0, 0.3)

  local shopTitle = W.Label(panel, "GameFontNormal", "Shopping list")
  shopTitle:SetPoint("TOPLEFT", panel, "TOPRIGHT", -SHOP_W, 0)
  self.shopTitle = shopTitle

  local shop = W.CreateScrollList(panel)
  shop:SetPoint("TOPLEFT", panel, "TOPRIGHT", -SHOP_W, -20)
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

local function trainerLines(lines, prof, rank, indent)
  local list = ns.Route.TrainersFor(prof, rank, ns.db.showOtherFaction)
  if #list == 0 then
    lines[#lines + 1] = { indent = indent, text = U.Color("note", "Trainers: see the Training tab.") }
    return
  end
  for _, t in ipairs(list) do
    lines[#lines + 1] = W.NPCLine(t.name, t.zone, { indent = indent, faction = t.faction })
  end
end

local function isExpanded(step, status)
  if expanded[step] ~= nil then return expanded[step] end
  return status == "current" or status == "available"
end

local function toggler(step, open)
  return function()
    expanded[step] = not open
    ns.UI:Refresh()
  end
end

-- Cycle to the next leveling route for the selected profession.
function Tab:NextRoute()
  local prof = ns.UI:GetProfession()
  if not prof then return end
  local routes = ns.Data:Routes(prof)
  local active = ns.Data:ActiveRoute(prof)
  for i, r in ipairs(routes) do
    if r == active then
      local nextRoute = routes[i % #routes + 1]
      ns.Data:SetActiveRoute(prof, nextRoute.key)
      break
    end
  end
  ns.UI:Refresh()
end

function Tab:BuildRouteLines(pageProf, rows, skill, route)
  local lines = {}
  if route and route.desc then
    lines[#lines + 1] = { wrap = true, text = U.Color("note", route.desc) }
  end
  for _, row in ipairs(rows) do
    local step, status = row.step, row.status
    local prof = row.prof or pageProf
    local mark = STATUS_MARK[status] or ""
    -- Combined routes: say which profession each step is for.
    if route and route.mixed then
      mark = mark .. U.Color(prof.gathering and "blue" or "gold", prof.name .. ": ")
    end
    local colorKey = (status == "done") and "done" or (status == "current" and "current" or "white")
    local open = status ~= "done" and isExpanded(step, status)

    if step.type == "craft" then
      local recipe = prof.recipeBySpell[step.spell] or { name = "Spell " .. tostring(step.spell) }
      local range = string.format("%d-%d", step.from, step.to)
      local label = string.format("%s  %s x%d%s", range, recipe.name, step.count, step.optional and " (optional)" or "")
      local right
      if status ~= "done" and row.remaining > 0 then
        right = U.Color(status == "current" and "current" or "note", row.remaining .. " left")
      end
      lines[#lines + 1] = {
        text = mark .. U.Color(colorKey, label),
        right = right,
        icon = (recipe.item and U.GetItemIcon(recipe.item)) or U.GetSpellIcon(step.spell),
        highlight = status == "current",
        tooltip = recipe.item and { kind = "item", id = recipe.item } or { kind = "spell", id = step.spell },
        onClick = toggler(step, open),
      }
      if open then
        reagentLines(lines, recipe, math.max(row.remaining, 0), 2)
      end
      if step.note and status ~= "done" then
        lines[#lines + 1] = { indent = 2, wrap = true, text = U.Color("note", step.note) }
      end
      if step.alt and status ~= "done" then
        lines[#lines + 1] = { indent = 2, wrap = true, text = U.Color("blue", "Alternative: ") .. U.Color("note", step.alt) }
      end

    elseif step.type == "train" then
      local rank = ns.Route.GetRank(prof, step.rank)
      local costText = step.cost and (", " .. U.Money(step.cost)) or ""
      local reqs = string.format("skill %d, level %d%s", step.at, step.reqLevel or 1, costText)
      local levelOK = U.PlayerLevel() >= (step.reqLevel or 0)
      local verb = (rank and rank.via == "book") and "Learn" or ((rank and rank.via == "quest") and "Quest for" or "Train")
      local label = string.format("%s %s (%d-%d)", verb, step.rank, rank and rank.min or 0, rank and rank.max or 0)
      lines[#lines + 1] = {
        text = mark .. U.Color(status == "done" and "done" or "orange", label),
        right = status ~= "done" and U.Color(levelOK and "note" or "bad", reqs) or nil,
        icon = (rank and rank.item and U.GetItemIcon(rank.item)) or "Interface\\Icons\\INV_Misc_Book_11",
        highlight = status == "available",
        tooltip = (rank and rank.item) and { kind = "item", id = rank.item }
          or { kind = "text", lines = { label, "Requires " .. reqs, "Click to show where." } },
        onClick = status ~= "done" and toggler(step, open) or nil,
      }
      if open then
        if rank and rank.note then
          lines[#lines + 1] = { indent = 2, wrap = true, text = U.Color("note", rank.note) }
        end
        trainerLines(lines, prof, step.rank, 2)
      end
      if step.note and status ~= "done" then
        lines[#lines + 1] = { indent = 2, wrap = true, text = U.Color("note", step.note) }
      end

    elseif step.type == "gather" then
      local label = string.format("%d-%d  %s%s", step.from, step.to, step.zone, step.optional and " (optional)" or "")
      lines[#lines + 1] = {
        text = mark .. U.Color(colorKey, label),
        right = step.level and U.Color("note", step.level) or nil,
        icon = prof.icon,
        highlight = status == "current",
        tooltip = { kind = "text", lines = { label, step.text } },
        onClick = status ~= "done" and toggler(step, open) or nil,
      }
      if open then
        lines[#lines + 1] = { indent = 2, wrap = true, text = U.Color("white", step.text) }
        if step.note then
          lines[#lines + 1] = { indent = 2, wrap = true, text = U.Color("note", step.note) }
        end
      end
      if step.alt and status ~= "done" then
        lines[#lines + 1] = { indent = 2, wrap = true, text = U.Color("blue", "Alternative: ") .. U.Color("note", step.alt) }
      end

    elseif step.type == "recipe" then
      local recipe = step.spell and prof.recipeBySpell[step.spell]
      local label = string.format("Buy %s%s", step.name, step.optional and " (optional)" or "")
      lines[#lines + 1] = {
        text = mark .. U.Color(status == "done" and "done" or "blue", label),
        right = status ~= "done" and U.Color("note", "at " .. step.at) or nil,
        icon = U.GetItemIcon(step.recipeItem),
        highlight = status == "available" and not step.optional,
        tooltip = { kind = "item", id = step.recipeItem },
        onClick = status ~= "done" and toggler(step, open) or nil,
      }
      if open then
        for _, s in ipairs(recipe and recipe.sources or {}) do
          if s.type == "vendor" and (ns.db.showOtherFaction or U.FactionOK(s.faction)) then
            lines[#lines + 1] = W.NPCLine(s.npc, s.zone, {
              indent = 2, faction = s.faction, cost = s.cost,
              prefix = U.Color("note", "Sold by "),
              suffix = s.note and U.Color("note", " - " .. s.note) or nil,
            })
          end
        end
      end
      if step.note and status ~= "done" then
        lines[#lines + 1] = { indent = 2, wrap = true, text = U.Color("note", step.note) }
      end

    elseif step.type == "note" then
      lines[#lines + 1] = { wrap = true, text = U.Color("note", step.text) }
    end
  end
  return lines
end

function Tab:Refresh()
  local prof = ns.UI:GetProfession()
  if not prof then return end

  local skill, maxSkill = ns.Professions:Get(prof)

  local route = ns.Data:ActiveRoute(prof)
  self.routeTitle:SetText(route.key == "standard" and "Route 1-300" or route.name)
  self.routeBtn:SetShown(#ns.Data:Routes(prof) > 1)

  local rows, shopping = ns.Route.Evaluate(prof, skill, maxSkill, route)
  W.SetLines(self.route, self:BuildRouteLines(prof, rows, skill, route))

  local shopLines = {}
  local toolsHeader = false
  for _, e in ipairs(shopping) do
    if e.tool and not toolsHeader then
      shopLines[#shopLines + 1] = { header = true, text = "Tools" }
      toolsHeader = true
    elseif not e.tool and toolsHeader then
      shopLines[#shopLines + 1] = { header = true, text = "Materials" }
      toolsHeader = false
    end
    local tip = { kind = "item", id = e.id, lines = e.note and { e.note } or nil }
    shopLines[#shopLines + 1] = {
      icon = U.GetItemIcon(e.id),
      text = e.name .. (e.vendor and U.Color("note", " (vendor)") or (e.crafted and U.Color("note", " (craft it)") or "")),
      right = haveNeed(e.have, e.need),
      tooltip = tip,
    }
  end
  if #shopLines == 0 then
    shopLines[1] = { text = U.Color("ok", prof.gathering and "No materials needed." or "Nothing left to gather!") }
  end
  W.SetLines(self.shop, shopLines)
end

ns.UI:RegisterTab("leveling", "Leveling", Tab)
