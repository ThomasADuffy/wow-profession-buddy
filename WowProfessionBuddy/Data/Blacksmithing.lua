-- Blacksmithing 1-300 for WoW Forever.
-- Route based on https://www.wow-professions.com/forever/blacksmithing-leveling-guide,
-- /forever/blacksmithing-trainers, /forever/armorsmith-specialization and
-- /forever/weaponsmith-specialization (guide content (c) WoW-Professions.com, credited in README).
-- Spell, reagent, plan and quest IDs from the guide's Wowhead links. Crafted item IDs are the
-- classic ones (not linked in the guide) and are marked "-- verify".
--
-- The guide branches from 210 on, depending on which plans the Auction House has. The main route
-- below is the one that needs no world-drop plans (Heavy Mithril, then the Imperial Plate quests);
-- the plan-based options are optional steps.
local _, ns = ...

local BRONZE, SILVER, IRON, STEEL, MITHRIL, THORIUM, GOLD = 2841, 2842, 3575, 3859, 3860, 12359, 3577
local ROUGH_STONE, COARSE_STONE, HEAVY_STONE, SOLID_STONE, DENSE_STONE = 2835, 2836, 2838, 7912, 12365
local COARSE_GS, HEAVY_GS, SOLID_GS = 3478, 3486, 7966
local MEDIUM_LEATHER, HEAVY_LEATHER, THICK_LEATHER, RUGGED_LEATHER = 2319, 4234, 4304, 8170
local STAR_RUBY, AQUAMARINE, HEART_OF_FIRE = 7910, 7909, 7077

local AJ = { "Apprentice", "Journeyman" }
local AJE = { "Apprentice", "Journeyman", "Expert" }

local function R(id, name, n) return { id = id, name = name, n = n } end
local function V(id, name, n) return { id = id, name = name, n = n, vendor = true } end
local function C(id, name, n) return { id = id, name = name, n = n, crafted = true } end
local function T(rank) return { { type = "trainer", rank = rank } } end
local function AH(note) return { type = "other", note = note or "Auction House (world drop)" } end
local function IMPERIAL(quest)
  return { { type = "quest", npc = "Derotain Mudsipper", zone = "Tanaris (Gadgetzan)", faction = "Both",
             note = quest .. " (level 50, after A Blue Light Bargain)" } }
end

