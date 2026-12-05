-- Profession data registry. Each Data/<Profession>.lua calls ns.Data:Register{...}.
--
-- Profession table shape:
--   name, skillLine, icon
--   ranks    = { { name, min, max, reqSkill, reqLevel, cost (copper) }, ... }
--   trainers = { { rank, name, zone, faction = "Horde"|"Alliance"|"Both", npc?, mapID?, x?, y? }, ... }
--   recipes  = { { spell, name, item?, yields?, skill, recipeItem?, reagents = { {id, name, n, vendor?, crafted?} },
--                  sources = { {type = "trainer"|"vendor"|"drop"|"quest"|"other", rank?, npc?, zone?, cost?, faction?, note?} } }, ... }
--   steps    = ordered route, each one of:
--                { type = "train",  rank, at, reqLevel, cost }
--                { type = "recipe", spell?, recipeItem, name, at, doneAt?, optional? }
--                { type = "craft",  from, to, count, spell, once?, optional?, note?, alt? }
--                { type = "note",   at, text }
--   quests   = { { id, name, note?, npc?, zone?, faction?, reqSkill?, reqLevel?, chain? }, ... }
local _, ns = ...

local D = { professions = {}, order = {} }
ns.Data = D

function D:Register(prof)
  prof.recipeBySpell = {}
  for _, r in ipairs(prof.recipes or {}) do
    r.profession = prof
    if r.spell then prof.recipeBySpell[r.spell] = r end
  end
  prof.trainers = prof.trainers or {}
  prof.quests = prof.quests or {}
  self.professions[prof.skillLine] = prof
  self.order[#self.order + 1] = prof.skillLine
end

function D:Get(skillLine)
  return self.professions[skillLine]
end

function D:All()
  local list = {}
  for _, id in ipairs(self.order) do list[#list + 1] = self.professions[id] end
  return list
end

-- Iterate every recipe across all professions.
function D:AllRecipes()
  local list = {}
  for _, prof in ipairs(self:All()) do
    for _, r in ipairs(prof.recipes) do list[#list + 1] = r end
  end
  return list
end
