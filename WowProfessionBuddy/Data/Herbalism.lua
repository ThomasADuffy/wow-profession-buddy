-- Herbalism 1-300 for WoW Forever.
-- Route based on https://www.wow-professions.com/forever/herbalism-leveling-guide and
-- /forever/herbalism-trainers (guide content (c) WoW-Professions.com, credited in README).
-- Herb, quest and spell IDs from the guide's Wowhead links. NPC locations from the trainers page and
-- wow-professions.com NPC pages; Apothecary Zamah's location is not from the guide ("-- verify").
-- The guide's route maps are images, so gather steps name the zone only.
local _, ns = ...

local ALL = { "Apprentice", "Journeyman", "Expert", "Artisan" } -- these trainers teach 1-300

ns.Data:Register({
  name = "Herbalism",
  skillLine = 182,
  icon = "Interface\\Icons\\Trade_Herbalism",
  gathering = true,

  ranks = {
    { name = "Apprentice", min = 1,   max = 75,  reqSkill = 0,   reqLevel = 1, cost = 10,
      note = "On Zephras Isle you can skip the trainer: the quest Harvesting Windstones rewards Wild Harvest, which teaches Herbalism." },
    { name = "Journeyman", min = 75,  max = 150, reqSkill = 50,  reqLevel = 1, cost = 500,
      note = "Junior trainers in the starting areas stop at 75; visit a full trainer before leaving." },
    { name = "Expert",     min = 150, max = 225, reqSkill = 125, reqLevel = 1, cost = 5000 },
    { name = "Artisan",    min = 225, max = 300, reqSkill = 200, reqLevel = 1, cost = 50000,
      note = "Train it before heading to Tanaris / Searing Gorge; there is no trainer there." },
  },

  trainers = {
    -- Junior trainers (1-75)
    { rank = "Apprentice", name = "Zor'la", zone = "Durotar (Valley of Trials)", faction = "Horde" },
    { rank = "Apprentice", name = "Garan Sunstrider", zone = "Mulgore (Camp Narache)", faction = "Horde" },
    { rank = "Apprentice", name = "Florence Nightshade", zone = "Tirisfal Glades (Deathknell)", faction = "Horde" },
    { rank = "Apprentice", name = "Emrys Flintbeard", zone = "Dun Morogh", faction = "Alliance" },
    { rank = "Apprentice", name = "Nancy Songflower", zone = "Elwynn Forest", faction = "Alliance" },
    { rank = "Apprentice", name = "Eleyna Duskbreeze", zone = "Teldrassil (Aldrassil, Shadowglen)", faction = "Alliance" },
    -- Full trainers (1-300)
    { rank = ALL, name = "Jandi", zone = "Orgrimmar (The Drag)", faction = "Horde" },
    { rank = ALL, name = "Komin Winterhoof", zone = "Thunder Bluff", faction = "Horde" },
    { rank = ALL, name = "Martha Alliestar", zone = "Undercity (The Apothecarium)", faction = "Horde" },
    { rank = ALL, name = "Mishiki", zone = "Durotar (Sen'jin Village)", faction = "Horde" },
    { rank = ALL, name = "Ruw", zone = "Feralas (Camp Mojache)", faction = "Horde" },
    { rank = ALL, name = "Aranae Venomblood", zone = "Hillsbrad Foothills (Tarren Mill)", faction = "Horde" },
    { rank = ALL, name = "Angrun", zone = "Stranglethorn Vale (Grom'gol Base Camp)", faction = "Horde" },
    { rank = ALL, name = "Faruza", zone = "Tirisfal Glades (Brill)", faction = "Horde" },
    { rank = ALL, name = "Malvor", zone = "Moonglade (Nighthaven)", faction = "Both" },
    { rank = ALL, name = "Flora Silverwind", zone = "Stranglethorn Vale (Booty Bay)", faction = "Both" },
    { rank = ALL, name = "Halassa Fernbreeze", zone = "Zephras Isle (Shen'dar Village)", faction = "Both" },
    { rank = ALL, name = "Syriel Nightrain", zone = "Zephras Isle (Valanaar)", faction = "Both" },
    { rank = ALL, name = "Firodren Mooncaller", zone = "Darnassus (The Temple Gardens)", faction = "Alliance" },
    { rank = ALL, name = "Reyna Stonebranch", zone = "Ironforge (The Great Forge)", faction = "Alliance" },
    { rank = ALL, name = "Shylamiir", zone = "Stormwind City (The Park)", faction = "Alliance" },
    { rank = ALL, name = "Tannysa", zone = "Stormwind City (Mage Quarter)", faction = "Alliance" },
    { rank = ALL, name = "Cylania Rootstalker", zone = "Ashenvale (Silverwind Refuge)", faction = "Alliance" },
    { rank = ALL, name = "Edward Egan", zone = "Alterac Mountains", faction = "Alliance" },
    { rank = ALL, name = "Brant Jasperbloom", zone = "Dustwallow Marsh (Theramore Isle)", faction = "Alliance" },
    { rank = ALL, name = "Kali Healtouch", zone = "Loch Modan (Thelsamar)", faction = "Alliance" },
    { rank = ALL, name = "Alma Jainrose", zone = "Redridge Mountains (Lakeshire)", faction = "Alliance" },
    { rank = ALL, name = "Malorne Bladeleaf", zone = "Teldrassil (Dolanaar)", faction = "Alliance" },
    { rank = ALL, name = "Telurinon Moonshadow", zone = "Wetlands (Menethil Harbor)", faction = "Alliance" },
    -- Named in the guide's Elwynn Forest list but not on the trainers page
    { rank = ALL, name = "Herbalist Pomeroy", zone = "Elwynn Forest", faction = "Alliance" }, -- verify ranks taught
  },

  npcs = {
    ["Zor'la"]               = { map = 1411, x = 42.7, y = 67.4 },
    ["Garan Sunstrider"]     = { map = 1412, x = 44.2, y = 78.0 },
    ["Florence Nightshade"]  = { map = 1420, x = 32.4, y = 65.3 },
    ["Emrys Flintbeard"]     = { map = 1426, x = 28.8, y = 66.4 },
    ["Nancy Songflower"]     = { map = 1429, x = 52.2, y = 43.4 },
    ["Eleyna Duskbreeze"]    = { map = 1438, x = 59.8, y = 41.4 },
    ["Jandi"]                = { map = 1454, x = 55.5, y = 39.7 },
    ["Komin Winterhoof"]     = { map = 1456, x = 50.0, y = 40.1 },
    ["Martha Alliestar"]     = { map = 1458, x = 54.1, y = 49.7 },
    ["Mishiki"]              = { map = 1411, x = 55.5, y = 75.1 },
    ["Ruw"]                  = { map = 1444, x = 76.0, y = 43.3 },
    ["Aranae Venomblood"]    = { map = 1424, x = 61.7, y = 19.6 },
    ["Malvor"]               = { map = 1450, x = 45.5, y = 47.0 },
    ["Angrun"]               = { map = 1434, x = 32.2, y = 27.5 },
    ["Flora Silverwind"]     = { map = 1434, x = 27.7, y = 77.8 },
    ["Faruza"]               = { map = 1420, x = 59.8, y = 52.2 },
    ["Halassa Fernbreeze"]   = { map = 2521, x = 43.0, y = 43.5 },
    ["Syriel Nightrain"]     = { map = 2521, x = 57.9, y = 75.5 },
    ["Firodren Mooncaller"]  = { map = 1457, x = 47.9, y = 68.6 },
    ["Reyna Stonebranch"]    = { map = 1455, x = 55.7, y = 59.0 },
    ["Shylamiir"]            = { map = 1453, x = 31.4, y = 63.0 },
    ["Tannysa"]              = { map = 1453, x = 54.4, y = 84.0 },
    ["Cylania Rootstalker"]  = { map = 1440, x = 50.6, y = 67.2 },
    ["Edward Egan"]          = { map = 1416, x = 18.4, y = 63.2 },
    ["Brant Jasperbloom"]    = { map = 1445, x = 64.0, y = 47.6 },
    ["Kali Healtouch"]       = { map = 1432, x = 36.5, y = 48.3 },
    ["Alma Jainrose"]        = { map = 1433, x = 16.7, y = 45.7 },
    ["Malorne Bladeleaf"]    = { map = 1438, x = 57.7, y = 60.6 },
    ["Telurinon Moonshadow"] = { map = 1437, x = 8.1,  y = 56.0 },
    ["Herbalist Pomeroy"]    = { map = 1429, x = 39.9, y = 48.4 },
    ["Apothecary Zamah"]     = { map = 1456, x = 22.8, y = 20.9 }, -- verify (not from the guide)
  },

  recipes = {},

  steps = {
    { type = "train", rank = "Apprentice", at = 0, reqLevel = 1, cost = 10 },
    { type = "note", at = 0,
      text = "Turn on Find Herbs (spell 2383) from the Professions window; tracking switches off when you die, and you can't track herbs and ore at once." },
    { type = "note", at = 0,
      text = "Optional skill boosts: Enchant Gloves - Herbalism (+2) / Advanced Herbalism (+5), Herbalist's Gloves (+5, world drop), "
        .. "Apothecary Gloves (+2, Horde quest Serpentbloom), Goldthorn Tea (+15, Cooking 175 recipe from Henry Stern in Razorfen Downs)." },
    { type = "gather", from = 1, to = 70, faction = "Horde", zone = "Durotar / Mulgore / Tirisfal Glades / Zephras Isle",
      text = "Peacebloom and Silverleaf; Earthroot from 15. Any starting zone works.",
      note = "Herbs respawn fast; just loop and pick what you see.",
      alt = "On Zephras Isle, take Wild Harvest from the quest Harvesting Windstones (Thendal Village) to learn Herbalism." },
    { type = "gather", from = 1, to = 70, faction = "Alliance", zone = "Elwynn Forest / Dun Morogh / Teldrassil / Zephras Isle",
      text = "Peacebloom and Silverleaf; Earthroot from 15. Any starting zone works.",
      note = "Herbs respawn fast; just loop and pick what you see.",
      alt = "On Zephras Isle, take Wild Harvest from the quest Harvesting Windstones (Thendal Village) to learn Herbalism." },
    { type = "train", rank = "Journeyman", at = 50, reqLevel = 1, cost = 500 },
    { type = "gather", from = 70, to = 115, faction = "Horde", zone = "Silverpine Forest", -- verify faction split (guide lists all three zones without factions)
      text = "Mageroyal and Briarthorn; Stranglekelp from 85.",
      note = "Small loops in the southern half of the zone respawn fast enough.",
      alt = "Darkshore or Loch Modan work too if you can get there." },
    { type = "gather", from = 70, to = 115, faction = "Alliance", zone = "Darkshore / Loch Modan", -- verify faction split
      text = "Mageroyal and Briarthorn; Stranglekelp from 85.",
      note = "Darkshore has the most herbs; Loch Modan is an easy loop with a trainer (Kali Healtouch) in Thelsamar.",
      alt = "Silverpine Forest has a fast-respawning loop in its southern part." },
    { type = "gather", from = 115, to = 170, zone = "Hillsbrad Foothills",
      text = "Bruiseweed, Wild Steelbloom, Stranglekelp; Kingsblood from 125, Liferoot from 150.",
      note = "Horde can train Expert from Aranae Venomblood in Tarren Mill.",
      alt = "Stonetalon Mountains: three good areas (mobs ~14-15, ~25, and a crowded one with more Kingsblood once you're past 125)." },
    { type = "train", rank = "Expert", at = 125, reqLevel = 1, cost = 5000 },
    { type = "gather", from = 170, to = 205, zone = "Stranglethorn Vale / Arathi Highlands",
      text = "Kingsblood, Liferoot, Fadeleaf, Goldthorn; Khadgar's Whisker from 185.",
      note = "Train Artisan at 200 before moving on: Flora Silverwind in Booty Bay, or Angrun in Grom'gol (Horde)." },
    { type = "train", rank = "Artisan", at = 200, reqLevel = 1, cost = 50000 },
    { type = "gather", from = 205, to = 230, zone = "Tanaris / Searing Gorge",
      text = "Purple Lotus and Firebloom.",
      note = "No trainer in either zone, so have Artisan before you go." },
    { type = "gather", from = 230, to = 270, zone = "The Hinterlands",
      text = "Sungrass, Purple Lotus, Golden Sansam; Ghost Mushroom from 245.",
      note = "A cave in the zone is full of Ghost Mushrooms once you reach 245." },
    { type = "gather", from = 270, to = 300, zone = "Felwood",
      text = "Sungrass, Gromsblood, Golden Sansam, Dreamfoil, Mountain Silversage, Plaguebloom." },
  },

  quests = {
    { id = 93552, name = "Harvesting Windstones", zone = "Zephras Isle (Thendal Village)", faction = "Both",
      reqSkill = 0, reqLevel = 1, -- verify reqLevel
      note = "Early starting-area quest; choose Wild Harvest (item 247841) as the reward to learn Herbalism without a trainer." },
    { id = 962, name = "Serpentbloom", npc = "Apothecary Zamah", zone = "Thunder Bluff", faction = "Horde",
      note = "Optional: rewards Apothecary Gloves (+2 Herbalism). The herbs are in Wailing Caverns." },
  },
})
