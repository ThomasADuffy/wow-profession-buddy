-- Engineering 1-300 for WoW Forever.
-- Route based on https://www.wow-professions.com/forever/engineering-leveling-guide,
-- /forever/engineering-trainers and /forever/gnomish-vs-goblin-engineering
-- (guide content (c) WoW-Professions.com, credited in README).
-- Spell, reagent, schematic and quest IDs from the guide's Wowhead links. Crafted item IDs and
-- recipe skill levels are the classic ones (not linked in the guide) and are marked "-- verify".
local _, ns = ...

local ALL = { "Apprentice", "Journeyman", "Expert", "Artisan" } -- Kaylaena Springwhisper teaches 1-300

local function R(id, name, n) return { id = id, name = name, n = n } end
local function V(id, name, n) return { id = id, name = name, n = n, vendor = true } end
local function C(id, name, n) return { id = id, name = name, n = n, crafted = true } end
local function T(rank, note) return { { type = "trainer", rank = rank, note = note } } end

-- Vendor sources: list of { npc, zone, faction }, all at the same price.
local function sold(cost, list)
  local out = {}
  for _, v in ipairs(list) do
    out[#out + 1] = { type = "vendor", npc = v[1], zone = v[2], faction = v[3], cost = cost }
  end
  return out
end

local THORIUM_VENDORS = {
  { "Sovik", "Orgrimmar (Valley of Honor)", "Horde" },
  { "Gearcutter Cogspinner", "Ironforge (Tinker Town)", "Alliance" },
}

ns.Data:Register({
  name = "Engineering",
  skillLine = 202,
  icon = "Interface\\Icons\\Trade_Engineering",

  ranks = {
    { name = "Apprentice", min = 1,   max = 75,  reqSkill = 0,   reqLevel = 1,  cost = 10,
      note = "No level requirement in Forever. Gnomes get no racial Engineering bonus here." },
    { name = "Journeyman", min = 75,  max = 150, reqSkill = 50,  reqLevel = 10, cost = 500 },
    { name = "Expert",     min = 150, max = 225, reqSkill = 125, reqLevel = 20, cost = 5000,
      note = "Roxxik (Orgrimmar) or Springspindle Fizzlegear (Ironforge); they also teach the 175-200 recipes." },
    { name = "Artisan",    min = 225, max = 300, reqSkill = 200, reqLevel = 35, cost = 50000,
      note = "Buzzek Bracketswing in Gadgetzan also teaches the recipes above 200, so go there at 200." },
  },

  tools = {
    { id = 5956, name = "Blacksmith Hammer", vendor = true,
      note = "Sold by Blacksmithing/Engineering supply vendors (Thrawn Boltar in Kharanos, Aedi Thriceforged in Shen'dar Village)." },
    { id = 6219, name = "Arclight Spanner", from = 56, crafted = true, -- verify item id
      note = "Craft it yourself at 55 and keep it." },
    { id = 10498, name = "Gyromatic Micro-Adjustor", from = 195, crafted = true, -- verify item id
      note = "Craft it yourself at 193 and keep it." },
  },

  trainers = {
    -- Apprentice (1-75)
    { rank = "Apprentice", name = "Thund", zone = "Orgrimmar (Valley of Honor)", faction = "Horde" },
    { rank = "Apprentice", name = "Graham Van Talen", zone = "Undercity (Rogues' Quarter)", faction = "Horde" },
    { rank = "Apprentice", name = "Mukdrak", zone = "Durotar (Razor Hill)", faction = "Horde" },
    { rank = "Apprentice", name = "Twizwick Sprocketgrind", zone = "Mulgore", faction = "Horde" },
    { rank = "Apprentice", name = "Tinkerwiz", zone = "The Barrens (Ratchet)", faction = "Both" },
    { rank = "Apprentice", name = "Strange Hermit", zone = "Zephras Isle (Shadowgale Forest)", faction = "Both" },
    { rank = "Apprentice", name = "Jemma Quikswitch", zone = "Ironforge (Tinker Town)", faction = "Alliance" },
    { rank = "Apprentice", name = "Sprite Jumpsprocket", zone = "Stormwind City (Dwarven District)", faction = "Alliance" },
    { rank = "Apprentice", name = "Jenna Lemkenilli", zone = "Darkshore (Auberdine)", faction = "Alliance" },
    { rank = "Apprentice", name = "Bronk Guzzlegear", zone = "Dun Morogh (Steelgrill's Depot)", faction = "Alliance" },
    { rank = "Apprentice", name = "Deek Fizzlebizz", zone = "Loch Modan (Stonewrought Dam)", faction = "Alliance" },
    -- All ranks
    { rank = ALL, name = "Kaylaena Springwhisper", zone = "Mount Hyjal", faction = "Both" },
    -- Journeyman (75-150)
    { rank = "Journeyman", name = "Nogg", zone = "Orgrimmar (Valley of Honor)", faction = "Horde" },
    { rank = "Journeyman", name = "Franklin Lloyd", zone = "Undercity (Rogues' Quarter)", faction = "Horde" },
    { rank = "Journeyman", name = "Trixie Quikswitch", zone = "Ironforge (Tinker Town)", faction = "Alliance" },
    { rank = "Journeyman", name = "Lilliam Sparkspindle", zone = "Stormwind City (Dwarven District)", faction = "Alliance" },
    { rank = "Journeyman", name = "Finbus Geargrind", zone = "Duskwood (Darkshire)", faction = "Alliance" },
    -- Expert (150-225)
    { rank = "Expert", name = "Roxxik", zone = "Orgrimmar (Valley of Honor)", faction = "Horde" },
    { rank = "Expert", name = "Springspindle Fizzlegear", zone = "Ironforge", faction = "Alliance" },
    -- Artisan (225-300)
    { rank = "Artisan", name = "Buzzek Bracketswing", zone = "Tanaris (Gadgetzan)", faction = "Both" },
  },

  -- Map locations (uiMapID, x, y), from the map pins on the guide's trainer and NPC pages.
  npcs = {
    -- Trainers
    ["Thund"]                    = { map = 1454, x = 75.9, y = 24.4 },
    ["Graham Van Talen"]         = { map = 1458, x = 75.3, y = 72.7 },
    ["Mukdrak"]                  = { map = 1411, x = 52.2, y = 40.8 },
    ["Kaylaena Springwhisper"]   = { map = 2482, x = 60.2, y = 61.4 },
    ["Twizwick Sprocketgrind"]   = { map = 1412, x = 58.7, y = 39.5 },
    ["Tinkerwiz"]                = { map = 1413, x = 62.7, y = 36.3 },
    ["Strange Hermit"]           = { map = 2521, x = 54.0, y = 39.0 },
    ["Jemma Quikswitch"]         = { map = 1455, x = 67.8, y = 44.2 },
    ["Sprite Jumpsprocket"]      = { map = 1453, x = 61.8, y = 30.7 },
    ["Jenna Lemkenilli"]         = { map = 1439, x = 38.3, y = 41.1 },
    ["Bronk Guzzlegear"]         = { map = 1426, x = 50.2, y = 50.4 },
    ["Deek Fizzlebizz"]          = { map = 1432, x = 45.8, y = 13.5 },
    ["Nogg"]                     = { map = 1454, x = 75.8, y = 25.4 },
    ["Franklin Lloyd"]           = { map = 1458, x = 76.3, y = 73.3 },
    ["Trixie Quikswitch"]        = { map = 1455, x = 67.6, y = 43.1 },
    ["Lilliam Sparkspindle"]     = { map = 1453, x = 62.2, y = 30.4 },
    ["Finbus Geargrind"]         = { map = 1431, x = 77.4, y = 48.5 },
    ["Roxxik"]                   = { map = 1454, x = 76.0, y = 25.1 },
    ["Springspindle Fizzlegear"] = { map = 1455, x = 68.5, y = 43.5 },
    ["Buzzek Bracketswing"]      = { map = 1446, x = 52.3, y = 27.7 },
    -- Specialization trainers / quest NPCs
    ["Tinkmaster Overspark"]     = { map = 1455, x = 69.8, y = 50.7 },
    ["Oglethorpe Obnoticus"]     = { map = 1434, x = 28.3, y = 76.3 },
    ["Melbin Powderfuse"]        = { map = 2548, x = 77.8, y = 50.9 },
    ["Nixx Sprocketspring"]      = { map = 1446, x = 52.5, y = 27.3 },
    ["Vazario Linkgrease"]       = { map = 1413, x = 62.7, y = 36.3 },
    -- Schematic and supply vendors
    ["Sovik"]                    = { map = 1454, x = 75.6, y = 25.2 },
    ["Gearcutter Cogspinner"]    = { map = 1455, x = 67.6, y = 43.0 },
    ["Xizzer Fizzbolt"]          = { map = 1452, x = 60.8, y = 38.5 },
    ["Kor'gar"]                  = { map = 2548, x = 77.6, y = 50.9 },
    ["Mazk Snipeshot"]           = { map = 1434, x = 28.5, y = 75.1 },
    ["Thrawn Boltar"]            = { map = 1426, x = 45.3, y = 51.5 },
    ["Aedi Thriceforged"]        = { map = 2521, x = 44.9, y = 44.2 },
  },

  recipes = {
    -- Apprentice
    { spell = 3918, name = "Rough Blasting Powder", item = 4357, skill = 1, -- verify item
      reagents = { R(2835, "Rough Stone", 1) },
      sources = T("Apprentice") },
    { spell = 3922, name = "Handful of Copper Bolts", item = 4359, skill = 30, -- verify item, skill
      reagents = { R(2840, "Copper Bar", 1) },
      sources = T("Apprentice") },
    { spell = 7430, name = "Arclight Spanner", item = 6219, skill = 50, -- verify item, skill
      reagents = { R(2840, "Copper Bar", 6) },
      sources = T("Apprentice") },
    { spell = 3923, name = "Rough Copper Bomb", item = 4360, skill = 30, -- verify item, skill
      reagents = { R(2840, "Copper Bar", 1), C(4359, "Handful of Copper Bolts", 1),
        C(4357, "Rough Blasting Powder", 2), R(2589, "Linen Cloth", 1) },
      sources = T("Apprentice") },
    -- Journeyman
    { spell = 3929, name = "Coarse Blasting Powder", item = 4364, skill = 75, -- verify item, skill
      reagents = { R(2836, "Coarse Stone", 1) },
      sources = T("Journeyman") },
    { spell = 3931, name = "Coarse Dynamite", item = 4365, skill = 75, -- verify item, skill
      reagents = { C(4364, "Coarse Blasting Powder", 3), R(2589, "Linen Cloth", 1) },
      sources = T("Journeyman") },
    { spell = 3973, name = "Silver Contact", item = 4404, skill = 90, -- verify item, skill
      reagents = { R(2842, "Silver Bar", 1) },
      sources = T("Journeyman") },
    { spell = 3934, name = "Flying Tiger Goggles", item = 4368, skill = 100, -- verify item, skill
      reagents = { R(2318, "Light Leather", 6), R(818, "Tigerseye", 2) },
      sources = T("Journeyman") },
    { spell = 3938, name = "Bronze Tube", item = 4371, skill = 105, -- verify item, skill
      reagents = { R(2841, "Bronze Bar", 2), V(2880, "Weak Flux", 1) },
      sources = T("Journeyman") },
    { spell = 3978, name = "Standard Scope", item = 4406, skill = 110, -- verify item, skill
      reagents = { C(4371, "Bronze Tube", 1), R(1206, "Moss Agate", 1) },
      sources = T("Journeyman") },
    { spell = 3945, name = "Heavy Blasting Powder", item = 4377, skill = 125, -- verify item, skill
      reagents = { R(2838, "Heavy Stone", 1) },
      sources = T("Journeyman") },
    { spell = 3942, name = "Whirring Bronze Gizmo", item = 4375, skill = 125, -- verify item, skill
      reagents = { R(2841, "Bronze Bar", 2), R(2592, "Wool Cloth", 1) },
      sources = T("Journeyman") },
    { spell = 3953, name = "Bronze Framework", item = 4382, skill = 145, -- verify item, skill
      reagents = { R(2841, "Bronze Bar", 2), R(2319, "Medium Leather", 1), R(2592, "Wool Cloth", 1) },
      sources = T("Journeyman") }, -- verify rank
    { spell = 3955, name = "Explosive Sheep", item = 4384, skill = 150, -- verify skill
      reagents = { C(4377, "Heavy Blasting Powder", 2), C(4375, "Whirring Bronze Gizmo", 1),
        C(4382, "Bronze Framework", 1), R(2592, "Wool Cloth", 2) },
      sources = T("Journeyman") }, -- verify rank
    -- Expert
    { spell = 12585, name = "Solid Blasting Powder", item = 10505, skill = 175, -- verify item, skill
      reagents = { R(7912, "Solid Stone", 2) },
      sources = T("Expert", "Not taught by Journeyman trainers.") },
    { spell = 12590, name = "Gyromatic Micro-Adjustor", item = 10498, skill = 175, -- verify item, skill
      reagents = { R(3859, "Steel Bar", 4) },
      sources = T("Expert") },
    { spell = 3962, name = "Iron Grenade", item = 4390, skill = 175, -- verify item, skill
      reagents = { R(3575, "Iron Bar", 1), C(4377, "Heavy Blasting Powder", 1), R(4306, "Silk Cloth", 1) },
      sources = T("Expert") },
    { spell = 12589, name = "Mithril Tube", item = 10559, skill = 195, -- verify item, skill
      reagents = { R(3860, "Mithril Bar", 3) },
      sources = T("Expert") },
    -- Artisan trainers (Buzzek Bracketswing / Kaylaena Springwhisper teach everything above 200)
    { spell = 12591, name = "Unstable Trigger", item = 10560, skill = 200, -- verify item, skill
      reagents = { R(3860, "Mithril Bar", 1), R(4338, "Mageweave Cloth", 1), C(10505, "Solid Blasting Powder", 1) },
      sources = T("Artisan") }, -- verify rank (guide: learned from the Artisan trainers at 200)
    { spell = 12599, name = "Mithril Casing", item = 10561, skill = 215, -- verify item, skill
      reagents = { R(3860, "Mithril Bar", 3) },
      sources = T("Artisan") }, -- verify rank
    { spell = 12619, name = "Hi-Explosive Bomb", item = 10562, skill = 235, -- verify item, skill
      reagents = { C(10561, "Mithril Casing", 2), C(10560, "Unstable Trigger", 1), C(10505, "Solid Blasting Powder", 2) },
      sources = T("Artisan", "Not taught by Expert trainers.") },
    { spell = 19788, name = "Dense Blasting Powder", item = 15992, skill = 250, -- verify item, skill
      reagents = { R(12365, "Dense Stone", 2) },
      sources = T("Artisan") },
    { spell = 19791, name = "Thorium Widget", item = 15994, skill = 260, recipeItem = 16042, -- verify item
      reagents = { R(12359, "Thorium Bar", 3), R(14047, "Runecloth", 1) },
      sources = sold(12000, THORIUM_VENDORS) },
    { spell = 19790, name = "Thorium Grenade", item = 15993, skill = 260, recipeItem = 16041, -- verify item
      reagents = { C(15994, "Thorium Widget", 1), R(12359, "Thorium Bar", 3),
        C(15992, "Dense Blasting Powder", 3), R(14047, "Runecloth", 3) },
      sources = sold(12000, THORIUM_VENDORS) },
    { spell = 19795, name = "Thorium Tube", item = 16000, skill = 275, recipeItem = 16047, -- verify item
      reagents = { R(12359, "Thorium Bar", 6) },
      sources = sold(16000, {
        { "Xizzer Fizzbolt", "Winterspring (Everlook)", "Both" },
        { "Kor'gar", "Riverglades (Powderfuse Port)", "Both" },
      }),
      note = "The schematic is bind on pickup in Forever." },
    { spell = 19800, name = "Thorium Shells", item = 15997, yields = 200, skill = 285, recipeItem = 16051, -- verify item, skill, yields
      reagents = { R(12359, "Thorium Bar", 2), C(15992, "Dense Blasting Powder", 1) },
      sources = { { type = "drop", note = "World drop" } } },
  },

  steps = {
    { type = "train", rank = "Apprentice", at = 0, reqLevel = 1, cost = 10 },
    { type = "note", at = 0,
      text = "Buy a Blacksmith Hammer from a Blacksmithing or Engineering supply vendor; most recipes need it." },
    { type = "craft", from = 1, to = 35, count = 56, spell = 3918,
      note = "Keep all of them for the bombs at 56." },
    { type = "craft", from = 35, to = 55, count = 28, spell = 3922,
      note = "Keep all 28 for the bombs." },
    { type = "craft", from = 55, to = 56, count = 1, spell = 7430, once = true,
      note = "A tool used by many recipes; keep it." },
    { type = "train", rank = "Journeyman", at = 50, reqLevel = 10, cost = 500 },
    { type = "craft", from = 56, to = 75, count = 28, spell = 3923,
      note = "Without Journeyman you may hit 75 early, so don't AFK-craft these." },
    { type = "craft", from = 75, to = 93, count = 27, spell = 3929,
      note = "Keep all 27 for the dynamite." },
    { type = "craft", from = 93, to = 97, count = 9, spell = 3931 },
    { type = "craft", from = 97, to = 105, count = 8, spell = 3973,
      note = "Stop at 105; the exact number depends on the dynamite.",
      alt = "Silver Bar expensive? Make 3, then Flying Tiger Goggles x5 from 100." },
    { type = "craft", from = 100, to = 105, count = 5, spell = 3934, optional = true,
      note = "Alternative to most of the Silver Contacts." },
    { type = "craft", from = 105, to = 125, count = 25, spell = 3938,
      note = "Keep 10 for the scopes. Weak Flux is sold by Engineering supply vendors. A few points short of 125 is fine." },
    { type = "craft", from = 125, to = 135, count = 10, spell = 3978,
      alt = "No (cheap) Moss Agate? Start on Heavy Blasting Powder instead." },
    { type = "craft", from = 135, to = 150, count = 40, spell = 3945,
      note = "Make these first. 30 go into the sheep at 160; keep 3 for the grenades at 193." },
    { type = "craft", from = 135, to = 150, count = 15, spell = 3942,
      note = "Needed for the sheep at 160." },
    { type = "train", rank = "Expert", at = 125, reqLevel = 20, cost = 5000 },
    { type = "craft", from = 150, to = 160, count = 15, spell = 3953,
      note = "Keep all 15 for the sheep; they may carry you past 160." },
    { type = "craft", from = 160, to = 175, count = 15, spell = 3955,
      note = "Keep 5 in case you pick Goblin Engineering at 200." },
    { type = "craft", from = 175, to = 193, count = 61, spell = 12585,
      note = "Learned from the Expert trainers. Keep them for the triggers (200) and bombs (238)." },
    { type = "craft", from = 193, to = 195, count = 1, spell = 12590, once = true,
      note = "Make this first; it's a tool for later recipes, so keep it." },
    { type = "craft", from = 193, to = 195, count = 3, spell = 3962,
      note = "Skip if the Micro-Adjustor already took you to 195." },
    { type = "craft", from = 195, to = 200, count = 6, spell = 12589,
      note = "Keep all 6 in case you pick Gnomish Engineering." },
    { type = "note", at = 200,
      text = "At 200 and level 30 you can choose Gnomish or Goblin Engineering (see the quests on the Training tab)." },
    { type = "train", rank = "Artisan", at = 200, reqLevel = 35, cost = 50000,
      note = "Buzzek Bracketswing (Gadgetzan) teaches the recipes above 200, so go at 200. Buy the Thorium Widget schematic first." },
    { type = "craft", from = 200, to = 215, count = 21, spell = 12591,
      note = "Keep 20 for the bombs at 238." },
    { type = "craft", from = 215, to = 238, count = 40, spell = 12599,
      note = "No skill gains past 225 without Artisan, so don't AFK. Keep all 40 for the bombs." },
    { type = "craft", from = 238, to = 250, count = 20, spell = 12619,
      note = "Taught by the Artisan trainers, not the Expert ones." },
    { type = "craft", from = 250, to = 260, count = 44, spell = 19788,
      note = "Keep them; grenades and shells use them." },
    { type = "recipe", spell = 19791, recipeItem = 16042, name = "Schematic: Thorium Widget", at = 260,
      note = "Sovik (Orgrimmar) or Gearcutter Cogspinner (Ironforge); easiest to buy before heading to Tanaris." },
    { type = "craft", from = 260, to = 280, count = 20, spell = 19791,
      alt = "On a PvP ruleset: 10 Thorium Widgets + 10 Thorium Grenades instead." },
    { type = "recipe", spell = 19790, recipeItem = 16041, name = "Schematic: Thorium Grenade", at = 260, optional = true,
      note = "Only worth it on a PvP ruleset; same vendors as the widget." },
    { type = "craft", from = 260, to = 280, count = 10, spell = 19790, optional = true,
      note = "PvP alternative: replaces 10 of the 20 widgets." },
    { type = "craft", from = 280, to = 286, count = 8, spell = 19791,
      alt = "Grenades selling well? About 8 more widgets and 8 more grenades to 290, then only 12 Thorium Tubes." },
    { type = "recipe", spell = 19795, recipeItem = 16047, name = "Schematic: Thorium Tube", at = 275, doneAt = 286,
      note = "Bind on pickup in Forever: Xizzer Fizzbolt (Everlook) or Kor'gar (Riverglades)." },
    { type = "craft", from = 286, to = 300, count = 15, spell = 19795,
      note = "Yellow from 295; make a few more if needed.",
      alt = "Have the world-drop Schematic: Thorium Shells? Make 14 Thorium Shells instead (200 per craft)." },
  },

  quests = {
    -- Gnomish Engineering (Alliance)
    { id = 3632, name = "Gnome Engineering", chain = "Gnomish", faction = "Alliance",
      npc = "Springspindle Fizzlegear", zone = "Ironforge", reqSkill = 200, reqLevel = 30,
      note = "Gnomish chain: hand it in to Tinkmaster Overspark in Tinker Town." },
    { id = 3640, name = "Gnomish: The Pledge of Secrecy", chain = "Gnomish", faction = "Alliance",
      npc = "Tinkmaster Overspark", zone = "Ironforge (Tinker Town)", reqSkill = 200, reqLevel = 30,
      note = "Use Overspark's Pledge of Secrecy from your bags to complete it." },
    { id = 3641, name = "Gnomish: Show Your Work", chain = "Gnomish", faction = "Alliance",
      npc = "Tinkmaster Overspark", zone = "Ironforge (Tinker Town)", reqSkill = 200, reqLevel = 30,
      note = "Bring 6 Mithril Tube, 1 Accurate Scope, 2 Advanced Target Dummy. Schematic: Accurate Scope from Mazk Snipeshot in Booty Bay." },
    -- Gnomish Engineering (Horde)
    { id = 3637, name = "Gnome Engineering", chain = "Gnomish", faction = "Horde",
      npc = "Tinkerwiz", zone = "The Barrens (Ratchet)", reqSkill = 200, reqLevel = 30,
      note = "Gnomish chain: take the boat to Booty Bay and hand it in to Oglethorpe Obnoticus." },
    { id = 3642, name = "Gnomish: The Pledge of Secrecy", chain = "Gnomish", faction = "Horde",
      npc = "Oglethorpe Obnoticus", zone = "Stranglethorn Vale (Booty Bay)", reqSkill = 200, reqLevel = 30,
      note = "Use Oglethorpe's Pledge of Secrecy from your bags to complete it." },
    { id = 3643, name = "Gnomish: Show Your Work", chain = "Gnomish", faction = "Horde",
      npc = "Oglethorpe Obnoticus", zone = "Stranglethorn Vale (Booty Bay)", reqSkill = 200, reqLevel = 30,
      note = "Bring 6 Mithril Tube, 1 Accurate Scope, 2 Advanced Target Dummy. Schematic: Accurate Scope from Mazk Snipeshot in Booty Bay." },
    -- Goblin Engineering
    { id = 3633, name = "Goblin Engineering", chain = "Goblin", faction = "Both", -- verify faction
      npc = "Tinkerwiz", zone = "The Barrens (Ratchet)", reqSkill = 200, reqLevel = 30,
      note = "Goblin chain: hand it in to Nixx Sprocketspring in Gadgetzan." },
    { id = 3638, name = "Goblin: The Pledge of Secrecy", chain = "Goblin", faction = "Both",
      npc = "Nixx Sprocketspring", zone = "Tanaris (Gadgetzan)", reqSkill = 200, reqLevel = 30,
      note = "Use Nixx's Pledge of Secrecy from your bags to complete it." },
    { id = 3639, name = "Goblin: Show Your Work", chain = "Goblin", faction = "Both",
      npc = "Nixx Sprocketspring", zone = "Tanaris (Gadgetzan)", reqSkill = 200, reqLevel = 30,
      note = "Bring 20 Big Iron Bomb, 20 Solid Dynamite, 5 Explosive Sheep. To switch specs later you must unlearn Engineering and re-level it." },
  },
})
