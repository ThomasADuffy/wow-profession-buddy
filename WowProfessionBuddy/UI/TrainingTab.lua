-- Training tab: rank-ups with trainers, recipes to buy, and profession quests.
local _, ns = ...

local W, U = ns.Widgets, ns.Util
local Tab = {}

function Tab:Create(panel)
  local hint = W.Label(panel, "GameFontDisableSmall", "Click a trainer or vendor to pin it on your map.")
  hint:SetPoint("TOPLEFT", 2, -4)

  local toggle = W.Button(panel, "Show other faction", 150, 20, function()
    ns.db.showOtherFaction = not ns.db.showOtherFaction
    ns.Settings:Refresh()
    ns.UI:Refresh()
  end)
  toggle:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -24, 0)
  self.toggle = toggle

  local list = W.CreateScrollList(panel)
  list:SetPoint("TOPLEFT", 0, -24)
  list:SetPoint("BOTTOMRIGHT", -24, 0)
  self.list = list
end

local function rankStatus(rank, skill, maxSkill)
  if maxSkill >= rank.max or ns.Route.RankQuestDone(rank) then return "done", U.Color("ok", "Learned") end
  local skillOK = skill >= rank.reqSkill
  local levelOK = U.PlayerLevel() >= rank.reqLevel
  if skillOK and levelOK then return "available", U.Color("current", "Ready to train") end
  local missing = {}
  if not skillOK then missing[#missing + 1] = "skill " .. rank.reqSkill end
  if not levelOK then missing[#missing + 1] = "level " .. rank.reqLevel end
  return "todo", U.Color("bad", "Needs " .. table.concat(missing, ", "))
end

function Tab:Refresh()
  local showAll = ns.db.showOtherFaction
  self.toggle:SetText(showAll and "Hide other faction" or "Show other faction")
  local prof = ns.UI:GetProfession()
  if not prof then W.SetLines(self.list, {}) return end
  local skill, maxSkill = ns.Professions:Get(prof)
  local lines = {}

  lines[#lines + 1] = { header = true, text = prof.name .. " ranks" }
  for _, rank in ipairs(prof.ranks) do
    local status, statusText = rankStatus(rank, skill, maxSkill)
    lines[#lines + 1] = {
      icon = "Interface\\Icons\\INV_Misc_Book_11",
      text = U.Color(status == "done" and "done" or "white",
        string.format("%s  (%d-%d)", rank.name, rank.min, rank.max)),
      right = statusText,
      highlight = status == "available",
    }
    local how = rank.via == "book" and "Learned from a book. " or (rank.via == "quest" and "Learned from a quest. " or "")
    lines[#lines + 1] = {
      indent = 2,
      text = U.Color("note", string.format("%sRequires skill %d, character level %d.%s", how,
        rank.reqSkill, rank.reqLevel, rank.cost and (" Cost " .. U.Money(rank.cost)) or "")),
    }
    if rank.item and status ~= "done" then
      lines[#lines + 1] = {
        indent = 2, icon = U.GetItemIcon(rank.item),
        text = U.Color("blue", "Book: ") .. (rank.itemName or ("item " .. rank.item)),
        tooltip = { kind = "item", id = rank.item },
      }
    end
    if rank.note and status ~= "done" then
      lines[#lines + 1] = { indent = 2, wrap = true, text = U.Color("note", rank.note) }
    end
    if status ~= "done" then
      for _, t in ipairs(ns.Route.TrainersFor(prof, rank.name, showAll)) do
        lines[#lines + 1] = W.NPCLine(t.name, t.zone, { indent = 2, faction = t.faction })
      end
    end
    lines[#lines + 1] = { spacer = 6 }
  end

  -- Recipes that must be bought for the route
  local any = false
  for _, step in ipairs(prof.steps) do
    if step.type == "recipe" then
      if not any then
        lines[#lines + 1] = { header = true, text = "Recipes to buy" }
        any = true
      end
      local known = ns.Professions:IsRecipeKnown(step.spell)
      local recipe = step.spell and prof.recipeBySpell[step.spell]
      lines[#lines + 1] = {
        icon = U.GetItemIcon(step.recipeItem),
        text = (known and U.Color("done", step.name) or step.name) .. (step.optional and U.Color("note", " (optional)") or ""),
        right = known and U.Color("ok", "Known") or U.Color("note", "skill " .. step.at),
        tooltip = { kind = "item", id = step.recipeItem },
      }
      if recipe and not known then
        for _, s in ipairs(recipe.sources or {}) do
          if s.type == "vendor" and (showAll or U.FactionOK(s.faction)) then
            lines[#lines + 1] = W.NPCLine(s.npc, s.zone, {
              indent = 2, faction = s.faction, cost = s.cost,
              suffix = s.note and U.Color("note", " - " .. s.note) or nil,
            })
          elseif s.type == "other" and s.note then
            lines[#lines + 1] = { indent = 2, text = U.Color("note", s.note) }
          end
        end
      end
    end
  end

  -- Profession quests (e.g. specializations)
  if #prof.quests > 0 then
    lines[#lines + 1] = { spacer = 6 }
    lines[#lines + 1] = { header = true, text = "Quests" }
    for _, q in ipairs(prof.quests) do
      if showAll or U.FactionOK(q.faction) then
        local done = q.id and C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted
          and C_QuestLog.IsQuestFlaggedCompleted(q.id)
        lines[#lines + 1] = {
          icon = "Interface\\GossipFrame\\AvailableQuestIcon",
          text = done and U.Color("done", q.name) or q.name,
          right = done and U.Color("ok", "Done")
            or U.Color("note", (q.reqSkill and ("skill " .. q.reqSkill .. " ") or "") .. (q.reqLevel and ("lvl " .. q.reqLevel) or "")),
        }
        if not done and q.npc then
          lines[#lines + 1] = W.NPCLine(q.npc, q.zone, { indent = 2, faction = q.faction, prefix = U.Color("note", "From ") })
        end
        if not done and q.note then
          lines[#lines + 1] = { indent = 2, wrap = true, text = U.Color("note", q.note) }
        end
      end
    end
  end

  W.SetLines(self.list, lines)
end

ns.UI:RegisterTab("training", "Training", Tab)