ns.Data:Register({
  name = "Blacksmithing",
  skillLine = 164,
  icon = "Interface\\Icons\\Trade_BlackSmithing",

  ranks = {
    { name = "Apprentice", min = 1,   max = 75,  reqSkill = 0,   reqLevel = 1,  cost = 10,
      note = "No level requirement. Your first trainer only teaches recipes up to 50." },
    { name = "Journeyman", min = 75,  max = 150, reqSkill = 50,  reqLevel = 10, cost = 500,
      note = "Train it at a Journeyman trainer; they also teach the 75-140 recipes." },
    { name = "Expert",     min = 150, max = 225, reqSkill = 125, reqLevel = 20, cost = 5000,
      note = "Only Saru Steelfury, Bengus Deepforge and Alard Schmied teach the 140+ recipes." },
    { name = "Artisan",    min = 225, max = 300, reqSkill = 200, reqLevel = 35, cost = 50000,
      note = "Brikk Keencraft in Booty Bay, for both factions. He also teaches Mithril Coif and later recipes." },
  },

  tools = {
    { id = 5956, name = "Blacksmith Hammer", vendor = true,
      note = "Most recipes need it. Sold by the Blacksmithing Supply vendor next to most trainers." },
  },

  trainers = {
    -- Apprentice
    { rank = "Apprentice", name = "Ug'thok", zone = "Orgrimmar (Valley of Honor)", faction = "Horde" },
    { rank = "Apprentice", name = "Thrag Stonehoof", zone = "Thunder Bluff", faction = "Horde" },
    { rank = "Apprentice", name = "Basil Frye", zone = "Undercity (War Quarter)", faction = "Horde" },
    { rank = "Apprentice", name = "Dwukk", zone = "Durotar (Razor Hill)", faction = "Horde" },
    { rank = "Apprentice", name = "Gur'dok", zone = "Riverglades (Rog'mar)", faction = "Horde" },
    { rank = "Apprentice", name = "Guillaume Sorouy", zone = "Silverpine Forest (The Sepulcher)", faction = "Horde" },
    { rank = AJ, name = "Angus Hammerhand", zone = "Tirisfal Glades (Bandarion Keep)", faction = "Horde" },
    { rank = "Apprentice", name = "Aedi Thriceforged", zone = "Zephras Isle (Shen'dar Village)", faction = "Both" },
    { rank = AJ, name = "Daeann Steelwind", zone = "Zephras Isle (Valanaar)", faction = "Both" },
    { rank = "Apprentice", name = "Groum Stonebeard", zone = "Ironforge (The Great Forge)", faction = "Alliance" },
    { rank = "Apprentice", name = "Dane Lindgren", zone = "Stormwind City (Dwarven District)", faction = "Alliance" },
    { rank = AJE, name = "Alard Schmied", zone = "Dalaran (Alterac Mountains)", faction = "Alliance" },
    { rank = "Apprentice", name = "Delfrum Flintbeard", zone = "Darkshore (Auberdine)", faction = "Alliance" },
    { rank = "Apprentice", name = "Tognus Flintfire", zone = "Dun Morogh (Kharanos)", faction = "Alliance" },
    { rank = "Apprentice", name = "Smith Argus", zone = "Elwynn Forest (Goldshire)", faction = "Alliance" },
    { rank = "Apprentice", name = "Alphonse Dumas", zone = "Riverglades (Farholde Keep)", faction = "Alliance" },
    -- Journeyman
    { rank = "Journeyman", name = "Snarl", zone = "Orgrimmar (Valley of Honor)", faction = "Horde" },
    { rank = "Journeyman", name = "Karn Stonehoof", zone = "Thunder Bluff", faction = "Horde" },
    { rank = "Journeyman", name = "James Van Brunt", zone = "Undercity (War Quarter)", faction = "Horde" },
    { rank = "Journeyman", name = "Traugh", zone = "The Barrens (The Crossroads)", faction = "Horde" },
    { rank = "Journeyman", name = "Rotgath Stonebeard", zone = "Ironforge (The Great Forge)", faction = "Alliance" },
    { rank = "Journeyman", name = "Therum Deepforge", zone = "Stormwind City (Dwarven District)", faction = "Alliance" },
    { rank = "Journeyman", name = "Clarise Gnarltree", zone = "Duskwood (Darkshire)", faction = "Alliance" },
    -- Expert
    { rank = "Expert", name = "Saru Steelfury", zone = "Orgrimmar (Valley of Honor)", faction = "Horde" },
    { rank = "Expert", name = "Bengus Deepforge", zone = "Ironforge (The Great Forge)", faction = "Alliance" },
    -- Artisan
    { rank = "Artisan", name = "Brikk Keencraft", zone = "Stranglethorn Vale (Booty Bay)", faction = "Both" },
  },

  -- Map locations (uiMapID, x, y), from the guide's trainer page and NPC pages.
  npcs = {
    -- Trainers
    ["Ug'thok"]             = { map = 1454, x = 80.7, y = 23.6 },
    ["Thrag Stonehoof"]     = { map = 1456, x = 39.4, y = 56.9 },
    ["Basil Frye"]          = { map = 1458, x = 60.0, y = 29.0 },
    ["Dwukk"]               = { map = 1411, x = 52.1, y = 40.7 },
    ["Gur'dok"]             = { map = 2548, x = 60.0, y = 46.3 },
    ["Guillaume Sorouy"]    = { map = 1421, x = 43.2, y = 41.0 },
    ["Angus Hammerhand"]    = { map = 1420, x = 21.1, y = 45.8 },
    ["Aedi Thriceforged"]   = { map = 2521, x = 44.9, y = 44.2 },
    ["Daeann Steelwind"]    = { map = 2521, x = 65.4, y = 80.1 },
    ["Groum Stonebeard"]    = { map = 1455, x = 52.1, y = 41.9 },
    ["Dane Lindgren"]       = { map = 1453, x = 64.1, y = 36.9 },
    ["Alard Schmied"]       = { map = 1416, x = 19.7, y = 63.4 }, -- Dalaran, on the Alterac Mountains map
    ["Delfrum Flintbeard"]  = { map = 1439, x = 38.2, y = 41.0 },
    ["Tognus Flintfire"]    = { map = 1426, x = 45.3, y = 52.0 },
    ["Smith Argus"]         = { map = 1429, x = 41.7, y = 65.6 },
    ["Alphonse Dumas"]      = { map = 2548, x = 64.5, y = 82.0 },
    ["Snarl"]               = { map = 1454, x = 79.6, y = 23.2 },
    ["Karn Stonehoof"]      = { map = 1456, x = 39.5, y = 55.3 },
    ["James Van Brunt"]     = { map = 1458, x = 61.2, y = 30.3 },
    ["Traugh"]              = { map = 1413, x = 51.3, y = 28.9 },
    ["Rotgath Stonebeard"]  = { map = 1455, x = 51.9, y = 42.4 },
    ["Therum Deepforge"]    = { map = 1453, x = 63.6, y = 36.8 },
    ["Clarise Gnarltree"]   = { map = 1431, x = 74.0, y = 48.5 },
    ["Saru Steelfury"]      = { map = 1454, x = 82.3, y = 23.0 },
    ["Bengus Deepforge"]    = { map = 1455, x = 52.4, y = 41.2 },
    ["Brikk Keencraft"]     = { map = 1434, x = 29.0, y = 75.5 },
    -- Specialization trainers / quest givers
    ["Grumnus Steelshaper"] = { map = 1455, x = 50.2, y = 42.7 },
    ["Okothos Ironrager"]   = { map = 1454, x = 79.9, y = 23.6 },
    ["Ironus Coldsteel"]    = { map = 1455, x = 50.9, y = 43.2 },
    ["Borgosh Corebender"]  = { map = 1454, x = 79.7, y = 23.4 },
    ["Krathok Moltenfist"]  = { map = 1454, x = 80.0, y = 23.0 },
    ["Myolor Sunderfury"]   = { map = 1455, x = 52.0, y = 41.2 },
    ["Hank the Hammer"]     = { map = 1453, x = 63.0, y = 36.8 },
    ["Aturk the Anvil"]     = { map = 1454, x = 80.4, y = 23.2 },
    ["McGavan"]             = { map = 1434, x = 28.8, y = 75.4 },
    ["Galvan the Ancient"]  = { map = 1434, x = 50.4, y = 20.4 },
    ["Trenton Lighthammer"] = { map = 1446, x = 51.4, y = 28.7 },
    ["Kilram"]              = { map = 1452, x = 61.3, y = 37.1 },
    ["Lilith the Lithe"]    = { map = 1452, x = 61.3, y = 37.1 },
    ["Seril Scourgebane"]   = { map = 1452, x = 61.3, y = 37.2 },
    ["Derotain Mudsipper"]  = { map = 1446, x = 51.5, y = 28.6 },
    -- Vendors: Blacksmith Hammer / Blacksmithing Supply (Strong Flux, Coal)
    ["Sumi"]                = { map = 1454, x = 82.3, y = 23.8 },
    ["Samuel Van Brunt"]    = { map = 1458, x = 61.2, y = 30.1 },
    ["Taur Stonehoof"]      = { map = 1456, x = 39.5, y = 55.7 },
    ["Flakk"]               = { map = 1411, x = 53.0, y = 42.0 },
    ["Walter Mason"]        = { map = 1420, x = 32.2, y = 65.8 },
    ["Abigail Shiel"]       = { map = 1420, x = 61.0, y = 52.4 },
    ["Halavuul Cragwind"]   = { map = 2521, x = 65.5, y = 80.5 },
    ["Kaita Deepforge"]     = { map = 1453, x = 63.2, y = 37.6 },
    ["Thurgrum Deepforge"]  = { map = 1455, x = 51.5, y = 42.9 },
    ["Tharynn Bouden"]      = { map = 1429, x = 41.9, y = 67.1 },
    ["Thrawn Boltar"]       = { map = 1426, x = 45.3, y = 51.5 },
    ["Elisa Steelhand"]     = { map = 1439, x = 38.1, y = 41.2 },
    -- Vendors: Green Dye, Weaponsmith plans
    ["Tamar"]               = { map = 1454, x = 63.1, y = 45.5 },
    ["Bombus Finespindle"]  = { map = 1455, x = 39.3, y = 34.1 },
    ["Jaquilina Dramet"]    = { map = 1434, x = 35.7, y = 10.7 },
    ["Vharr"]               = { map = 1434, x = 32.4, y = 28.0 },
    ["Zarena Cromwind"]     = { map = 1434, x = 28.4, y = 75.5 },
  },

  recipes = {
    -- Apprentice
    { spell = 2660, name = "Rough Sharpening Stone", item = 2862, skill = 1, -- verify item
      reagents = { R(ROUGH_STONE, "Rough Stone", 1) }, sources = T("Apprentice") },
    { spell = 3320, name = "Rough Grinding Stone", item = 3470, skill = 25, -- verify item
      reagents = { R(ROUGH_STONE, "Rough Stone", 2) }, sources = T("Apprentice") },
    -- Journeyman
    { spell = 3326, name = "Coarse Grinding Stone", item = COARSE_GS, skill = 75, -- verify item
      reagents = { R(COARSE_STONE, "Coarse Stone", 2) }, sources = T("Journeyman") },
    { spell = 2668, name = "Rough Bronze Leggings", item = 2865, skill = 75, -- verify item
      reagents = { R(BRONZE, "Bronze Bar", 6) }, sources = T("Journeyman") },
    { spell = 2672, name = "Patterned Bronze Bracers", item = 2868, skill = 90, -- verify item
      reagents = { R(BRONZE, "Bronze Bar", 5), C(COARSE_GS, "Coarse Grinding Stone", 2) }, sources = T("Journeyman") },
    { spell = 3337, name = "Heavy Grinding Stone", item = HEAVY_GS, skill = 100,
      reagents = { R(HEAVY_STONE, "Heavy Stone", 3) }, sources = T("Journeyman") },
    { spell = 3331, name = "Silvered Bronze Boots", item = 3482, skill = 120, -- verify item
      reagents = { R(BRONZE, "Bronze Bar", 6), R(SILVER, "Silver Bar", 1), C(COARSE_GS, "Coarse Grinding Stone", 2) },
      sources = T("Journeyman") },
    { spell = 9985, name = "Bronze Warhammer", item = 7956, skill = 125, -- verify item
      reagents = { R(BRONZE, "Bronze Bar", 8), V(3466, "Strong Flux", 1), R(MEDIUM_LEATHER, "Medium Leather", 1) }, -- verify Medium Leather id
      sources = T("Journeyman") },
    { spell = 3333, name = "Silvered Bronze Gauntlets", item = 3483, skill = 135, -- verify item
      reagents = { R(BRONZE, "Bronze Bar", 8), R(SILVER, "Silver Bar", 1), C(COARSE_GS, "Coarse Grinding Stone", 2) },
      sources = T("Journeyman") },
    -- Expert
    { spell = 3501, name = "Green Iron Bracers", item = 3835, skill = 140, -- verify item
      reagents = { R(IRON, "Iron Bar", 6), V(2605, "Green Dye", 1) }, sources = T("Expert"),
      note = "Not taught by Journeyman trainers. Green Dye: Tamar (Orgrimmar), Bombus Finespindle (Ironforge)." },
    { spell = 9920, name = "Solid Grinding Stone", item = SOLID_GS, skill = 175,
      reagents = { R(SOLID_STONE, "Solid Stone", 4) }, sources = T("Expert") },
    { spell = 9918, name = "Solid Sharpening Stone", item = 7964, skill = 175, -- verify item
      reagents = { R(SOLID_STONE, "Solid Stone", 1) }, sources = T("Expert") },
    { spell = 7223, name = "Golden Scale Bracers", item = 6040, skill = 185, -- verify item
      reagents = { R(STEEL, "Steel Bar", 5), C(HEAVY_GS, "Heavy Grinding Stone", 2) }, sources = T("Expert") },
    { spell = 9931, name = "Mithril Plate Pants", item = 7920, skill = 195, -- verify item (classic Mithril Scale Pants)
      reagents = { R(MITHRIL, "Mithril Bar", 12) }, sources = T("Expert") },
    { spell = 9993, name = "Heavy Mithril Axe", item = 7941, skill = 185, -- verify item
      reagents = { R(MITHRIL, "Mithril Bar", 12), R(3864, "Citrine", 2), C(SOLID_GS, "Solid Grinding Stone", 1),
                   R(HEAVY_LEATHER, "Heavy Leather", 4) },
      sources = { { type = "trainer", rank = "Expert", note = "Saru Steelfury, Alard Schmied" },
                  { type = "trainer", rank = "Artisan", npc = "Brikk Keencraft", zone = "Stranglethorn Vale (Booty Bay)", faction = "Both" } } },
    -- Artisan (Brikk Keencraft)
    { spell = 9961, name = "Mithril Coif", item = 7931, skill = 215, -- verify item
      reagents = { R(MITHRIL, "Mithril Bar", 10), R(4338, "Mageweave Cloth", 6) },
      sources = { { type = "trainer", rank = "Artisan", npc = "Brikk Keencraft", zone = "Stranglethorn Vale (Booty Bay)", faction = "Both" } } },
    { spell = 16641, name = "Dense Sharpening Stone", item = 12404, skill = 225, -- verify item
      reagents = { R(DENSE_STONE, "Dense Stone", 1) }, sources = T("Artisan") },
    { spell = 10001, name = "Big Black Mace", item = 7945, skill = 205, -- verify item
      reagents = { R(MITHRIL, "Mithril Bar", 16), R(7971, "Black Pearl", 1), R(1210, "Shadowgem", 4),
                   C(SOLID_GS, "Solid Grinding Stone", 1), R(THICK_LEATHER, "Thick Leather", 2) },
      sources = { { type = "trainer", rank = "Artisan", npc = "Brikk Keencraft", zone = "Stranglethorn Vale (Booty Bay)", faction = "Both" } } },
    { spell = 9968, name = "Heavy Mithril Boots", item = 7933, skill = 235, -- verify item, skill
      reagents = { R(MITHRIL, "Mithril Bar", 14), R(THICK_LEATHER, "Thick Leather", 4) },
      sources = { { type = "trainer", rank = "Artisan", npc = "Brikk Keencraft", zone = "Stranglethorn Vale (Booty Bay)", faction = "Both" } } },
    -- World-drop plans
    { spell = 9964, name = "Mithril Spurs", item = 7969, skill = 210, recipeItem = 7989, -- verify item
      reagents = { R(MITHRIL, "Mithril Bar", 4), C(SOLID_GS, "Solid Grinding Stone", 3) },
      sources = { AH() } },
    { spell = 10005, name = "Dazzling Mithril Rapier", item = 7944, skill = 240, recipeItem = 7993, -- verify item, skill
      reagents = { R(MITHRIL, "Mithril Bar", 14), R(AQUAMARINE, "Aquamarine", 1), R(1705, "Lesser Moonstone", 2),
                   R(1206, "Moss Agate", 2), C(SOLID_GS, "Solid Grinding Stone", 1), R(4338, "Mageweave Cloth", 2) },
      sources = { AH() } },
    { spell = 10009, name = "Runed Mithril Hammer", item = 7946, skill = 245, recipeItem = 8028, -- verify item, skill
      reagents = { R(MITHRIL, "Mithril Bar", 18), R(7075, "Core of Earth", 2), C(SOLID_GS, "Solid Grinding Stone", 1),
                   R(THICK_LEATHER, "Thick Leather", 4) },
      sources = { AH() } },
    { spell = 16644, name = "Thorium Bracers", item = 12408, skill = 255, recipeItem = 12684, -- verify item, skill
      reagents = { R(THORIUM, "Thorium Bar", 12), R(11184, "Blue Power Crystal", 4) }, sources = { AH() } },
    { spell = 16643, name = "Thorium Belt", item = 12406, skill = 250, recipeItem = 12683, -- verify item, skill
      reagents = { R(THORIUM, "Thorium Bar", 12), R(11186, "Red Power Crystal", 4) }, sources = { AH() } },
    { spell = 16652, name = "Thorium Boots", item = 12409, skill = 255, recipeItem = 12693, -- verify item, skill
      reagents = { R(THORIUM, "Thorium Bar", 20), R(RUGGED_LEATHER, "Rugged Leather", 8), R(11185, "Green Power Crystal", 4) },
      sources = { AH() } },
    { spell = 16653, name = "Thorium Helm", item = 12410, skill = 255, recipeItem = 12694, -- verify item, skill
      reagents = { R(THORIUM, "Thorium Bar", 24), R(STAR_RUBY, "Star Ruby", 1), R(11188, "Yellow Power Crystal", 4) },
      sources = { AH() } },
    { spell = 16662, name = "Thorium Leggings", item = 12414, skill = 275, recipeItem = 12704, -- verify item
      reagents = { R(THORIUM, "Thorium Bar", 26), R(11186, "Red Power Crystal", 4) }, sources = { AH() } },
    { spell = 16656, name = "Radiant Boots", item = 12420, skill = 270, recipeItem = 12697, -- verify item, skill
      reagents = { R(THORIUM, "Thorium Bar", 14), R(HEART_OF_FIRE, "Heart of Fire", 4) }, sources = { AH() } },
    { spell = 16725, name = "Radiant Leggings", item = 12417, skill = 290, recipeItem = 12713, -- verify item, skill
      reagents = { R(THORIUM, "Thorium Bar", 20), R(HEART_OF_FIRE, "Heart of Fire", 4) }, sources = { AH() } },
    -- Imperial Plate (quests from Derotain Mudsipper, Gadgetzan)
    { spell = 16647, name = "Imperial Plate Belt", item = 12424, skill = 240, -- verify item, skill
      reagents = { R(THORIUM, "Thorium Bar", 22), R(RUGGED_LEATHER, "Rugged Leather", 6), R(AQUAMARINE, "Aquamarine", 1) },
      sources = IMPERIAL("Imperial Plate Belt") },
    { spell = 16649, name = "Imperial Plate Bracers", item = 12425, skill = 245, -- verify item, skill
      reagents = { R(THORIUM, "Thorium Bar", 20), R(STAR_RUBY, "Star Ruby", 1) },
      sources = IMPERIAL("Imperial Plate Bracer") },
    { spell = 16657, name = "Imperial Plate Boots", item = 12426, skill = 270, -- verify item, skill
      reagents = { R(THORIUM, "Thorium Bar", 34), R(STAR_RUBY, "Star Ruby", 1), R(AQUAMARINE, "Aquamarine", 1) },
      sources = IMPERIAL("Imperial Plate Boots") },
    { spell = 16730, name = "Imperial Plate Leggings", item = 12429, skill = 290, -- verify item, skill
      reagents = { R(THORIUM, "Thorium Bar", 44), R(STAR_RUBY, "Star Ruby", 2) },
      sources = IMPERIAL("Imperial Plate Leggings") },
    -- Weaponsmith quest weapons (not used for leveling)
    { spell = 3496, name = "Moonsteel Broadsword", item = 3853, skill = 180, recipeItem = 12163, -- verify item, skill, reagents
      reagents = { R(STEEL, "Steel Bar", 8), R(1705, "Lesser Moonstone", 3), C(HEAVY_GS, "Heavy Grinding Stone", 4),
                   V(3466, "Strong Flux", 2), R(HEAVY_LEATHER, "Heavy Leather", 1) },
      sources = { { type = "vendor", npc = "Zarena Cromwind", zone = "Stranglethorn Vale (Booty Bay)", faction = "Both" } } },
    { spell = 3498, name = "Massive Iron Axe", item = 3855, skill = 185, recipeItem = 12164, -- verify item, skill, reagents
      reagents = { R(IRON, "Iron Bar", 14), R(GOLD, "Gold Bar", 4), V(3466, "Strong Flux", 2), R(HEAVY_LEATHER, "Heavy Leather", 4) },
      sources = { { type = "vendor", npc = "Jaquilina Dramet", zone = "Stranglethorn Vale (Nesingwary's Expedition)", faction = "Both" },
                  { type = "vendor", npc = "Vharr", zone = "Stranglethorn Vale (Grom'gol)", faction = "Horde" } } },
  },

  steps = {
    { type = "train", rank = "Apprentice", at = 0, reqLevel = 1, cost = 10,
      note = "Buy a Blacksmith Hammer from the supply vendor next to the trainer." },
    { type = "craft", from = 1, to = 25, count = 30, spell = 2660 },
    { type = "craft", from = 25, to = 75, count = 84, spell = 3320 },
    { type = "train", rank = "Journeyman", at = 50, reqLevel = 10, cost = 500,
      note = "Go to a Journeyman trainer: your first trainer stops teaching recipes at 50." },
    { type = "craft", from = 75, to = 84, count = 60, spell = 3326,
      note = "Make all 60 and keep them for the bracers, boots and gauntlets up to 140." },
    { type = "craft", from = 84, to = 95, count = 11, spell = 2668 },
    { type = "craft", from = 95, to = 100, count = 5, spell = 2672 },
    { type = "craft", from = 100, to = 115, count = 30, spell = 3337,
      note = "Keep all 30 for Golden Scale Bracers at 185." },
    { type = "craft", from = 115, to = 126, count = 11, spell = 2672 },
    { type = "train", rank = "Expert", at = 125, reqLevel = 20, cost = 5000,
      note = "Saru Steelfury (Orgrimmar) or Bengus Deepforge (Ironforge); they also teach the 140-210 recipes." },
    { type = "craft", from = 126, to = 136, count = 10, spell = 3331,
      alt = "Silver Bar expensive? Bronze Warhammer x14 to 140 (Strong Flux from the supply vendor)." },
    { type = "craft", from = 136, to = 140, count = 4, spell = 3333 },
    { type = "craft", from = 140, to = 175, count = 40, spell = 3501,
      note = "Learn Expert first or you stop gaining points at 150. Green Dye is sold by Leatherworking Supply vendors." },
    { type = "craft", from = 175, to = 180, count = 8, spell = 9920,
      note = "Keep them for 210+. If you own Plans: Mithril Spurs, make 129 here instead and skip the next step." },
    { type = "craft", from = 180, to = 185, count = 28, spell = 9918 },
    { type = "craft", from = 185, to = 195, count = 15, spell = 7223,
      note = "Mining 165? Smelt Steel Bars from Iron Bar + Coal. Alliance: keep 6 for the Armorsmith chain." },
    { type = "craft", from = 195, to = 210, count = 17, spell = 9931,
      alt = "Heavy Mithril Gauntlets also work, but the pants sell to vendors for more." },
    { type = "note", at = 200,
      text = "Level 40 and skill 200: you can choose Armorsmith or Weaponsmith (optional). See the Training tab." },
    { type = "train", rank = "Artisan", at = 200, reqLevel = 35, cost = 50000,
      note = "Brikk Keencraft in Booty Bay; he also teaches Mithril Coif and later recipes." },

    -- 210-240: Heavy Mithril (no plans needed)
    { type = "craft", from = 210, to = 215, count = 6, spell = 9993,
      note = "Needs 7 more Solid Grinding Stones (plus 9 for the maces). Weaponsmith: keep 2." },
    { type = "craft", from = 215, to = 225, count = 10, spell = 9961,
      note = "Only Brikk Keencraft teaches it. Armorsmith: keep 2." },
    { type = "craft", from = 225, to = 235, count = 16, spell = 16641,
      note = "Train Artisan first, or you gain no points above 225." },
    { type = "craft", from = 235, to = 240, count = 9, spell = 10001,
      alt = "Black Pearls/Shadowgems expensive? Heavy Mithril Boots x11 (Armorsmith: make 2 anyway)." },

    -- 210-245: Mithril Spurs (if you can buy the plans)
    { type = "recipe", spell = 9964, recipeItem = 7989, name = "Plans: Mithril Spurs", at = 210, optional = true,
      note = "World drop, Auction House only. Saves ~130 Thorium and ~150 Mithril Bars versus the main route." },
    { type = "craft", from = 210, to = 225, count = 15, spell = 9964, optional = true,
      note = "Spurs route: replaces the axe and coif steps. Weaponsmith: also make 2 Heavy Mithril Axes." },
    { type = "craft", from = 235, to = 245, count = 28, spell = 9964, optional = true,
      note = "Spurs route: after the Dense Sharpening Stones; replaces the maces and the Imperial Plate Belt." },

    -- 240-270: Imperial Plate (quests, level 50)
    { type = "note", at = 240,
      text = "Level 50: do A Blue Light Bargain for Derotain Mudsipper (Gadgetzan), then his Imperial Plate Belt and Bracer quests (20 Thorium Bar each)." },
    { type = "note", at = 240,
      text = "Own any Blessed Plate plans (bind on pickup, ~2% drops)? Try crafting and selling them; they level 240-300." },
    { type = "craft", from = 240, to = 245, count = 5, spell = 16647,
      note = "Skip it if the Spurs already took you to 245." },
    { type = "craft", from = 245, to = 270, count = 27, spell = 16649,
      alt = "Have Plans: Officer's Gloves (dungeon drop)? They are cheaper from 250 to 255." },

    -- 245-255: world-drop plans (cheaper if the AH has them), then Imperial Plate Bracers to 270
    { type = "recipe", spell = 10005, recipeItem = 7993, name = "Plans: Dazzling Mithril Rapier", at = 245, optional = true,
      note = "One of four AH plans for 245-255; rapier and hammer are the cheapest." },
    { type = "craft", from = 245, to = 255, count = 21, spell = 10005, optional = true,
      alt = "Runed Mithril Hammer x15, Thorium Bracers x12 or Thorium Belt x16 if you have those plans instead." },
    { type = "recipe", spell = 10009, recipeItem = 8028, name = "Plans: Runed Mithril Hammer", at = 245, optional = true },
    { type = "craft", from = 245, to = 255, count = 15, spell = 10009, optional = true },
    { type = "recipe", spell = 16644, recipeItem = 12684, name = "Plans: Thorium Bracers", at = 245, optional = true },
    { type = "craft", from = 245, to = 255, count = 12, spell = 16644, optional = true },
    { type = "recipe", spell = 16643, recipeItem = 12683, name = "Plans: Thorium Belt", at = 245, optional = true },
    { type = "craft", from = 245, to = 255, count = 16, spell = 16643, optional = true },
    { type = "craft", from = 255, to = 270, count = 17, spell = 16649, optional = true,
      note = "After a world-drop plan: 17 Imperial Plate Bracers take you to 270.",
      alt = "Under level 50? Thorium Boots x15 or Thorium Helm x15 if you can buy the plans." },

    -- 270-300: Imperial Plate Boots and Leggings (quests)
    { type = "note", at = 270,
      text = "Radiant Boots/Leggings plans on the AH? They are usually the cheapest way to 300 (see the optional steps)." },
    { type = "craft", from = 270, to = 290, count = 20, spell = 16657,
      note = "Recipe from Derotain Mudsipper's Imperial Plate Boots quest (the boots and leggings quests need 100 Thorium Bar)." },
    { type = "craft", from = 290, to = 300, count = 10, spell = 16730,
      note = "Recipe from Derotain Mudsipper's Imperial Plate Leggings quest." },

    -- 270-300 options with world-drop plans
    { type = "recipe", spell = 16656, recipeItem = 12697, name = "Plans: Radiant Boots", at = 270, optional = true },
    { type = "craft", from = 270, to = 290, count = 22, spell = 16656, optional = true },
    { type = "recipe", spell = 16725, recipeItem = 12713, name = "Plans: Radiant Leggings", at = 290, optional = true },
    { type = "craft", from = 290, to = 300, count = 10, spell = 16725, optional = true },
    { type = "recipe", spell = 16662, recipeItem = 12704, name = "Plans: Thorium Leggings", at = 275, optional = true,
      note = "Only the leggings plans? Make Imperial Plate Bracers to 275 (8-11), then these." },
    { type = "craft", from = 275, to = 300, count = 27, spell = 16662, optional = true },
  },

  quests = {
    -- Armorsmith (level 40, skill 200)
    { id = 5283, name = "The Art of the Armorsmith", npc = "Grumnus Steelshaper", zone = "Ironforge (The Great Forge)",
      faction = "Alliance", reqSkill = 200, reqLevel = 40,
      note = "Talk to Myolor Sunderfury first. Bring 4 Ornate Mithril Helm, 2 Ornate Mithril Boots, 1 Ornate Mithril Breastplate." },
    { id = 5283, name = "The Art of the Armorsmith", npc = "Okothos Ironrager", zone = "Orgrimmar (Valley of Honor)",
      faction = "Horde", reqSkill = 200, reqLevel = 40,
      note = "Talk to Krathok Moltenfist first. Bring 4 Ornate Mithril Helm, 2 Ornate Mithril Boots, 1 Ornate Mithril Breastplate." },
    -- The Mithril Order chain (teaches the Ornate Mithril recipes; optional if you buy the items)
    { id = 2758, name = "The Origins of Smithing", npc = "Hank the Hammer", zone = "Stormwind City (Dwarven District)",
      faction = "Alliance", reqSkill = 185, chain = "Mithril Order", note = "Mithril Order chain, step 1: 6 Golden Scale Bracers." },
    { id = 2759, name = "In Search of Galvan", npc = "Hank the Hammer", zone = "Stormwind City (Dwarven District)",
      faction = "Alliance", reqSkill = 185, chain = "Mithril Order", note = "Go to McGavan in Booty Bay." },
    { id = 2756, name = "The Old Ways", npc = "Aturk the Anvil", zone = "Orgrimmar (Valley of Honor)",
      faction = "Horde", reqSkill = 185, chain = "Mithril Order", note = "Mithril Order chain, step 1: 4 Steel Breastplate, 4 Steel Plate Helm." },
    { id = 2757, name = "Booty Bay or Bust!", zone = "Orgrimmar (Valley of Honor)", -- giver Ox; location not in guide
      faction = "Horde", reqSkill = 185, chain = "Mithril Order", note = "From Ox after The Old Ways. Go to McGavan in Booty Bay." },
    { id = 2760, name = "The Mithril Order", npc = "McGavan", zone = "Stranglethorn Vale (Booty Bay)",
      faction = "Both", reqSkill = 185, chain = "Mithril Order", note = "Behind the shops, on the trail up near the tunnel exit. Then find Galvan." },
    { id = 2761, name = "Smelt On, Smelt Off", npc = "Galvan the Ancient", zone = "Stranglethorn Vale",
      faction = "Both", reqSkill = 185, chain = "Mithril Order", note = "40 Iron Bar + 40 Mithril Bar for Plans: Ornate Mithril Pants." },
    { id = 2763, name = "The Art of the Imbue", npc = "Galvan the Ancient", zone = "Stranglethorn Vale",
      faction = "Both", reqSkill = 185, chain = "Mithril Order", note = "40 Mithril Bar + 4 Citrine for Plans: Ornate Mithril Shoulders." },
    { id = 2762, name = "The Great Silver Deceiver", npc = "Galvan the Ancient", zone = "Stranglethorn Vale",
      faction = "Both", reqSkill = 185, chain = "Mithril Order", note = "40 Mithril Bar + 5 Truesilver Bar for Plans: Ornate Mithril Gloves." },
    { id = 2764, name = "Galvan's Finest Pupil", npc = "Galvan the Ancient", zone = "Stranglethorn Vale",
      faction = "Both", reqSkill = 185, chain = "Mithril Order", note = "Finish all three Galvan quests first; leads to Trenton Lighthammer." },
    { id = 2772, name = "The World At Your Feet", npc = "Trenton Lighthammer", zone = "Tanaris (Gadgetzan)",
      faction = "Both", reqSkill = 235, chain = "Mithril Order", note = "Rewards Ornate Mithril Boots. Needs Heavy Mithril Boots and Ornate pieces." },
    { id = 2771, name = "A Good Head On Your Shoulders", npc = "Trenton Lighthammer", zone = "Tanaris (Gadgetzan)",
      faction = "Both", reqSkill = 235, chain = "Mithril Order", note = "Rewards Ornate Mithril Helm. Needs Mithril Coifs and Ornate pieces." },
    { id = 2773, name = "The Mithril Kid", npc = "Trenton Lighthammer", zone = "Tanaris (Gadgetzan)",
      faction = "Both", reqSkill = 235, chain = "Mithril Order", note = "Rewards Ornate Mithril Breastplate. Needs Heavy Mithril Breastplates and Ornate pieces." },
    -- Weaponsmith (level 40, skill 200)
    { id = 5302, name = "The Way of the Weaponsmith", npc = "Ironus Coldsteel", zone = "Ironforge (The Great Forge)",
      faction = "Alliance", reqSkill = 200, reqLevel = 40,
      note = "Talk to Myolor Sunderfury first. Bring 4 Moonsteel Broadsword, 4 Massive Iron Axe, 2 Heavy Mithril Axe, 2 Big Black Mace." },
    { id = 5302, name = "The Way of the Weaponsmith", npc = "Borgosh Corebender", zone = "Orgrimmar (Valley of Honor)",
      faction = "Horde", reqSkill = 200, reqLevel = 40,
      note = "Talk to Krathok Moltenfist first. Bring 4 Moonsteel Broadsword, 4 Massive Iron Axe, 2 Heavy Mithril Axe, 2 Big Black Mace." },
    -- Weaponsmith sub-specializations (Everlook, Winterspring)
    { id = 5306, name = "Snakestone of the Shadow Huntress", npc = "Kilram", zone = "Winterspring (Everlook)",
      faction = "Both", note = "Master Axesmith. Kill Shadow Hunter Vosh'gajin in Lower Blackrock Spire." },
    { id = 5305, name = "Sweet Serenity", npc = "Lilith the Lithe", zone = "Winterspring (Everlook)",
      faction = "Both", note = "Master Hammersmith. Kill the Crimson Hammersmith in Stratholme (Living side)." },
    { id = 5307, name = "Corruption", npc = "Seril Scourgebane", zone = "Winterspring (Everlook)",
      faction = "Both", note = "Master Swordsmith. Kill the Black Guard Swordsmith in Stratholme (Undead side)." },
    -- Imperial Plate recipes (leveling route, 240-300)
    { id = 7652, name = "A Blue Light Bargain", npc = "Derotain Mudsipper", zone = "Tanaris (Gadgetzan)",
      faction = "Both", reqLevel = 50, note = "Unlocks the Imperial Plate quests." },
    { id = 7653, name = "Imperial Plate Belt", npc = "Derotain Mudsipper", zone = "Tanaris (Gadgetzan)",
      faction = "Both", reqLevel = 50, note = "Teaches Imperial Plate Belt (240). Bring 20 Thorium Bar." },
    { id = 7655, name = "Imperial Plate Bracer", npc = "Derotain Mudsipper", zone = "Tanaris (Gadgetzan)",
      faction = "Both", reqLevel = 50, note = "Teaches Imperial Plate Bracers (245-270). Bring 20 Thorium Bar." },
    { id = 7654, name = "Imperial Plate Boots", npc = "Derotain Mudsipper", zone = "Tanaris (Gadgetzan)",
      faction = "Both", reqLevel = 50, note = "Teaches Imperial Plate Boots (270-290)." },
    { id = 7658, name = "Imperial Plate Leggings", npc = "Derotain Mudsipper", zone = "Tanaris (Gadgetzan)",
      faction = "Both", reqLevel = 50, note = "Teaches Imperial Plate Leggings (290-300)." },
  },
})
