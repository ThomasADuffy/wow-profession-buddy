-- Profession data registry. Each Data/<Profession>.lua calls ns.Data:Register{...}.
--
-- Profession table shape:
--   name, skillLine, icon
--   gathering = true for Skinning/Fishing/etc. (route made of "gather" steps, no recipes)
--   class    = "ROGUE" etc. for class-only skills (also set it on the catalog entry)
--   ranks    = { { name, min, max, reqSkill, reqLevel, cost (copper)?,
--                  via = "book"|"quest"? (default: trainer), item = book itemID?, itemName?,
--                  quest = questID or { Alliance = id, Horde = id }?, note?,
--                  npcs = { {name, zone, faction} }? (book vendors / quest givers instead of trainers) }, ... }
--   tools    = { { id, name, n?, vendor?, crafted?, from?, to?, note? }, ... }   shown at the top of the shopping list
--   trainers = { { rank, name, zone, faction = "Horde"|"Alliance"|"Both" }, ... }
--   npcs     = { ["NPC name"] = { map = uiMapID, x = 0-100, y = 0-100 }, ... }
--              Locations for trainers, vendors and quest givers, looked up by name
--              (shared across professions through ns.Data:Location).
--   recipes  = { { spell, name, item?, yields?, skill, recipeItem?, reagents = { {id, name, n, vendor?, crafted?} },
--                  sources = { {type = "trainer"|"vendor"|"drop"|"quest"|"other", rank?, npc?, zone?, cost?, faction?, note?} } }, ... }
--   steps    = ordered route, each one of:
--                { type = "train",  rank, at, reqLevel, cost }
--                { type = "recipe", spell?, recipeItem, name, at, doneAt?, optional? }
--                { type = "craft",  from, to, count, spell, once?, optional?, note?, alt? }
--                { type = "gather", from, to, zone, text, level?, note?, alt? }
--                { type = "note",   at, text }
--              Any step may have faction = "Alliance"|"Horde" to show it only to that faction.
--   quests   = { { id, name, note?, npc?, zone?, faction?, reqSkill?, reqLevel?, chain? }, ... }
local _, ns = ...

local D = { professions = {}, order = {}, npcs = {} }
ns.Data = D

-- Every profession the addon knows about, in display order. A guide may not exist yet for all of
-- them; the window still lists them so the player sees their own professions.
D.catalog = {
  { skillLine = 171, name = "Alchemy",        icon = "Interface\\Icons\\Trade_Alchemy" },
  { skillLine = 164, name = "Blacksmithing",  icon = "Interface\\Icons\\Trade_BlackSmithing" },
  { skillLine = 333, name = "Enchanting",     icon = "Interface\\Icons\\Trade_Engraving" },
  { skillLine = 202, name = "Engineering",    icon = "Interface\\Icons\\Trade_Engineering" },
  { skillLine = 165, name = "Leatherworking", icon = "Interface\\Icons\\Trade_LeatherWorking" },
  { skillLine = 197, name = "Tailoring",      icon = "Interface\\Icons\\Trade_Tailoring" },
  { skillLine = 186, name = "Mining",         icon = "Interface\\Icons\\Trade_Mining" },
  { skillLine = 182, name = "Herbalism",      icon = "Interface\\Icons\\Trade_Herbalism" },
  { skillLine = 393, name = "Skinning",       icon = "Interface\\Icons\\INV_Misc_Pelt_Wolf_01" },
  { skillLine = 129, name = "First Aid",      icon = "Interface\\Icons\\Spell_Holy_SealOfSacrifice" },
  { skillLine = 185, name = "Cooking",        icon = "Interface\\Icons\\INV_Misc_Food_15" },
  { skillLine = 356, name = "Fishing",        icon = "Interface\\Icons\\Trade_Fishing" },
  { skillLine = 633, name = "Lockpicking",    icon = "Interface\\Icons\\Spell_Nature_MoonKey", class = "ROGUE" }, -- verify id/icon
}

-- Is a catalog entry available to the player's class? (Lockpicking is Rogue-only.)
function D:ClassOK(entry)
  if not entry or not entry.class then return true end
  local _, classFile = UnitClass("player")
  return classFile == entry.class
end

function D:Register(prof)
  prof.recipeBySpell = {}
  for _, r in ipairs(prof.recipes or {}) do
    r.profession = prof
    if r.spell then prof.recipeBySpell[r.spell] = r end
  end
  prof.trainers = prof.trainers or {}
  prof.quests = prof.quests or {}
  prof.recipes = prof.recipes or {}
  prof.steps = prof.steps or {}
  for name, loc in pairs(prof.npcs or {}) do
    self.npcs[name] = loc
  end
  self.professions[prof.skillLine] = prof
  self.order[#self.order + 1] = prof.skillLine
end

function D:Get(skillLine)
  return self.professions[skillLine]
end

-- Professions with guide data, in registration order.
function D:All()
  local list = {}
  for _, id in ipairs(self.order) do list[#list + 1] = self.professions[id] end
  return list
end

-- Catalog entry for a skill line (works even when no guide data exists).
function D:CatalogEntry(skillLine)
  for _, c in ipairs(self.catalog) do
    if c.skillLine == skillLine then return c end
  end
end

-- Alternative leveling routes. A profession's own `steps` is always the "standard" route; other
-- routes (e.g. leveling Fishing and Cooking together) are added with AddRoute and may span several
-- professions: each of their steps can carry prof = <skillLine> to say whose skill, recipes and
-- ranks it uses (default: the profession the route is shown under).
--   route = { key, name, desc?, steps, tools? }
function D:AddRoute(skillLine, route)
  local prof = self.professions[skillLine]
  if not prof then return end
  prof.routes = prof.routes or {}
  prof.routes[#prof.routes + 1] = route
end

-- All routes for a profession, the standard one first.
function D:Routes(prof)
  prof.standardRoute = prof.standardRoute or { key = "standard", name = "Standard route", steps = prof.steps }
  local list = { prof.standardRoute }
  for _, r in ipairs(prof.routes or {}) do list[#list + 1] = r end
  return list
end

-- The route the player picked for this profession (saved per character).
function D:ActiveRoute(prof)
  local routes = self:Routes(prof)
  local key = ns.char and ns.char.routes and ns.char.routes[prof.skillLine]
  for _, r in ipairs(routes) do
    if r.key == key then return r end
  end
  return routes[1]
end

function D:SetActiveRoute(prof, key)
  ns.char.routes = ns.char.routes or {}
  ns.char.routes[prof.skillLine] = key
end

-- Map location of an NPC by name, or nil.
function D:Location(npcName)
  return npcName and self.npcs[npcName]
end

-- Iterate every recipe across all professions.
function D:AllRecipes()
  local list = {}
  for _, prof in ipairs(self:All()) do
    for _, r in ipairs(prof.recipes) do list[#list + 1] = r end
  end
  return list
end
