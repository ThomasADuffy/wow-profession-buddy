-- Mining 1-300 for WoW Forever.
-- Route based on https://www.wow-professions.com/forever/mining-leveling-guide and
-- /forever/mining-trainers (guide content (c) WoW-Professions.com, credited in README).
-- Mining is levelled by gathering ("gather" steps, one main zone per range and faction with the
-- guide's other zones as alternatives). The guide's optional smelting shortcut to 175 is included
-- as optional craft steps (they never become the current step and add nothing to the shopping list).
-- Smelting spell IDs, ore IDs, quest IDs and the Mining Pick ID come from the guide's Wowhead links.
-- Bar item IDs (the crafted items) are the classic ones, not linked in the guide: "-- verify".
local _, ns = ...

local ALL = { "Apprentice", "Journeyman", "Expert", "Artisan" } -- "Mining Trainers (1-300)"

local function R(id, name, n) return { id = id, name = name, n = n } end
local function C(id, name, n) return { id = id, name = name, n = n, crafted = true } end
local function trainer(at) return { { type = "trainer", note = "Learn from a Mining trainer at skill " .. at .. "." } } end

ns.Data:Register({
  name = "Mining",
  skillLine = 186,
  icon = "Interface\\Icons\\Trade_Mining",
  gathering = true,

  ranks = {
    { name = "Apprentice", min = 1,   max = 75,  reqSkill = 0,   reqLevel = 1, cost = 10,
      note = "On Zephras Isle you can skip the trainer: pick Mining for Dummies as the reward of "
        .. "Harvesting Windstones in Thendal Village. Mining has no level requirement." },
    { name = "Journeyman", min = 75,  max = 150, reqSkill = 50,  reqLevel = 1, cost = 500,
      note = "Junior Mining Trainers in the starting areas only teach up to 75." },
    { name = "Expert",     min = 150, max = 225, reqSkill = 125, reqLevel = 1, cost = 5000 },
    { name = "Artisan",    min = 225, max = 300, reqSkill = 200, reqLevel = 1, cost = 50000 },
  },

  tools = {
    { id = 2901, name = "Mining Pick", vendor = true,
      note = "Keep one in your bags (no need to equip it). Sold by the Mining Supplier near most trainers." },
  },

  trainers = {
    -- Junior Mining Trainers (1-75)
    { rank = "Apprentice", name = "Norzsh", zone = "Durotar (Valley of Trials)", faction = "Horde" },
    { rank = "Apprentice", name = "Vartha Rockmane", zone = "Mulgore (Camp Narache)", faction = "Horde" },
    { rank = "Apprentice", name = "Walter Mason", zone = "Tirisfal Glades (Deathknell)", faction = "Horde" },
    { rank = "Apprentice", name = "Sally Swiftwrench", zone = "Dun Morogh", faction = "Alliance" },
    { rank = "Apprentice", name = "Kelsey Fargo", zone = "Elwynn Forest", faction = "Alliance" },
    { rank = "Apprentice", name = "Fanorran Stilloak", zone = "Teldrassil (Aldrassil, Shadowglen)", faction = "Alliance" },
    -- Mining Trainers (1-300)
    { rank = ALL, name = "Makaru", zone = "Orgrimmar (Valley of Honor)", faction = "Horde" },
    { rank = ALL, name = "Brek Stonehoof", zone = "Thunder Bluff", faction = "Horde" },
    { rank = ALL, name = "Brom Killian", zone = "Undercity (War Quarter)", faction = "Horde" },
    { rank = ALL, name = "Krunn", zone = "Durotar (Razor Hill)", faction = "Horde" },
    { rank = ALL, name = "Johan Focht", zone = "Silverpine Forest (The Sepulcher)", faction = "Horde" },
    { rank = ALL, name = "Grungle", zone = "Riverglades (Powderfuse Port)", faction = "Both" },
    { rank = ALL, name = "Pikkle", zone = "Tanaris (Gadgetzan)", faction = "Both" },
    { rank = ALL, name = "Halavuul Cragwind", zone = "Zephras Isle (Valanaar)", faction = "Both" },
    { rank = ALL, name = "Messana Crestwind", zone = "Zephras Isle (Shen'dar Village)", faction = "Both" },
    { rank = ALL, name = "Geofram Bouldertoe", zone = "Ironforge (The Great Forge)", faction = "Alliance" },
    { rank = ALL, name = "Gelman Stonehand", zone = "Stormwind City (Dwarven District)", faction = "Alliance" },
    { rank = ALL, name = "Kurdram Stonehammer", zone = "Darkshore (Auberdine)", faction = "Alliance" },
    { rank = ALL, name = "Dank Drizzlecut", zone = "Dun Morogh (Gol'Bolar Quarry)", faction = "Alliance" },
    { rank = ALL, name = "Yarr Hammerstone", zone = "Dun Morogh (Steelgrill's Depot)", faction = "Alliance" },
    { rank = ALL, name = "Matt Johnson", zone = "Duskwood (Darkshire)", faction = "Alliance" },
    { rank = ALL, name = "Brock Stoneseeker", zone = "Loch Modan (Thelsamar)", faction = "Alliance" },
  },

  npcs = {
    -- Junior trainers
    ["Norzsh"]              = { map = 1411, x = 40.5, y = 68.1 },
    ["Vartha Rockmane"]     = { map = 1412, x = 44.3, y = 78.4 },
    ["Walter Mason"]        = { map = 1420, x = 32.2, y = 65.8 },
    ["Sally Swiftwrench"]   = { map = 1426, x = 28.8, y = 67.8 },
    ["Kelsey Fargo"]        = { map = 1429, x = 47.2, y = 32.2 },
    ["Fanorran Stilloak"]   = { map = 1438, x = 58.2, y = 41.5 },
    -- Trainers 1-300
    ["Makaru"]              = { map = 1454, x = 73.1, y = 26.3 },
    ["Brek Stonehoof"]      = { map = 1456, x = 34.5, y = 57.7 },
    ["Brom Killian"]        = { map = 1458, x = 56.0, y = 37.1 },
    ["Krunn"]               = { map = 1411, x = 51.9, y = 40.9 },
    ["Johan Focht"]         = { map = 1421, x = 43.4, y = 40.5 },
    ["Grungle"]             = { map = 2548, x = 77.8, y = 52.0 },
    ["Pikkle"]              = { map = 1446, x = 51.1, y = 28.1 },
    ["Halavuul Cragwind"]   = { map = 2521, x = 65.5, y = 80.5 },
    ["Messana Crestwind"]   = { map = 2521, x = 44.8, y = 44.5 },
    ["Geofram Bouldertoe"]  = { map = 1455, x = 50.2, y = 26.1 },
    ["Gelman Stonehand"]    = { map = 1453, x = 59.1, y = 37.8 },
    ["Kurdram Stonehammer"] = { map = 1439, x = 38.2, y = 41.0 },
    ["Dank Drizzlecut"]     = { map = 1426, x = 69.3, y = 55.3 },
    ["Yarr Hammerstone"]    = { map = 1426, x = 50.0, y = 50.3 },
    ["Matt Johnson"]        = { map = 1431, x = 74.2, y = 49.6 },
    ["Brock Stoneseeker"]   = { map = 1432, x = 37.2, y = 47.8 },
  },

  -- Smelting (optional shortcut). Crafted bar IDs are classic IDs.
  recipes = {
    { spell = 2657, name = "Smelt Copper", item = 2840, skill = 1, -- verify item
      reagents = { R(2770, "Copper Ore", 1) },
      sources = { { type = "trainer", rank = "Apprentice", note = "Learned together with Mining." } } },
    { spell = 3304, name = "Smelt Tin", item = 3576, skill = 65, -- verify item
      reagents = { R(2771, "Tin Ore", 1) },
      sources = trainer(65) },
    { spell = 2659, name = "Smelt Bronze", item = 2841, yields = 2, skill = 65, -- verify item, yields, skill
      reagents = { C(2840, "Copper Bar", 1), C(3576, "Tin Bar", 1) }, -- verify bar IDs
      sources = trainer(65) }, -- verify skill
    { spell = 2658, name = "Smelt Silver", item = 2842, skill = 75, -- verify item, skill
      reagents = { R(2775, "Silver Ore", 1) },
      sources = trainer(75) }, -- verify skill
    { spell = 3307, name = "Smelt Iron", item = 3575, skill = 125, -- verify item
      reagents = { R(2772, "Iron Ore", 1) },
      sources = trainer(125) },
    { spell = 3308, name = "Smelt Gold", item = 3577, skill = 155, -- verify item
      reagents = { R(2776, "Gold Ore", 1) },
      sources = trainer(155) },
  },

  steps = {
    { type = "train", rank = "Apprentice", at = 0, reqLevel = 1, cost = 10,
      note = "Buy a Mining Pick too. Turn on Find Minerals (Professions window); it switches off when you die." },
    { type = "note", at = 0,
      text = "Optional shortcut: buy ore on the Auction House and smelt most of the way to 175 "
        .. "(about 140 Copper, 70 Tin, 43 Silver, 20 Iron, 25 Gold Ore). Smelting steps below are marked optional; "
        .. "you still have to mine 120-125 and 138-155." },

    -- 1-65: Copper
    { type = "gather", from = 1, to = 65, zone = "Durotar", faction = "Horde",
      text = "Copper Veins: one or two laps around the zone, smelting at Razor Hill after each lap.",
      alt = "Mulgore (camp in the Copper cave, forge at Bael'dun Digsite), Tirisfal Glades (smelt in Brill) or Zephras Isle." },
    { type = "gather", from = 1, to = 65, zone = "Elwynn Forest", faction = "Alliance",
      text = "Copper Veins: go back and forth along the route; the cave respawns fast if you can clear it. Smelt in Goldshire.",
      alt = "Dun Morogh (loops, smelt in Kharanos), Teldrassil (two fast-respawn caves, forge in Darnassus) or Zephras Isle." },
    { type = "craft", from = 1, to = 65, count = 140, spell = 2657, optional = true,
      note = "Keep 70 Copper Bars for Bronze later." },
    { type = "train", rank = "Journeyman", at = 50, reqLevel = 1, cost = 500 },

    -- 65-125: Tin and Silver
    { type = "craft", from = 65, to = 75, count = 70, spell = 3304, optional = true,
      note = "Turns grey at 75, but smelt all 70: the Tin Bars are needed for Bronze." },
    { type = "gather", from = 65, to = 125, zone = "Wetlands", faction = "Alliance", level = "mobs ~20",
      text = "Tin and Silver Veins: the cave full of Tin and Incendicite veins with a very fast respawn.",
      note = "Mobs respawn fast in Forever, so outlevel them. Tin from 65, Silver from 75; smelt leftover Copper/Tin into Bronze before 105.",
      alt = "Westfall cave (mobs 13-15), Ashenvale route, or Hillsbrad Foothills." },
    { type = "gather", from = 65, to = 125, zone = "Silverpine Forest", faction = "Horde", level = "mobs 21-22",
      text = "Tin and Silver Veins: a cave with 3 vein spots that respawn in about 2 minutes.",
      note = "Mobs respawn fast in Forever, so outlevel them. Tin from 65, Silver from 75; smelt leftover Copper/Tin into Bronze before 105.",
      alt = "Hillsbrad Foothills route (popular), The Barrens (mobs 22-26), Stonetalon Mountains or Ashenvale." },
    { type = "craft", from = 75, to = 105, count = 70, spell = 2659, optional = true,
      note = "Uses the 70 Copper and 70 Tin Bars; you'll end around 100-110." },
    { type = "craft", from = 105, to = 120, count = 43, spell = 2658, optional = true,
      note = "Check Silver Ore vs Silver Bar prices first. Mine 120-125: Silver rarely gives points past 120." },
    { type = "note", at = 120,
      text = "+5 Mining (Enchant Gloves - Advanced Mining or Goblin Mining Helmet) lets you mine Iron Deposits from 120." },
    { type = "train", rank = "Expert", at = 125, reqLevel = 1, cost = 5000 },

    -- 125-175: Iron and Gold
    { type = "craft", from = 125, to = 138, count = 20, spell = 3307, optional = true,
      note = "No smelt gives points from 140 to 155, so mine Iron Deposits until 155." },
    { type = "gather", from = 125, to = 175, zone = "Riverglades",
      text = "Iron Deposits (Gold Veins from 155): the zone is full of Iron; best with a mount or a higher-level character.",
      alt = "Thousand Needles (safest around level 30), Arathi Highlands (4 caves, low levels skip them) or Desolace." },
    { type = "craft", from = 155, to = 175, count = 25, spell = 3308, optional = true,
      note = "A point every smelt until 170; 25 Gold Ore usually reaches about 177. Compare Gold Ore and Gold Bar prices." },
    { type = "train", rank = "Artisan", at = 200, reqLevel = 1, cost = 50000,
      note = "Needed to go past 225." },

    -- 175-245: Mithril and Truesilver
    { type = "gather", from = 175, to = 245, zone = "The Hinterlands",
      text = "Mithril Deposits (Truesilver from 230).",
      note = "Lower levels should skip the red part of the route (level 62 elites) and maybe the marked cave.",
      alt = "Tanaris (players below 60 should skip the 4 marked caves)." },

    -- 245-275: Small Thorium
    { type = "gather", from = 245, to = 275, zone = "Un'Goro Crater",
      text = "Small Thorium Veins plus Mithril and Truesilver; 2-3 veins in each of the two marked caves.",
      note = "Lower levels may want to skip the southern cave.",
      alt = "Blasted Lands (level 60 with good gear or stealth; Alliance can't mine in the Garrison Armory) or Felwood." },

    -- 275-300: Rich Thorium
    { type = "gather", from = 275, to = 300, zone = "Un'Goro Crater",
      text = "Rich and Small Thorium Veins: nearly the same loop as before, now including Rich Thorium.",
      alt = "Eastern Plaguelands (elites on part of the route), Winterspring (caves and a gorge with elites) or Burning Steppes (level 50 mobs in caves)." },
  },

  quests = {
    { id = 93552, name = "Harvesting Windstones", zone = "Zephras Isle (Thendal Village)", faction = "Both",
      note = "Early starting-area quest; choose Mining for Dummies as the reward to learn Mining." },
    { id = 96015, name = "A Miner Problem", zone = "Riverglades", faction = "Both", -- verify faction
      note = "Rewards Twilight Mine Light (+4 Mining)." },
  },
})
