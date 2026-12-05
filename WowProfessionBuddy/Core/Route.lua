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

local function rankMax(prof, rankName)
  for _, r in ipairs(prof.ranks) do
    if r.name == rankName then return r.max end
  end
  return 0
end

-- Returns:
--   rows: list of { step, status = "done"|"current"|"available"|"todo", remaining = n }
--   shopping: list of { id, name, need, have, vendor } for all remaining crafts (sorted)
function R.Evaluate(prof, skill, maxSkill)
  U = U or ns.Util
  local rows = {}
  local currentFound = false
  local need, order = {}, {}

  for _, step in ipairs(prof.steps) do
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
      if rem > 0 and recipe and not step.optional then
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

    elseif step.type == "train" then
      if maxSkill >= rankMax(prof, step.rank) then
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

  local shopping = {}
  for _, id in ipairs(order) do
    local e = need[id]
    e.have = U.GetItemCount(id)
    shopping[#shopping + 1] = e
  end
  return rows, shopping
end

-- Trainers usable by the player for a given rank.
function R.TrainersFor(prof, rankName, includeAll)
  U = U or ns.Util
  local list = {}
  for _, t in ipairs(prof.trainers or {}) do
    if t.rank == rankName and (includeAll or U.FactionOK(t.faction)) then
      list[#list + 1] = t
    end
  end
  return list
end
