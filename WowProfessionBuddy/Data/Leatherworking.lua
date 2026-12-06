-- Leatherworking 1-300 for WoW Forever.
-- Route based on https://www.wow-professions.com/forever/leatherworking-leveling-guide,
-- /forever/leatherworking-trainers and the Tribal/Elemental/Dragonscale pages
-- (guide content (c) WoW-Professions.com, credited in README).
-- Spell and reagent IDs from the guide's Wowhead links. Crafted item IDs are the classic ones
-- (not linked in the guide) and are marked "-- verify".
local _, ns = ...

local LIGHT, MEDIUM, HEAVY, THICK, RUGGED = 2318, 2319, 4234, 4304, 8170
local COARSE, FINE, SILKEN, RUNE_THREAD = 2320, 2321, 4291, 14341
local SALT = 4289

local function R(id, name, n) return { id = id, name = name, n = n } end
local function V(id, name, n) return { id = id, name = name, n = n, vendor = true } end
local function C(id, name, n) return { id = id, name = name, n = n, crafted = true } end
local function T(rank) return { { type = "trainer", rank = rank } } end

ns.Data:Register({
  name = "Leatherworking",
  skillLine = 165,
  icon = "Interface\\Icons\\Trade_LeatherWorking",

  ranks = {
    { name = "Apprentice", min = 1,   max = 75,  reqSkill = 0,   reqLevel = 1,  cost = 10 },
    { name = "Journeyman", min = 75,  max = 150, reqSkill = 50,  reqLevel = 10, cost = 500 },
    { name = "Expert",     min = 150, max = 225, reqSkill = 125, reqLevel = 20, cost = 5000,
      note = "Only the Expert trainers (Thunder Bluff, Darnassus, Shen'dralas) teach the 150+ recipes." },
    { name = "Artisan",    min = 225, max = 300, reqSkill = 200, reqLevel = 35, cost = 50000,
      note = "Only the Artisan trainers teach Nightscape Pants and the later recipes." },
  },

  trainers = {
    -- Apprentice (starting trainers only teach recipes up to 50)
    { rank = "Apprentice", name = "Kamari", zone = "Orgrimmar (The Drag)", faction = "Horde" },
    { rank = "Apprentice", name = "Mak", zone = "Thunder Bluff", faction = "Horde" },
    { rank = "Apprentice", name = "Dan Golthas", zone = "Undercity (Rogues' Quarter)", faction = "Horde" },
    { rank = "Apprentice", name = "Chaw Stronghide", zone = "Mulgore (Bloodhoof Village)", faction = "Horde" },
    { rank = "Apprentice", name = "Shelene Rhobart", zone = "Tirisfal Glades (southeast of Brill)", faction = "Horde" },
    { rank = "Apprentice", name = "Waldor", zone = "The Barrens (Wailing Caverns)", faction = "Both" },
    { rank = "Apprentice", name = "Indari Sunseam", zone = "Zephras Isle (Shen'dar Village)", faction = "Both" },
    { rank = "Apprentice", name = "Darianna", zone = "Darnassus", faction = "Alliance" },
    { rank = "Apprentice", name = "Gretta Finespindle", zone = "Ironforge (The Great Forge)", faction = "Alliance" },
    { rank = "Apprentice", name = "Randal Worth", zone = "Stormwind City (Old Town)", faction = "Alliance" },
    { rank = "Apprentice", name = "Adele Fielder", zone = "Elwynn Forest (by Crystal Lake)", faction = "Alliance" },
    { rank = "Apprentice", name = "Nadyia Maneweaver", zone = "Teldrassil", faction = "Alliance" },
    { rank = { "Apprentice", "Journeyman" }, name = "Emerii Tallgust", zone = "Zephras Isle (Valanaar)", faction = "Both" },
    { rank = { "Apprentice", "Journeyman", "Expert" }, name = "Jarael", zone = "Shen'dralas", faction = "Both" },
    -- Journeyman
    { rank = "Journeyman", name = "Karolek", zone = "Orgrimmar (The Drag)", faction = "Horde" },
    { rank = "Journeyman", name = "Tarn", zone = "Thunder Bluff", faction = "Horde" },
    { rank = "Journeyman", name = "Arthur Moore", zone = "Undercity (Rogues' Quarter)", faction = "Horde" },
    { rank = "Journeyman", name = "Brawn", zone = "Stranglethorn Vale (Grom'gol)", faction = "Horde" },
    { rank = "Journeyman", name = "Krulmoo Fullmoon", zone = "The Barrens (Camp Taurajo)", faction = "Horde" },
    { rank = "Journeyman", name = "Faldron", zone = "Darnassus", faction = "Alliance" },
    { rank = "Journeyman", name = "Fimble Finespindle", zone = "Ironforge", faction = "Alliance" },
    { rank = "Journeyman", name = "Simon Tanner", zone = "Stormwind City (Old Town)", faction = "Alliance" },
    { rank = "Journeyman", name = "Aayndia Floralwind", zone = "Ashenvale (Astranaar)", faction = "Alliance" },
    -- Expert
    { rank = "Expert", name = "Una", zone = "Thunder Bluff", faction = "Horde" },
    { rank = "Expert", name = "Telonis", zone = "Darnassus", faction = "Alliance" },
    -- Artisan
    { rank = "Artisan", name = "Hahrana Ironhide", zone = "Feralas (Camp Mojache)", faction = "Horde" },
    { rank = "Artisan", name = "Drakk Stonehand", zone = "The Hinterlands (Aerie Peak)", faction = "Alliance" },
  },

  npcs = {
    ["Kamari"]               = { map = 1454, x = 63.2, y = 44.6 },
    ["Mak"]                  = { map = 1456, x = 42.2, y = 43.3 },
    ["Dan Golthas"]          = { map = 1458, x = 70.8, y = 58.6 },
    ["Chaw Stronghide"]      = { map = 1412, x = 45.0, y = 61.5 },
    ["Jarael"]               = { map = 2652, x = 42.6, y = 78.1 },
    ["Waldor"]               = { map = 1413, x = 46.0, y = 35.9 },
    ["Shelene Rhobart"]      = { map = 1420, x = 65.4, y = 60.1 },
    ["Emerii Tallgust"]      = { map = 2521, x = 63.8, y = 80.6 },
    ["Indari Sunseam"]       = { map = 2521, x = 44.7, y = 44.5 },
    ["Darianna"]             = { map = 1457, x = 64.5, y = 21.0 },
    ["Gretta Finespindle"]   = { map = 1455, x = 39.0, y = 32.7 },
    ["Randal Worth"]         = { map = 1453, x = 72.2, y = 62.8 },
    ["Adele Fielder"]        = { map = 1429, x = 46.4, y = 62.1 },
    ["Nadyia Maneweaver"]    = { map = 1438, x = 41.8, y = 49.5 },
    ["Karolek"]              = { map = 1454, x = 62.8, y = 44.3 },
    ["Tarn"]                 = { map = 1456, x = 42.1, y = 43.0 },
    ["Arthur Moore"]         = { map = 1458, x = 70.2, y = 57.6 },
    ["Brawn"]                = { map = 1434, x = 31.8, y = 28.9 },
    ["Krulmoo Fullmoon"]     = { map = 1413, x = 44.8, y = 59.4 },
    ["Faldron"]              = { map = 1457, x = 64.9, y = 21.6 },
    ["Fimble Finespindle"]   = { map = 1455, x = 40.2, y = 33.7 },
    ["Simon Tanner"]         = { map = 1453, x = 71.7, y = 62.9 },
    ["Aayndia Floralwind"]   = { map = 1440, x = 36.0, y = 52.1 },
    ["Una"]                  = { map = 1456, x = 41.7, y = 42.6 },
    ["Telonis"]              = { map = 1457, x = 64.4, y = 21.5 },
    ["Hahrana Ironhide"]     = { map = 1444, x = 74.4, y = 43.1 },
    ["Drakk Stonehand"]      = { map = 1425, x = 13.4, y = 43.3 },
    -- Pattern vendors
    ["Jandia"]               = { map = 1441, x = 46.2, y = 51.5 },
    ["Lardan"]               = { map = 1440, x = 34.8, y = 49.8 },
    ["Werg Thickblade"]      = { map = 1420, x = 83.2, y = 69.7 },
    ["Leonard Porter"]       = { map = 1422, x = 43.1, y = 84.3 },
    ["Jase Farlane"]         = { map = 1423, x = 70.8, y = 48.1 },
    -- Specializations
    ["Jangdor Swiftstrider"] = { map = 1444, x = 74.5, y = 42.9 },
    ["Pratt McGrubben"]      = { map = 1444, x = 30.6, y = 42.7 },
    ["Caryssia Moonhunter"]  = { map = 1444, x = 89.4, y = 46.5 },
    ["Se'Jib"]               = { map = 1434, x = 36.5, y = 34.1 },
    ["Sarah Tanner"]         = { map = 1427, x = 63.6, y = 75.9 },
    ["Brumn Winterhoof"]     = { map = 1417, x = 28.2, y = 44.9 },
    ["Peter Galen"]          = { map = 1447, x = 37.6, y = 65.5 },
    ["Thorkaf Dragoneye"]    = { map = 1418, x = 62.6, y = 57.5 },
  },

  recipes = {
    { spell = 2881, name = "Light Leather", item = LIGHT, skill = 1,
      reagents = { R(2934, "Ruined Leather Scraps", 3) }, sources = T("Apprentice") },
    { spell = 3816, name = "Cured Light Hide", item = 4231, skill = 30, -- verify item
      reagents = { R(783, "Light Hide", 1), V(SALT, "Salt", 1) }, sources = T("Apprentice") },
    { spell = 2152, name = "Light Armor Kit", item = 2304, skill = 1, -- verify item
      reagents = { R(LIGHT, "Light Leather", 1) }, sources = T("Apprentice") },
    { spell = 3756, name = "Embossed Leather Gloves", item = 4239, skill = 55, -- verify item
      reagents = { R(LIGHT, "Light Leather", 3), V(COARSE, "Coarse Thread", 2) }, sources = T("Apprentice") },
    { spell = 3759, name = "Embossed Leather Pants", item = 4242, skill = 75, -- verify item
      reagents = { C(4231, "Cured Light Hide", 1), R(LIGHT, "Light Leather", 6), V(COARSE, "Coarse Thread", 2) },
      sources = T("Journeyman") },
    { spell = 3817, name = "Cured Medium Hide", item = 4233, skill = 80, -- verify item
      reagents = { R(4232, "Medium Hide", 1), V(SALT, "Salt", 1) }, sources = T("Journeyman") },
    { spell = 3763, name = "Fine Leather Belt", item = 4246, skill = 80, -- verify item
      reagents = { R(LIGHT, "Light Leather", 6), V(COARSE, "Coarse Thread", 2) }, sources = T("Journeyman") },
    { spell = 3766, name = "Dark Leather Belt", item = 4249, skill = 100, -- verify item
      reagents = { C(4246, "Fine Leather Belt", 1), C(4233, "Cured Medium Hide", 1), V(FINE, "Fine Thread", 2), V(4340, "Gray Dye", 1) },
      sources = T("Journeyman") },
    { spell = 7135, name = "Dark Leather Pants", item = 5961, skill = 115, -- verify item
      reagents = { R(MEDIUM, "Medium Leather", 12), V(4340, "Gray Dye", 1), V(FINE, "Fine Thread", 1) },
      sources = T("Journeyman") },
    { spell = 3764, name = "Hillman's Leather Gloves", item = 4247, skill = 145, -- verify item
      reagents = { R(MEDIUM, "Medium Leather", 14), V(FINE, "Fine Thread", 4) }, sources = T("Journeyman") },
    { spell = 20649, name = "Heavy Leather", item = HEAVY, skill = 150,
      reagents = { R(MEDIUM, "Medium Leather", 5) }, sources = T("Journeyman") },
    { spell = 3818, name = "Cured Heavy Hide", item = 4236, skill = 125, -- verify item
      reagents = { R(4235, "Heavy Hide", 1), V(SALT, "Salt", 3) }, sources = T("Journeyman") },
    { spell = 7151, name = "Barbaric Shoulders", item = 5964, skill = 150, -- verify item
      reagents = { R(HEAVY, "Heavy Leather", 8), C(4236, "Cured Heavy Hide", 1), V(FINE, "Fine Thread", 2) },
      sources = T("Expert") },
    { spell = 7149, name = "Barbaric Leggings", item = 5963, skill = 150, recipeItem = 5973, -- verify item
      reagents = { R(HEAVY, "Heavy Leather", 10), R(1206, "Moss Agate", 1), V(FINE, "Fine Thread", 2) }, -- verify Moss Agate id
      sources = {
        { type = "vendor", npc = "Lardan", zone = "Ashenvale (Astranaar)", faction = "Alliance", cost = 650 },
        { type = "vendor", npc = "Jandia", zone = "Thousand Needles (Freewind Post)", faction = "Horde", cost = 650 },
      } },
    { spell = 7156, name = "Guardian Gloves", item = 5966, skill = 165, -- verify item
      reagents = { R(HEAVY, "Heavy Leather", 4), C(4236, "Cured Heavy Hide", 1), V(SILKEN, "Silken Thread", 1) },
      sources = T("Expert") },
    { spell = 6661, name = "Barbaric Harness", item = 5739, skill = 175, -- verify item
      reagents = { R(HEAVY, "Heavy Leather", 14), V(FINE, "Fine Thread", 2), R(7071, "Iron Buckle", 1) },
      sources = T("Expert") },
    { spell = 10487, name = "Thick Armor Kit", item = 8173, skill = 175, -- verify item
      reagents = { R(THICK, "Thick Leather", 5), V(SILKEN, "Silken Thread", 1) }, sources = T("Expert") },
    { spell = 10507, name = "Nightscape Headband", item = 8176, skill = 185, -- verify item
      reagents = { R(THICK, "Thick Leather", 5), V(SILKEN, "Silken Thread", 2) }, sources = T("Expert") },
    { spell = 10548, name = "Nightscape Pants", item = 8193, skill = 205, -- verify item
      reagents = { R(THICK, "Thick Leather", 14), V(SILKEN, "Silken Thread", 4) }, sources = T("Artisan") },
    { spell = 19049, name = "Wicked Leather Gauntlets", item = 15083, skill = 235, recipeItem = 15725, -- verify item
      reagents = { R(RUGGED, "Rugged Leather", 8), V(2325, "Black Dye", 1), V(RUNE_THREAD, "Rune Thread", 1) },
      sources = {
        { type = "vendor", npc = "Leonard Porter", zone = "Western Plaguelands (Chillwind Camp)", faction = "Alliance", cost = 12000 },
        { type = "vendor", npc = "Werg Thickblade", zone = "Tirisfal Glades (The Bulwark)", faction = "Horde", cost = 12000 },
      } },
    { spell = 19082, name = "Runic Leather Headband", item = 15094, skill = 265, recipeItem = 15756, -- verify item
      reagents = { R(RUGGED, "Rugged Leather", 14), R(14047, "Runecloth", 10), V(RUNE_THREAD, "Rune Thread", 1) },
      sources = {
        { type = "vendor", npc = "Jase Farlane", zone = "Eastern Plaguelands (Light's Hope Chapel)", faction = "Both", cost = 22000 },
      } },
  },

  steps = {
    { type = "train", rank = "Apprentice", at = 0, reqLevel = 1, cost = 10 },
    { type = "craft", from = 1, to = 30, count = 35, spell = 2881 },
    { type = "craft", from = 30, to = 40, count = 10, spell = 3816,
      note = "Keep all 10 hides for the Embossed Leather Pants at 70.",
      alt = "No Light Hides? Light Armor Kit x14 instead." },
    { type = "craft", from = 40, to = 70, count = 30, spell = 3756 },
    { type = "train", rank = "Journeyman", at = 50, reqLevel = 10, cost = 500,
      note = "Starting-zone trainers only teach recipes up to 50; use a city Journeyman trainer." },
    { type = "craft", from = 70, to = 80, count = 10, spell = 3759,
      alt = "No cured hides? Embossed Leather Gloves x14." },
    { type = "craft", from = 80, to = 95, count = 20, spell = 3817,
      note = "Keep all 20 for the Dark Leather Belts.",
      alt = "No Medium Hides? Fine Leather Belt x19." },
    { type = "craft", from = 95, to = 105, count = 22, spell = 3763, note = "Keep 20 belts for the Dark Leather Belts." },
    { type = "craft", from = 105, to = 125, count = 20, spell = 3766,
      alt = "Skipped the cured hides? Dark Leather Pants x16 to 120, then Hillman's Leather Gloves x5." },
    { type = "train", rank = "Expert", at = 125, reqLevel = 20, cost = 5000 },
    { type = "craft", from = 125, to = 130, count = 8, spell = 20649, note = "Keep the Heavy Leather for later." },
    { type = "craft", from = 130, to = 143, count = 25, spell = 3818,
      note = "Keep them: 15 for Barbaric Shoulders, 10 for Guardian Gloves. Saves a lot of leather.",
      alt = "Heavy Hides hard to get? Hillman's Leather Gloves x21 from 130 to 150." },
    { type = "craft", from = 143, to = 150, count = 8, spell = 3764 },
    { type = "recipe", spell = 7149, recipeItem = 5973, name = "Pattern: Barbaric Leggings", at = 145, optional = true,
      note = "Only if you don't have Cured Heavy Hides." },
    { type = "craft", from = 150, to = 165, count = 15, spell = 7151,
      alt = "No hides? Barbaric Leggings x15 (pattern from Lardan / Jandia, Moss Agate from the AH)." },
    { type = "craft", from = 165, to = 175, count = 10, spell = 7156,
      note = "Orange until 185; with spare hides you can skip the Barbaric Harness." },
    { type = "craft", from = 175, to = 185, count = 10, spell = 6661,
      alt = "No Iron Buckles on the AH? Thick Armor Kit x10." },
    { type = "craft", from = 185, to = 205, count = 22, spell = 10507 },
    { type = "train", rank = "Artisan", at = 200, reqLevel = 35, cost = 50000 },
    { type = "craft", from = 205, to = 235, count = 36, spell = 10548,
      note = "Learn Artisan first, or you stop gaining points at 225." },
    { type = "note", at = 225, text = "At 225 and level 40 you can pick a specialization (Dragonscale, Elemental or Tribal); see the Training tab." },
    { type = "recipe", spell = 19049, recipeItem = 15725, name = "Pattern: Wicked Leather Gauntlets", at = 235 },
    { type = "craft", from = 235, to = 265, count = 36, spell = 19049,
      alt = "Own Tooled Leather Boots, Blue Suede Shoes or Wicked Leather Headband patterns? They level a bit cheaper." },
    { type = "recipe", spell = 19082, recipeItem = 15756, name = "Pattern: Runic Leather Headband", at = 265 },
    { type = "craft", from = 265, to = 300, count = 49, spell = 19082,
      note = "Yellow from 285, green from 295; you may need a few extra.",
      alt = "Blue Suede Bracers/Shoulders, Tooled Leather Bracers or Wicked Leather Belt patterns save Runecloth if you have them." },
  },

  quests = {
    -- Tribal: Wild Leather chain, then the Tribal Leatherworking quest
    { id = 2847, name = "Wild Leather Armor", npc = "Pratt McGrubben", zone = "Feralas (Feathermoon Stronghold)", faction = "Alliance",
      reqSkill = 225, note = "Tribal path, step 1. Buy Pattern: Turtle Scale Gloves from him." },
    { id = 2853, name = "Master of the Wild Leather", npc = "Telonis", zone = "Darnassus", faction = "Alliance",
      reqSkill = 225, note = "After the six Wild Leather quests (Shoulders, Helmet, Vest, Leggings, Boots)." },
    { id = 5143, name = "Tribal Leatherworking", npc = "Caryssia Moonhunter", zone = "Feralas (Thalanaar)", faction = "Alliance",
      reqSkill = 225, reqLevel = 40, note = "Bring a Wild Leather Vest and Wild Leather Helmet." },
    { id = 2854, name = "Wild Leather Armor", npc = "Jangdor Swiftstrider", zone = "Feralas (Camp Mojache)", faction = "Horde",
      reqSkill = 225, note = "Tribal path, step 1. Buy Pattern: Turtle Scale Gloves from him." },
    { id = 2860, name = "Master of the Wild Leather", npc = "Una", zone = "Thunder Bluff", faction = "Horde",
      reqSkill = 225, note = "After the six Wild Leather quests (Shoulders, Helmet, Vest, Leggings, Boots)." },
    { id = 5148, name = "Tribal Leatherworking", npc = "Se'Jib", zone = "Stranglethorn Vale", faction = "Horde",
      reqSkill = 225, reqLevel = 40, note = "Bring a Wild Leather Vest and Wild Leather Helmet." },
    -- Elemental
    { name = "Elemental Leatherworking", npc = "Sarah Tanner", zone = "Searing Gorge (Tanner Camp)", faction = "Alliance",
      reqSkill = 225, reqLevel = 40, note = "Bring 2 each of Globe of Water, Heart of Fire, Core of Earth, Breath of Wind." },
    { name = "Elemental Leatherworking", npc = "Brumn Winterhoof", zone = "Arathi Highlands", faction = "Horde",
      reqSkill = 225, reqLevel = 40, note = "Bring 2 each of Globe of Water, Heart of Fire, Core of Earth, Breath of Wind." },
    -- Dragonscale
    { name = "Dragonscale Leatherworking", npc = "Peter Galen", zone = "Azshara (Ruins of Eldarath)", faction = "Alliance",
      reqSkill = 225, reqLevel = 40, note = "Bring 2 Tough Scorpid Breastplates, 2 Tough Scorpid Gloves (patterns drop in Tanaris) and 10 Worn Dragonscale." },
    { name = "Dragonscale Leatherworking", npc = "Thorkaf Dragoneye", zone = "Badlands", faction = "Horde",
      reqSkill = 225, reqLevel = 40, note = "Bring 2 Tough Scorpid Breastplates, 2 Tough Scorpid Gloves (patterns drop in Tanaris) and 10 Worn Dragonscale." },
  },
})
