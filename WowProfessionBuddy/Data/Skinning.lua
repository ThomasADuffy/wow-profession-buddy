-- Skinning 1-300 for WoW Forever.
-- Route based on https://www.wow-professions.com/forever/skinning-leveling-guide and
-- /forever/skinning-trainers (guide content (c) WoW-Professions.com, credited in README).
local _, ns = ...

local ALL = { "Apprentice", "Journeyman", "Expert", "Artisan" } -- city trainers teach 1-300

ns.Data:Register({
  name = "Skinning",
  skillLine = 393,
  icon = "Interface\\Icons\\INV_Misc_Pelt_Wolf_01",
  gathering = true,

  ranks = {
    { name = "Apprentice", min = 1,   max = 75,  reqSkill = 0,   reqLevel = 1, cost = 10 },
    { name = "Journeyman", min = 75,  max = 150, reqSkill = 50,  reqLevel = 1, cost = 500,
      note = "The junior trainers in the starting areas don't teach this." },
    { name = "Expert",     min = 150, max = 225, reqSkill = 125, reqLevel = 1, cost = 5000 },
    { name = "Artisan",    min = 225, max = 300, reqSkill = 200, reqLevel = 1, cost = 50000 },
  },

  tools = {
    { id = 7005, name = "Skinning Knife", vendor = true,
      note = "Must be in your bags to skin (no need to equip). Leatherworking supply and general goods vendors." },
  },

  trainers = {
    -- Junior trainers (only up to 75)
    { rank = "Apprentice", name = "Kagil", zone = "Durotar (Valley of Trials)", faction = "Horde" },
    { rank = "Apprentice", name = "Nawka Wildsong", zone = "Mulgore (Camp Narache)", faction = "Horde" },
    { rank = "Apprentice", name = "Margaret Weaver", zone = "Tirisfal Glades (Deathknell)", faction = "Horde" },
    { rank = "Apprentice", name = "Brighid Stormflayer", zone = "Dun Morogh", faction = "Alliance" },
    { rank = "Apprentice", name = "Riley Peltskinner", zone = "Elwynn Forest (Northshire)", faction = "Alliance" },
    { rank = "Apprentice", name = "Terunne Bearshaper", zone = "Teldrassil (Shadowglen)", faction = "Alliance" },
    -- 1-300 trainers
    { rank = ALL, name = "Thuwd", zone = "Orgrimmar (The Drag)", faction = "Horde" },
    { rank = ALL, name = "Mooranta", zone = "Thunder Bluff", faction = "Horde" },
    { rank = ALL, name = "Killian Hagey", zone = "Undercity (Rogues' Quarter)", faction = "Horde" },
    { rank = ALL, name = "Malux", zone = "Desolace (Shadowprey Village)", faction = "Horde" },
    { rank = ALL, name = "Kulleg Stonehorn", zone = "Feralas (Camp Mojache)", faction = "Horde" },
    { rank = ALL, name = "Yonn Deepcut", zone = "Mulgore (Bloodhoof Village)", faction = "Horde" },
    { rank = ALL, name = "Dranh", zone = "The Barrens (Camp Taurajo)", faction = "Horde" },
    { rank = ALL, name = "Rand Rhobart", zone = "Tirisfal Glades", faction = "Horde" },
    { rank = ALL, name = "Ishlee Breezewhisper", zone = "Zephras Isle (Valanaar)", faction = "Both" },
    { rank = ALL, name = "Mendalass Tattermend", zone = "Zephras Isle (Shen'dar Village)", faction = "Both" },
    { rank = ALL, name = "Eladriel", zone = "Darnassus (Craftsmen's Terrace)", faction = "Alliance" },
    { rank = ALL, name = "Balthus Stoneflayer", zone = "Ironforge (The Great Forge)", faction = "Alliance" },
    { rank = ALL, name = "Maris Granger", zone = "Stormwind City (Old Town)", faction = "Alliance" },
    { rank = ALL, name = "Jayla", zone = "Ashenvale (Silverwind Refuge)", faction = "Alliance" },
    { rank = ALL, name = "Helene Peltskinner", zone = "Elwynn Forest (Goldshire)", faction = "Alliance" },
    { rank = ALL, name = "Wilma Ranthal", zone = "Redridge Mountains", faction = "Alliance" },
    { rank = ALL, name = "Radnaal Maneweaver", zone = "Teldrassil", faction = "Alliance" },
  },

  npcs = {
    ["Kagil"]                = { map = 1411, x = 40.8, y = 67.9 },
    ["Nawka Wildsong"]       = { map = 1412, x = 44.4, y = 76.8 },
    ["Margaret Weaver"]      = { map = 1420, x = 32.6, y = 65.7 },
    ["Brighid Stormflayer"]  = { map = 1426, x = 29.2, y = 67.6 },
    ["Riley Peltskinner"]    = { map = 1429, x = 47.0, y = 40.0 },
    ["Terunne Bearshaper"]   = { map = 1438, x = 59.4, y = 38.7 },
    ["Thuwd"]                = { map = 1454, x = 63.2, y = 45.4 },
    ["Mooranta"]             = { map = 1456, x = 44.5, y = 42.8 },
    ["Killian Hagey"]        = { map = 1458, x = 70.2, y = 59.1 },
    ["Malux"]                = { map = 1443, x = 23.3, y = 69.7 },
    ["Kulleg Stonehorn"]     = { map = 1444, x = 74.5, y = 43.0 },
    ["Yonn Deepcut"]         = { map = 1412, x = 45.0, y = 61.4 },
    ["Dranh"]                = { map = 1413, x = 45.1, y = 59.1 },
    ["Rand Rhobart"]         = { map = 1420, x = 65.5, y = 60.0 },
    ["Ishlee Breezewhisper"] = { map = 2521, x = 59.6, y = 76.0 },
    ["Mendalass Tattermend"] = { map = 2521, x = 43.2, y = 43.4 },
    ["Eladriel"]             = { map = 1457, x = 64.2, y = 22.1 },
    ["Balthus Stoneflayer"]  = { map = 1455, x = 39.7, y = 32.3 },
    ["Maris Granger"]        = { map = 1453, x = 72.1, y = 62.2 },
    ["Jayla"]                = { map = 1440, x = 49.9, y = 67.2 },
    ["Helene Peltskinner"]   = { map = 1429, x = 46.3, y = 62.3 },
    ["Wilma Ranthal"]        = { map = 1433, x = 83.6, y = 71.2 },
    ["Radnaal Maneweaver"]   = { map = 1438, x = 42.1, y = 50.0 },
  },

  steps = {
    { type = "train", rank = "Apprentice", at = 0, reqLevel = 1, cost = 10,
      note = "Zephras Isle starters can get Skinning from the Harvesting Windstones quest reward instead." },
    { type = "note", at = 0, text = "Skinning needs 5x the mob's level (below level 20 it's less). Enchant Gloves - Skinning adds +1 level." },
    { type = "gather", from = 1, to = 75, zone = "Elwynn Forest (Northshire Valley)", level = "mobs 1-2", faction = "Alliance",
      text = "Skin Young Wolves and Timber Wolves. Any starting-zone mob gives points up to 75." },
    { type = "gather", from = 1, to = 75, zone = "Durotar (Valley of Trials)", level = "mobs 1-2", faction = "Horde",
      text = "Skin Mottled Boars. Any starting-zone mob gives points up to 75." },
    { type = "train", rank = "Journeyman", at = 50, reqLevel = 1, cost = 500 },
    { type = "gather", from = 75, to = 130, zone = "Loch Modan", level = "mobs 16-17", faction = "Alliance",
      text = "Skin Elder Mountain Boars and Black Bear Patriarchs; pull Loch Crocolisks along the shore." },
    { type = "gather", from = 130, to = 150, zone = "Wetlands (Whelgar's Excavation Site)", level = "mobs 25-27", faction = "Alliance",
      text = "Skin Mottled Scytheclaws and Mottled Razormaws." },
    { type = "gather", from = 75, to = 150, zone = "The Barrens (raptor camp west of Northwatch Hold)", level = "mobs 16-18", faction = "Horde",
      text = "Skin Sunscale Scytheclaws, Zhevra Chargers and Ornery Plainstriders. Level 18s from 80." },
    { type = "train", rank = "Expert", at = 125, reqLevel = 1, cost = 5000 },
    { type = "gather", from = 150, to = 160, zone = "Hillsbrad Foothills (outside the yeti cave)", level = "mobs 22-24",
      text = "Skin Vicious Gray Bears and Starving Mountain Lions until you can skin the yetis.",
      alt = "Duskwood (Roland's Doom, Rotting Orchard) Nightbane worgen, or Thousand Needles Highperch wyverns, 150-225." },
    { type = "gather", from = 160, to = 225, zone = "Hillsbrad Foothills (Foothill Caverns)", level = "mobs 30-32",
      text = "Skin Cave Yetis and Ferocious Yetis; they respawn fast enough to stay inside." },
    { type = "train", rank = "Artisan", at = 200, reqLevel = 1, cost = 50000 },
    { type = "gather", from = 225, to = 250, zone = "Feralas (Feral Scar Vale)", level = "mobs 43-47",
      text = "Skin the Feral Scar yetis in the cave; Hulking ones from 230. Frayfeather hippogryphs south of the cave while it respawns." },
    { type = "gather", from = 250, to = 280, zone = "Un'Goro Crater (east)", level = "mobs 48-51",
      text = "Skin Ravasaurs, Ravasaur Runners and Hunters; Venomhide Ravasaurs from 255." },
    { type = "gather", from = 280, to = 300, zone = "Un'Goro Crater (northwest)", level = "mobs 52-55",
      text = "Skin Elder Diemetradons and Frenzied Pterrordax." },
  },

  quests = {
    { id = 95508, name = "Unwelcome Guests", zone = "The Barrens", faction = "Horde",
      note = "Optional: pick the Keen Skinning Knife (+3 Skinning) as the reward." },
  },
})
