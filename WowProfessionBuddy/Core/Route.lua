-- Evaluates a profession's leveling route against the player's current skill.
local _, ns = ...

local R = {}
ns.Route = R

local U -- set lazily (Util loads before us, but keep access local)

-- Number of crafts still needed for a craft step at the given skill.
function R.RemainingCrafts(step, skill)
  if skill >= step.to then return 0 end
  if step.once then return step.count end
  local start = math.max(skill, step.from)
  local span = step.to - step.from
  if span <= 0 then return step.count end
  return math.ceil(step.count * (step.to - start) / span)
end

function R.GetRank(prof, rankName)
  for _, r in ipairs(prof.ranks) do
    if r.name == rankName then return r end
  end
end

-- Is a rank's quest (number, or { Alliance = id, Horde = id }) completed?
function R.RankQuestDone(rank)
  local q = rank and rank.quest
  if type(q) == "table" then q = q[ns.Util.PlayerFaction()] end
  return q and C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted and C_QuestLog.IsQuestFlaggedCompleted(q) or false
end

-- Steps can be limited to one faction (e.g. different skinning spots).
local function stepVisible(step)
  return U.FactionOK(step.faction) or ns.db.showOtherFaction
end

-- The profession a step belongs to (combined routes mix professions via step.prof = skillLine).
function R.StepProf(prof, step)
  return (step.prof and ns.Data:Get(step.prof)) or prof
end

-- Returns:
--   rows: list of { step, prof, status = "done"|"current"|"available"|"todo", remaining = n }
--   shopping: list of { id, name, need, have, vendor, tool? } for all remaining crafts (tools first)
-- `route` defaults to the player's chosen route for this profession.
function R.Evaluate(prof, skill, maxSkill, route)
  U = U or ns.Util
  route = route or ns.Data:ActiveRoute(prof)
  local rows = {}
  local currentFound = false
  local need, order = {}, {}
  local ownSkill, ownMax = skill, maxSkill

  for _, step in ipairs(route.steps) do
    if stepVisible(step) then
      local sp = R.StepProf(prof, step)
      if sp == prof then
        skill, maxSkill = ownSkill, ownMax
      else
        skill, maxSkill = ns.Professions:Get(sp)
      end
      local row = { step = step, prof = sp, status = "todo", remaining = 0 }

      if step.type == "craft" then
        local recipe = sp.recipeBySpell[step.spell]
        local rem = R.RemainingCrafts(step, skill)
        if step.once and recipe and recipe.item and U.GetItemCount(recipe.item) > 0 then
          rem = 0
        end
        row.remaining = rem
        if rem == 0 then
          row.status = "done"
        elseif not currentFound and not step.optional then
          row.status = "current"
          currentFound = true
        end
        if rem > 0 and recipe and not step.optional and U.FactionOK(step.faction) then
          for _, r in ipairs(recipe.reagents or {}) do
            if not r.crafted then
              if not need[r.id] then
                need[r.id] = { id = r.id, name = r.name, need = 0, vendor = r.vendor }
                order[#order + 1] = r.id
              end
              need[r.id].need = need[r.id].need + r.n * rem
            end
          end
        end

      elseif step.type == "gather" then
        if skill >= step.to then
          row.status = "done"
        elseif not currentFound and U.FactionOK(step.faction) and not step.optional then
          row.status = "current"
          currentFound = true
        end

      elseif step.type == "train" then
        local rank = R.GetRank(sp, step.rank)
        if (rank and maxSkill >= rank.max) or R.RankQuestDone(rank) then
          row.status = "done"
        elseif skill >= step.at and U.PlayerLevel() >= (step.reqLevel or 0) then
          row.status = "available"
        end

      elseif step.type == "recipe" then
        local known = ns.Professions:IsRecipeKnown(step.spell)
        if known or skill > (step.doneAt or step.at) then
          row.status = "done"
        elseif skill >= (step.at - 10) then
          row.status = "available"
        end

      elseif step.type == "note" then
        row.status = (skill >= (step.at or 0)) and "done" or "todo"
      end

      rows[#rows + 1] = row
    end
  end

  local shopping = {}
  for _, t in ipairs(route.tools or prof.tools or {}) do
    local tskill = ownSkill
    if t.prof and t.prof ~= prof.skillLine then tskill = ns.Professions:Get(R.StepProf(prof, t)) end
    if tskill < 300 then
      if U.FactionOK(t.faction) and (not t.from or tskill >= t.from - 25) and (not t.to or tskill < t.to) then
        shopping[#shopping + 1] = { id = t.id, name = t.name, need = t.n or 1, have = U.GetItemCount(t.id),
          vendor = t.vendor, crafted = t.crafted, tool = true, note = t.note }
      end
    end
  end
  for _, id in ipairs(order) do
    local e = need[id]
    e.have = U.GetItemCount(id)
    shopping[#shopping + 1] = e
  end
  return rows, shopping
end

-- Where to learn a rank: the rank's own NPCs (book vendors, quest givers) if it has them,
-- otherwise the profession trainers for that rank.
function R.TrainersFor(prof, rankName, includeAll)
  U = U or ns.Util
  local list = {}
  local rank = R.GetRank(prof, rankName)
  local source = (rank and rank.npcs) or prof.trainers or {}
  local function teaches(t)
    if rank and rank.npcs then return true end
    if type(t.rank) == "table" then
      for _, r in ipairs(t.rank) do if r == rankName then return true end end
      return false
    end
    return t.rank == rankName
  end
  for _, t in ipairs(source) do
    if teaches(t) and (includeAll or U.FactionOK(t.faction)) then
      list[#list + 1] = t
    end
  end
  return list
end
