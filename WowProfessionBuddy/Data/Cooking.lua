-- Cooking 1-300 for WoW Forever.
-- Route based on https://www.wow-professions.com/forever/cooking-leveling-guide and
-- /forever/cooking-trainers (guide content (c) WoW-Professions.com, credited in README).
-- Spell and reagent IDs from the guide's Wowhead links. Cooked item IDs and some recipe item IDs
-- are the classic ones (not linked in the guide) and are marked "-- verify".
local _, ns = ...

local AJ = { "Apprentice", "Journeyman" } -- these trainers teach 1-150

local function R(id, name, n) return { id = id, name = name, n = n } end
local function V(id, name, n) return { id = id, name = name, n = n, vendor = true } end

-- Vendor sources: list of { npc, zone, faction }, all at the same price.
local function sold(cost, list)
  local out = {}
  for _, v in ipairs(list) do
    out[#out + 1] = { type = "vendor", npc = v[1], zone = v[2], faction = v[3], cost = cost }
  end
  return out
end

local HOT_SPICES = V(2692, "Hot Spices", 1)

ns.Data:Register({
  name = "Cooking",
  skillLine = 185,
  icon = "Interface\\Icons\\INV_Misc_Food_15",

  ranks = {
    { name = "Apprentice", min = 1,   max = 75,  reqSkill = 0,   reqLevel = 1, cost = 100 },
    { name = "Journeyman", min = 75,  max = 150, reqSkill = 50,  reqLevel = 1, cost = 500,
      note = "Learn it before 75, or you stop getting skill points (don't AFK-cook past it)." },
    { name = "Expert",     min = 150, max = 225, reqSkill = 125, reqLevel = 1, cost = 10000,
      via = "book", item = 16072, itemName = "Expert Cookbook",
      npcs = {
        { name = "Shandrina", zone = "Ashenvale (Silverwind Refuge / Mystral Lake)", faction = "Alliance" },
        { name = "Wulan", zone = "Desolace (Shadowprey Village)", faction = "Horde" },
      },
      note = "Check the Auction House first; if it's close to 1 gold there, skip the trip." },
    { name = "Artisan",    min = 225, max = 300, reqSkill = 225, reqLevel = 35,
      via = "quest", quest = 6610,
      npcs = { { name = "Dirge Quikcleave", zone = "Tanaris (Gadgetzan)", faction = "Both" } },
      note = "Clamlette Surprise: bring 12 Giant Egg, 10 Zesty Clam Meat and 20 Alterac Swiss. "
        .. "While in Tanaris, buy the Spotted Yellowtail and Nightfin Soup recipes from Gikkix." },
  },

  tools = {
    { id = 4471, name = "Flint and Tinder", vendor = true,
      note = "Used to craft Basic Campfire Kits (with Simple Wood). In Forever the campfire is an item." },
  },

  trainers = {
    { rank = AJ, name = "Zamja", zone = "Orgrimmar (The Drag)", faction = "Horde" },
    { rank = AJ, name = "Aska Mistrunner", zone = "Thunder Bluff", faction = "Horde" },
    { rank = AJ, name = "Eunice Burch", zone = "Undercity (Trade Quarter)", faction = "Horde" },
    { rank = AJ, name = "Cook Torka", zone = "Durotar (Razor Hill)", faction = "Horde" },
    { rank = AJ, name = "Pyall Silentstride", zone = "Mulgore (Bloodhoof Village)", faction = "Horde" },
    { rank = AJ, name = "Gorg", zone = "Riverglades (Rog'mar)", faction = "Horde" },
    { rank = AJ, name = "Mudduk", zone = "Stranglethorn Vale (Grom'gol)", faction = "Horde" },
    { rank = AJ, name = "Duhng", zone = "The Barrens", faction = "Horde" },
    { rank = AJ, name = "William Pickman", zone = "Tirisfal Glades (Brill)", faction = "Horde" },
    { rank = AJ, name = "Nyalah Brightfire", zone = "Zephras Isle (Valanaar)", faction = "Both" },
    { rank = AJ, name = "Zerril Softbreeze", zone = "Zephras Isle (Shen'dar Village)", faction = "Both" },
    { rank = AJ, name = "Alegorn", zone = "Darnassus (Craftsmen's Terrace)", faction = "Alliance" },
    { rank = AJ, name = "Daryl Riknussun", zone = "Ironforge (The Great Forge)", faction = "Alliance" },
    { rank = AJ, name = "Stephen Ryback", zone = "Stormwind City (Old Town)", faction = "Alliance" },
    { rank = AJ, name = "Katherine Lee", zone = "Dalaran (Alterac Mountains)", faction = "Alliance" },
    { rank = AJ, name = "Paige", zone = "Dalaran (Alterac Mountains)", faction = "Alliance" },
    { rank = AJ, name = "Cook Ghilm", zone = "Dun Morogh (Gol'Bolar Quarry)", faction = "Alliance" },
    { rank = AJ, name = "Gremlock Pilsnor", zone = "Dun Morogh (Thunderbrew Distillery)", faction = "Alliance" },
    { rank = AJ, name = "Tomas", zone = "Elwynn Forest (Goldshire inn)", faction = "Alliance" },
    { rank = AJ, name = "Crystal Boughman", zone = "Redridge Mountains (Lakeshire)", faction = "Alliance" },
    { rank = AJ, name = "Zarrin", zone = "Teldrassil (Dolanaar)", faction = "Alliance" },
  },

  npcs = {
    -- Trainers
    ["Zamja"]              = { map = 1454, x = 57.5, y = 53.9 },
    ["Aska Mistrunner"]    = { map = 1456, x = 50.8, y = 52.9 },
    ["Eunice Burch"]       = { map = 1458, x = 62.2, y = 44.6 },
    ["Cook Torka"]         = { map = 1411, x = 51.1, y = 42.5 },
    ["Pyall Silentstride"] = { map = 1412, x = 45.0, y = 61.6 },
    ["Gorg"]               = { map = 2548, x = 58.7, y = 44.6 },
    ["Mudduk"]             = { map = 1434, x = 31.4, y = 28.0 },
    ["Duhng"]              = { map = 1413, x = 55.3, y = 31.8 },
    ["William Pickman"]    = { map = 1420, x = 61.8, y = 51.5 },
    ["Nyalah Brightfire"]  = { map = 2521, x = 60.6, y = 72.7 },
    ["Zerril Softbreeze"]  = { map = 2521, x = 43.9, y = 43.9 },
    ["Alegorn"]            = { map = 1457, x = 48.9, y = 21.2 },
    ["Daryl Riknussun"]    = { map = 1455, x = 60.0, y = 36.7 },
    ["Stephen Ryback"]     = { map = 1453, x = 78.2, y = 53.2 },
    ["Katherine Lee"]      = { map = 1416, x = 12.6, y = 65.8 },
    ["Paige"]              = { map = 1416, x = 20.9, y = 74.6 },
    ["Cook Ghilm"]         = { map = 1426, x = 68.5, y = 54.5 },
    ["Gremlock Pilsnor"]   = { map = 1426, x = 47.6, y = 52.3 },
    ["Tomas"]              = { map = 1429, x = 44.3, y = 66.0 },
    ["Crystal Boughman"]   = { map = 1433, x = 17.7, y = 43.6 },
    ["Zarrin"]             = { map = 1438, x = 57.1, y = 61.2 },
    -- Expert book, Artisan quest
    ["Wulan"]              = { map = 1443, x = 26.1, y = 69.7 },
    ["Shandrina"]          = { map = 1440, x = 49.5, y = 67.1 },
    ["Dirge Quikcleave"]   = { map = 1446, x = 52.6, y = 28.1 },
    -- Recipe vendors
    ["Catherine Leland"]   = { map = 1453, x = 55.0, y = 69.6 },
    ["Sewa Mistrunner"]    = { map = 1456, x = 56.1, y = 46.9 },
    ["Naal Mistrunner"]    = { map = 1456, x = 51.4, y = 52.7 },
    ["Lizbeth Cromwell"]   = { map = 1458, x = 81.2, y = 30.5 },
    ["Ronald Burch"]       = { map = 1458, x = 62.1, y = 43.2 },
    ["Harn Longcast"]      = { map = 1412, x = 46.7, y = 59.2 },
    ["Martine Tramblay"]   = { map = 1420, x = 65.8, y = 59.7 },
    ["Gretta Ganter"]      = { map = 1426, x = 31.6, y = 44.7 },
    ["Tharynn Bouden"]     = { map = 1429, x = 41.9, y = 67.1 },
    ["Khara Deepwater"]    = { map = 1432, x = 39.5, y = 39.3 },
    ["Nyoma"]              = { map = 1438, x = 57.2, y = 61.1 },
    ["Zansoa"]             = { map = 1411, x = 56.1, y = 73.4 },
    ["Tansy Puddlefizz"]   = { map = 1455, x = 47.9, y = 5.6 },
    ["Nessa Shadowsong"]   = { map = 1438, x = 56.3, y = 92.4 },
    ["Kriggon Talsone"]    = { map = 1436, x = 36.2, y = 90.2 },
    ["Killian Sanatha"]    = { map = 1421, x = 33.0, y = 17.7 },
    ["Shankys"]            = { map = 1454, x = 69.8, y = 29.7 },
    ["Heldan Galesong"]    = { map = 1439, x = 37.0, y = 56.3 },
    ["Stuart Fleming"]     = { map = 1437, x = 8.1,  y = 58.2 },
    ["Kilxx"]              = { map = 1413, x = 62.8, y = 38.2 },
    ["Derak Nightfall"]    = { map = 1424, x = 63.0, y = 19.5 },
    ["Lindea Rabonne"]     = { map = 1424, x = 50.1, y = 62.7 },
    ["Keena"]              = { map = 1417, x = 74.0, y = 32.8 },
    ["Hammon Karwn"]       = { map = 1417, x = 46.3, y = 47.4 },
    ["Ogg'marr"]           = { map = 1445, x = 36.7, y = 31.0 },
    ["Helenia Olden"]      = { map = 1445, x = 66.4, y = 51.4 },
    ["Nerrist"]            = { map = 1434, x = 32.7, y = 29.2 },
    ["Kelsey Yance"]       = { map = 1434, x = 28.2, y = 74.4 },
    ["Wik'Tar"]            = { map = 1440, x = 11.7, y = 34.1 },
    ["Gikkix"]             = { map = 1446, x = 66.7, y = 22.1 },
    -- Alterac Swiss vendors (Artisan quest)
    ["Innkeeper Abeqwa"]   = { map = 1441, x = 46.0, y = 51.5 },
    ["Ben Trias"]          = { map = 1453, x = 66.4, y = 73.5 },
  },

  recipes = {
    { spell = 7751, name = "Brilliant Smallfish", item = 6290, skill = 1, recipeItem = 6325, -- verify item
      reagents = { R(6291, "Raw Brilliant Smallfish", 1) },
      sources = sold(40, {
        { "Catherine Leland", "Stormwind City (The Canals)", "Alliance" },
        { "Tharynn Bouden", "Elwynn Forest (Goldshire)", "Alliance" },
        { "Gretta Ganter", "Dun Morogh (Iceflow Lake)", "Alliance" },
        { "Khara Deepwater", "Loch Modan (The Loch)", "Alliance" },
        { "Nyoma", "Teldrassil (Dolanaar)", "Alliance" },
        { "Harn Longcast", "Mulgore (Bloodhoof Village)", "Horde" },
        { "Sewa Mistrunner", "Thunder Bluff", "Horde" },
        { "Martine Tramblay", "Tirisfal Glades", "Horde" },
        { "Lizbeth Cromwell", "Undercity (Magic Quarter)", "Horde" },
      }) },
    { spell = 7752, name = "Slitherskin Mackerel", item = 787, skill = 1, recipeItem = 6326, -- verify item, recipe, cost
      reagents = { R(6303, "Raw Slitherskin Mackerel", 1) },
      sources = sold(40, {
        { "Tansy Puddlefizz", "Ironforge (The Forlorn Cavern)", "Alliance" },
        { "Nessa Shadowsong", "Teldrassil (Rut'theran Village)", "Alliance" },
        { "Kriggon Talsone", "Westfall (Longshore)", "Alliance" },
        { "Zansoa", "Durotar (Sen'jin Village)", "Horde" },
        { "Martine Tramblay", "Tirisfal Glades", "Horde" },
      }) },
    { spell = 7753, name = "Longjaw Mud Snapper", item = 4592, skill = 50, recipeItem = 6328, -- verify item
      reagents = { R(6289, "Raw Longjaw Mud Snapper", 1) },
      sources = sold(400, {
        { "Tharynn Bouden", "Elwynn Forest (Goldshire)", "Alliance" },
        { "Tansy Puddlefizz", "Ironforge (The Forlorn Cavern)", "Alliance" },
        { "Khara Deepwater", "Loch Modan (The Loch)", "Alliance" },
        { "Nyoma", "Teldrassil (Dolanaar)", "Alliance" },
        { "Harn Longcast", "Mulgore (Bloodhoof Village)", "Horde" },
        { "Killian Sanatha", "Silverpine Forest", "Horde" },
        { "Naal Mistrunner", "Thunder Bluff", "Horde" },
        { "Lizbeth Cromwell", "Undercity (Magic Quarter)", "Horde" },
      }) },
    { spell = 7827, name = "Rainbow Fin Albacore", item = 5095, skill = 50, recipeItem = 6368, -- verify item
      reagents = { R(6361, "Raw Rainbow Fin Albacore", 1) },
      sources = sold(400, {
        { "Catherine Leland", "Stormwind City (The Canals)", "Alliance" },
        { "Heldan Galesong", "Darkshore", "Alliance" },
        { "Nessa Shadowsong", "Teldrassil (Rut'theran Village)", "Alliance" },
        { "Kriggon Talsone", "Westfall (Longshore)", "Alliance" },
        { "Stuart Fleming", "Wetlands (Menethil Harbor)", "Alliance" },
        { "Kilxx", "The Barrens (Ratchet)", "Both" },
        { "Zansoa", "Durotar (Sen'jin Village)", "Horde" },
        { "Shankys", "Orgrimmar (Valley of Honor)", "Horde" },
        { "Killian Sanatha", "Silverpine Forest", "Horde" },
        { "Ronald Burch", "Undercity (Trade Quarter)", "Horde" },
      }) },
    { spell = 7755, name = "Bristle Whisker Catfish", item = 4593, skill = 100, recipeItem = 6330, -- verify item
      reagents = { R(6308, "Raw Bristle Whisker Catfish", 1) },
      sources = sold(1200, {
        { "Catherine Leland", "Stormwind City (The Canals)", "Alliance" },
        { "Lindea Rabonne", "Hillsbrad Foothills (Southshore)", "Alliance" },
        { "Kilxx", "The Barrens (Ratchet)", "Both" },
        { "Derak Nightfall", "Hillsbrad Foothills (Tarren Mill)", "Horde" },
        { "Naal Mistrunner", "Thunder Bluff", "Horde" },
        { "Ronald Burch", "Undercity (Trade Quarter)", "Horde" },
      }) },
    { spell = 6500, name = "Goblin Deviled Clams", item = 5527, skill = 125, -- verify item
      reagents = { R(5504, "Tangy Clam Meat", 1), HOT_SPICES },
      sources = { { type = "trainer", rank = "Journeyman" } } },
    { spell = 15855, name = "Roast Raptor", item = 12210, skill = 175, recipeItem = 12228, -- verify item
      reagents = { R(12184, "Raptor Flesh", 1), HOT_SPICES },
      sources = sold(5000, {
        { "Hammon Karwn", "Arathi Highlands (Refuge Pointe)", "Alliance" },
        { "Helenia Olden", "Dustwallow Marsh (Theramore)", "Alliance" },
        { "Keena", "Arathi Highlands (Hammerfall)", "Horde" },
        { "Ogg'marr", "Dustwallow Marsh (Brackenwall Village)", "Horde" },
        { "Nerrist", "Stranglethorn Vale (Grom'gol)", "Horde" },
      }) },
    { spell = 20916, name = "Mithril Headed Trout", item = 8364, skill = 175, recipeItem = 17062, -- verify item, recipe
      reagents = { R(8365, "Raw Mithril Head Trout", 1) },
      sources = sold(nil, {
        { "Tansy Puddlefizz", "Ironforge (The Forlorn Cavern)", "Alliance" },
        { "Heldan Galesong", "Darkshore", "Alliance" },
        { "Lindea Rabonne", "Hillsbrad Foothills (Southshore)", "Alliance" },
        { "Stuart Fleming", "Wetlands (Menethil Harbor)", "Alliance" },
        { "Kelsey Yance", "Stranglethorn Vale (Booty Bay)", "Both" },
        { "Wik'Tar", "Ashenvale (Zoram'gar Outpost)", "Horde" },
        { "Wulan", "Desolace (Shadowprey Village)", "Horde" },
        { "Shankys", "Orgrimmar (Valley of Honor)", "Horde" },
        { "Lizbeth Cromwell", "Undercity (Magic Quarter)", "Horde" },
      }) },
    { spell = 18238, name = "Spotted Yellowtail", item = 6887, skill = 225, recipeItem = 13939, -- verify item
      reagents = { R(4603, "Raw Spotted Yellowtail", 1) },
      sources = sold(nil, { { "Gikkix", "Tanaris (Steamwheedle Port)", "Both" } }) },
    { spell = 18241, name = "Filet of Redgill", item = 13930, skill = 225, recipeItem = 13941, -- verify item (recipe 13941 per guide link)
      reagents = { R(13758, "Raw Redgill", 1) },
      sources = sold(nil, { { "Kelsey Yance", "Stranglethorn Vale (Booty Bay)", "Both" } }) },
    { spell = 18243, name = "Nightfin Soup", item = 13931, skill = 250, recipeItem = 13945, -- verify item
      reagents = { R(13759, "Raw Nightfin Snapper", 1), V(159, "Refreshing Spring Water", 1) },
      sources = sold(nil, { { "Gikkix", "Tanaris (Steamwheedle Port)", "Both" } }) },
  },

  steps = {
    { type = "train", rank = "Apprentice", at = 0, reqLevel = 1, cost = 100,
      note = "You learn the Basic Campfire Kit with Cooking; there is often a fire next to the trainer." },
    { type = "recipe", spell = 7751, recipeItem = 6325, name = "Recipe: Brilliant Smallfish", at = 1 },
    { type = "craft", from = 1, to = 50, count = 55, spell = 7751,
      alt = "Slitherskin Mackerel x55 (if Raw Slitherskin Mackerel is cheaper)." },
    { type = "train", rank = "Journeyman", at = 50, reqLevel = 1, cost = 500 },
    { type = "recipe", spell = 7827, recipeItem = 6368, name = "Recipe: Rainbow Fin Albacore", at = 50, faction = "Alliance" },
    { type = "craft", from = 50, to = 100, count = 55, spell = 7827, faction = "Alliance",
      alt = "Longjaw Mud Snapper x55 (if Raw Longjaw Mud Snapper is cheaper)." },
    { type = "recipe", spell = 7753, recipeItem = 6328, name = "Recipe: Longjaw Mud Snapper", at = 50, faction = "Horde" },
    { type = "craft", from = 50, to = 100, count = 55, spell = 7753, faction = "Horde",
      alt = "Rainbow Fin Albacore x55 (if Raw Rainbow Fin Albacore is cheaper)." },
    { type = "recipe", spell = 7755, recipeItem = 6330, name = "Recipe: Bristle Whisker Catfish", at = 100 },
    { type = "craft", from = 100, to = 150, count = 53, spell = 7755 },
    { type = "train", rank = "Expert", at = 125, reqLevel = 1, cost = 10000 },
    { type = "craft", from = 150, to = 175, count = 28, spell = 6500,
      note = "Learn it from your Cooking trainer. Buy Hot Spices from a vendor, not the Auction House." },
    { type = "recipe", spell = 15855, recipeItem = 12228, name = "Recipe: Roast Raptor", at = 175 },
    { type = "craft", from = 175, to = 225, count = 55, spell = 15855,
      alt = "Mithril Headed Trout x55 (if Raw Mithril Head Trout is cheaper)." },
    { type = "train", rank = "Artisan", at = 225, reqLevel = 35 },
    { type = "recipe", spell = 18238, recipeItem = 13939, name = "Recipe: Spotted Yellowtail", at = 225 },
    { type = "recipe", spell = 18243, recipeItem = 13945, name = "Recipe: Nightfin Soup", at = 225, doneAt = 285 },
    { type = "craft", from = 225, to = 285, count = 72, spell = 18238,
      alt = "Filet of Redgill x72 (recipe from Kelsey Yance in Booty Bay)." },
    { type = "craft", from = 285, to = 300, count = 18, spell = 18243,
      alt = "Fished your own Raw Redgill? Keep making Filet of Redgill instead." },
  },

  quests = {
    { id = 6610, name = "Clamlette Surprise", npc = "Dirge Quikcleave", zone = "Tanaris (Gadgetzan)", faction = "Both",
      reqSkill = 225, reqLevel = 35,
      note = "Hand in 12 Giant Egg, 10 Zesty Clam Meat, 20 Alterac Swiss (Ben Trias in Stormwind, Innkeeper Abeqwa in Freewind Post, or the AH)." },
  },
})
