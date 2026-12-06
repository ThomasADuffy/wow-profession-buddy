-- Reads the player's profession skill levels and learned recipes.
local _, ns = ...

local P = {}
ns.Professions = P

-- [skillLine or name] = { name, skill, maxSkill, skillLine }
P.player = {}

local function record(name, skill, maxSkill, skillLine, icon)
  if not name then return end
  local entry = { name = name, skill = skill or 0, maxSkill = maxSkill or 0, skillLine = skillLine, icon = icon }
  P.player[name] = entry
  if skillLine then P.player[skillLine] = entry end
end

function P:Scan()
  wipe(self.player)

  -- Mainline API (WoW Forever runs the Mainline client).
  if GetProfessions and GetProfessionInfo then
    local a, b, c, d, e = GetProfessions()
    for _, index in ipairs({ a or false, b or false, c or false, d or false, e or false }) do
      if index then
        local name, icon, rank, maxRank, _, _, skillLine = GetProfessionInfo(index)
        record(name, rank, maxRank, skillLine, icon)
      end
    end
  end

  -- Classic-style skill list fallback (also catches First Aid if it is listed there).
  if GetNumSkillLines and GetSkillLineInfo then
    for i = 1, GetNumSkillLines() do
      local name, isHeader, _, rank, _, _, maxRank = GetSkillLineInfo(i)
      if name and not isHeader and not self.player[name] then
        record(name, rank, maxRank, nil)
      end
    end
  end
end

-- Returns the player's state for a profession data table.
function P:Get(prof)
  local e = self.player[prof.skillLine] or self.player[prof.name]
  if e then return e.skill, e.maxSkill, true end
  return 0, 0, false
end

-- Record learned recipes from the currently open trade skill window.
function P:ScanKnownRecipes()
  if not (C_TradeSkillUI and C_TradeSkillUI.GetAllRecipeIDs and C_TradeSkillUI.GetRecipeInfo) then return end
  local ok, ids = pcall(C_TradeSkillUI.GetAllRecipeIDs)
  if not ok or type(ids) ~= "table" then return end
  for _, id in ipairs(ids) do
    local okInfo, info = pcall(C_TradeSkillUI.GetRecipeInfo, id)
    if okInfo and type(info) == "table" and info.learned then
      ns.char.known[id] = true
    end
  end
end

function P:IsRecipeKnown(spellID)
  if not spellID then return false end
  if ns.char and ns.char.known[spellID] then return true end
  if IsPlayerSpell then
    local ok, known = pcall(IsPlayerSpell, spellID)
    if ok and known then return true end
  end
  return false
end
