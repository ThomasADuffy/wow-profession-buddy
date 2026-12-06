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

-- Returns:
--   rows: list of { step, status = "done"|"current"|"available"|"todo", remaining = n }
--   shopping: list of { id, name, need, have, vendor, tool? } for all remaining crafts (tools first)
function R.Evaluate(prof, skill, maxSkill)
  U = U or ns.Util
  local rows = {}
  local currentFound = false
  local need, order = {}, {}

  for _, step in ipairs(prof.steps) do
    if stepVisible(step) then
      local row = { step = step, status = "todo", remaining = 0 }

      if step.type == "craft" then
        local recipe = prof.recipeBySpell[step.spell]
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
        local rank = R.GetRank(prof, step.rank)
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
  if skill < 300 then
    for _, t in ipairs(prof.tools or {}) do
      if U.FactionOK(t.faction) and (not t.from or skill >= t.from - 25) and (not t.to or skill < t.to) then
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
