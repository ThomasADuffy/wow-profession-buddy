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
  gold = "|cffffd100",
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

-- Money with coin icons: 51000 -> "5 [gold] 10 [silver]". Built by hand so it doesn't depend on
-- GetCoinTextureString, which has moved between API versions.
local COIN = {
  gold = "|TInterface\\MoneyFrame\\UI-GoldIcon:0:0:2:0|t",
  silver = "|TInterface\\MoneyFrame\\UI-SilverIcon:0:0:2:0|t",
  copper = "|TInterface\\MoneyFrame\\UI-CopperIcon:0:0:2:0|t",
}

function U.Money(copper)
  if not copper then return "?" end
  copper = math.floor(copper)
  local g, s, c = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
  local out = {}
  if g > 0 then out[#out + 1] = g .. COIN.gold end
  if s > 0 then out[#out + 1] = s .. COIN.silver end
  if c > 0 or #out == 0 then out[#out + 1] = c .. COIN.copper end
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

-- Locations and map pins ------------------------------------------------------------
-- loc = { map = uiMapID, x = 0-100, y = 0-100 } (from ns.Data:Location(npcName))

function U.CoordText(loc)
  if not (loc and loc.x and loc.y) then return nil end
  return string.format("%.1f, %.1f", loc.x, loc.y)
end

function U.MapName(mapID)
  if mapID and C_Map and C_Map.GetMapInfo then
    local info = C_Map.GetMapInfo(mapID)
    if info and info.name then return info.name end
  end
end

-- Puts a pin on the map for an NPC. Uses TomTom when installed (and enabled in settings),
-- and always sets Blizzard's own map pin (super-tracked, so it shows on screen).
function U.SetWaypoint(loc, title)
  if not (loc and loc.map and loc.x and loc.y) then
    ns:Print("No coordinates known for " .. tostring(title) .. ".")
    return
  end
  local x, y = loc.x / 100, loc.y / 100
  local placed = false

  if ns.db.useTomTom and TomTom and TomTom.AddWaypoint then
    local ok = pcall(TomTom.AddWaypoint, TomTom, loc.map, x, y, { title = title, from = ns.title })
    placed = placed or ok
  end

  if C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates then
    local canSet = not C_Map.CanSetUserWaypointOnMap or C_Map.CanSetUserWaypointOnMap(loc.map)
    if canSet then
      local ok = pcall(C_Map.SetUserWaypoint, UiMapPoint.CreateFromCoordinates(loc.map, x, y))
      if ok then
        placed = true
        if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
          C_SuperTrack.SetSuperTrackedUserWaypoint(true)
        end
      end
    end
  end

  local where = (U.MapName(loc.map) or ("map " .. loc.map)) .. " " .. U.CoordText(loc)
  if placed then
    ns:Print("Map pin set: " .. tostring(title) .. " - " .. where)
  else
    ns:Print(tostring(title) .. " is at " .. where .. " (couldn't place a pin on this map).")
  end
end

-- Line helpers: right-hand text and click handler for an NPC with a known location.
function U.LocationRight(zone, loc)
  local coords = U.CoordText(loc)
  if coords then
    return U.Color("note", zone .. "  ") .. U.Color("blue", coords)
  end
  return U.Color("note", zone)
end

-- Textures -------------------------------------------------------------------------------
-- Uses the first atlas from `atlases` that exists on this client; otherwise a flat colour.
function U.SetAtlasOrColor(tex, atlases, r, g, b, a)
  if C_Texture and C_Texture.GetAtlasInfo then
    for _, name in ipairs(atlases or {}) do
      if C_Texture.GetAtlasInfo(name) then
        tex:SetAtlas(name)
        return true
      end
    end
  end
  tex:SetColorTexture(r or 0, g or 0, b or 0, a or 1)
  return false
end
