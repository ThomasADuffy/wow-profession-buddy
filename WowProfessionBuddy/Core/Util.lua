-- Small helpers that paper over API differences between clients.
local _, ns = ...

local U = {}
ns.Util = U

U.COLOR = {
  done = "|cff808080",
  current = "|cffffd100",
  ok = "|cff20ff20",
  bad = "|cffff4040",
  note = "|cffa0a0a0",
  white = "|cffffffff",
  blue = "|cff66bbff",
  orange = "|cffff8040",
}

function U.Color(key, text)
  return (U.COLOR[key] or "") .. tostring(text) .. "|r"
end

function U.GetItemCount(itemID)
  if not itemID then return 0 end
  if C_Item and C_Item.GetItemCount then
    return C_Item.GetItemCount(itemID, true) or 0
  elseif GetItemCount then
    return GetItemCount(itemID, true) or 0
  end
  return 0
end

function U.GetItemIcon(itemID)
  if not itemID then return nil end
  if C_Item and C_Item.GetItemIconByID then
    return C_Item.GetItemIconByID(itemID)
  elseif GetItemIcon then
    return GetItemIcon(itemID)
  end
end

function U.GetSpellIcon(spellID)
  if not spellID then return nil end
  if C_Spell and C_Spell.GetSpellTexture then
    return C_Spell.GetSpellTexture(spellID)
  elseif GetSpellTexture then
    return GetSpellTexture(spellID)
  end
end

function U.Money(copper)
  if not copper then return "?" end
  if GetCoinTextureString then
    return GetCoinTextureString(copper)
  end
  local g, s, c = floor(copper / 10000), floor(copper / 100) % 100, copper % 100
  local out = {}
  if g > 0 then out[#out + 1] = g .. "g" end
  if s > 0 then out[#out + 1] = s .. "s" end
  if c > 0 or #out == 0 then out[#out + 1] = c .. "c" end
  return table.concat(out, " ")
end

function U.PlayerFaction()
  return (UnitFactionGroup("player")) or "Neutral"
end

-- Is a source/trainer usable by the player's faction?
function U.FactionOK(faction)
  return faction == nil or faction == "Both" or faction == U.PlayerFaction()
end

function U.PlayerLevel()
  return UnitLevel("player") or 1
end
