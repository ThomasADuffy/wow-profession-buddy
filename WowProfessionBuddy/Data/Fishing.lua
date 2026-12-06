-- Fishing 1-300 for WoW Forever.
-- Route based on https://www.wow-professions.com/forever/fishing-leveling-guide and
-- /forever/fishing-trainers (guide content (c) WoW-Professions.com, credited in README).
local _, ns = ...

local AJ = { "Apprentice", "Journeyman" } -- these trainers teach 1-150

ns.Data:Register({
  name = "Fishing",
  skillLine = 356,
  icon = "Interface\\Icons\\Trade_Fishing",
  gathering = true,

  ranks = {
    { name = "Apprentice", min = 1,   max = 75,  reqSkill = 0,   reqLevel = 1,  cost = 100 },
    { name = "Journeyman", min = 75,  max = 150, reqSkill = 50,  reqLevel = 10, cost = 500 },
    { name = "Expert",     min = 150, max = 225, reqSkill = 125, reqLevel = 20, cost = 10000,
      via = "book", item = 16083, itemName = "Expert Fishing - The Bass and You",
      npcs = { { name = "Old Man Heming", zone = "Stranglethorn Vale (Booty Bay)", faction = "Both" } },
      note = "Also on the Auction House. Buy Bright Baubles from him while you're there." },
    { name = "Artisan",    min = 225, max = 300, reqSkill = 225, reqLevel = 35,
      via = "quest", quest = 6607,
      npcs = { { name = "Nat Pagle", zone = "Dustwallow Marsh (Tidefury Cove)", faction = "Both" } },
      note = "Nat Pagle, Angler Extreme: catch 4 quest fish (Stranglethorn west coast, Desolace coast, "
        .. "Swamp of Sorrows Misty Reed Strand, Feralas Verdantis River - use a lure there)." },
  },

  tools = {
    { id = 6256, name = "Fishing Pole", vendor = true, note = "Equip it to fish." },
    { id = 6529, name = "Shiny Bauble", n = 5, vendor = true, to = 150, note = "Lure; apply it to your pole." },
    { id = 6532, name = "Bright Baubles", n = 10, vendor = true, from = 150,
      note = "Needed from 150 so fish don't get away. Old Man Heming in Booty Bay sells them." },
  },

  trainers = {
    { rank = AJ, name = "Lumak", zone = "Orgrimmar (Valley of Honor)", faction = "Horde" },
    { rank = AJ, name = "Kah Mistrunner", zone = "Thunder Bluff", faction = "Horde" },
    { rank = AJ, name = "Armand Cromwell", zone = "Undercity (Magic Quarter)", faction = "Horde" },
    { rank = AJ, name = "Kil'Hiwana", zone = "Ashenvale (Zoram'gar Outpost)", faction = "Horde" },
    { rank = AJ, name = "Lui'Mala", zone = "Desolace (Shadowprey Village)", faction = "Horde" },
    { rank = AJ, name = "Lau'Tiki", zone = "Durotar (Sen'jin Village)", faction = "Horde" },
    { rank = AJ, name = "Uthan Stillwater", zone = "Mulgore (Stonebull Lake)", faction = "Horde" },
    { rank = AJ, name = "Katoom the Angler", zone = "The Hinterlands (Revantusk Village)", faction = "Horde" },
    { rank = AJ, name = "Clyde Kellen", zone = "Tirisfal Glades (Brightwater Lake)", faction = "Horde" },
    { rank = AJ, name = "Krix", zone = "Riverglades (Powderfuse Port)", faction = "Both" },
    { rank = AJ, name = "Myizz Luckycatch", zone = "Stranglethorn Vale (Booty Bay)", faction = "Both" },
    { rank = AJ, name = "Baelann Swiftcurrent", zone = "Zephras Isle (Valanaar)", faction = "Both" },
    { rank = AJ, name = "Fenn Fairweather", zone = "Zephras Isle (Shen'dar Village)", faction = "Both" },
    { rank = AJ, name = "Astaia", zone = "Darnassus (Tradesmen's Terrace)", faction = "Alliance" },
    { rank = AJ, name = "Grimnur Stonebrand", zone = "Ironforge (The Forlorn Cavern)", faction = "Alliance" },
    { rank = AJ, name = "Arnold Leland", zone = "Stormwind City (The Canals)", faction = "Alliance" },
    { rank = AJ, name = "Paxton Ganter", zone = "Dun Morogh (Iceflow Lake)", faction = "Alliance" },
    { rank = AJ, name = "Lee Brown", zone = "Elwynn Forest (Crystal Lake)", faction = "Alliance" },
    { rank = AJ, name = "Brannock", zone = "Feralas (Feathermoon Stronghold)", faction = "Alliance" },
    { rank = AJ, name = "Donald Rabonne", zone = "Hillsbrad Foothills (Southshore)", faction = "Alliance" },
    { rank = AJ, name = "Warg Deepwater", zone = "Loch Modan (The Loch)", faction = "Alliance" },
    { rank = AJ, name = "Matthew Hooper", zone = "Redridge Mountains (Lake Everstill)", faction = "Alliance" },
    { rank = AJ, name = "Androl Oakhand", zone = "Teldrassil (Rut'theran Village)", faction = "Alliance" },
    { rank = AJ, name = "Harold Riggs", zone = "Wetlands (Menethil Harbor)", faction = "Alliance" },
  },

  npcs = {
    ["Lumak"]                = { map = 1454, x = 69.8, y = 29.2 },
    ["Kah Mistrunner"]       = { map = 1456, x = 56.1, y = 46.9 },
    ["Armand Cromwell"]      = { map = 1458, x = 80.7, y = 31.4 },
    ["Kil'Hiwana"]           = { map = 1440, x = 10.8, y = 33.6 },
    ["Lui'Mala"]             = { map = 1443, x = 22.7, y = 72.5 },
    ["Lau'Tiki"]             = { map = 1411, x = 53.3, y = 81.6 },
    ["Uthan Stillwater"]     = { map = 1412, x = 44.2, y = 63.8 },
    ["Krix"]                 = { map = 2548, x = 79.3, y = 54.8 },
    ["Myizz Luckycatch"]     = { map = 1434, x = 27.5, y = 77.1 },
    ["Katoom the Angler"]    = { map = 1425, x = 80.4, y = 81.5 },
    ["Clyde Kellen"]         = { map = 1420, x = 67.2, y = 51.0 },
    ["Baelann Swiftcurrent"] = { map = 2521, x = 63.2, y = 75.7 },
    ["Fenn Fairweather"]     = { map = 2521, x = 45.0, y = 48.4 },
    ["Astaia"]               = { map = 1457, x = 47.8, y = 56.7 },
    ["Grimnur Stonebrand"]   = { map = 1455, x = 48.1, y = 6.5 },
    ["Arnold Leland"]        = { map = 1453, x = 55.0, y = 69.6 },
    ["Paxton Ganter"]        = { map = 1426, x = 35.5, y = 40.2 },
    ["Lee Brown"]            = { map = 1429, x = 47.6, y = 62.3 },
    ["Brannock"]             = { map = 1444, x = 32.2, y = 41.6 },
    ["Donald Rabonne"]       = { map = 1424, x = 50.4, y = 64.1 },
    ["Warg Deepwater"]       = { map = 1432, x = 40.6, y = 39.6 },
    ["Matthew Hooper"]       = { map = 1433, x = 21.4, y = 51.1 },
    ["Androl Oakhand"]       = { map = 1438, x = 55.9, y = 93.5 },
    ["Harold Riggs"]         = { map = 1437, x = 8.1,  y = 58.5 },
    ["Old Man Heming"]       = { map = 1434, x = 27.5, y = 77.1 },
    ["Nat Pagle"]            = { map = 1445, x = 58.5, y = 59.9 },
  },

  steps = {
    { type = "train", rank = "Apprentice", at = 0, reqLevel = 1, cost = 100,
      note = "Drag Fishing from the professions window to your action bar; equip the pole and apply a lure." },
    { type = "gather", from = 1, to = 75, zone = "Any starting zone",
      text = "Fish in any lake, pond or river in a starting zone (not a capital city): Dun Morogh, Durotar, Elwynn, Mulgore, Teldrassil, Tirisfal, Zephras Isle." },
    { type = "train", rank = "Journeyman", at = 50, reqLevel = 10, cost = 500 },
    { type = "gather", from = 75, to = 150, zone = "A capital city",
      text = "Fish in Darnassus, Stormwind, Orgrimmar, Undercity or Thunder Bluff. Also fine: Barrens, Darkshore, Ironforge, Loch Modan, Silverpine, Westfall.",
      note = "Fish getting away? Use Nightcrawlers." },
    { type = "train", rank = "Expert", at = 125, reqLevel = 20, cost = 10000 },
    { type = "gather", from = 150, to = 225, zone = "Dustwallow Marsh",
      text = "Fish with Bright Baubles. Dustwallow is where the Artisan quest starts.",
      alt = "Also fine: Alterac Mountains, Arathi Highlands, Desolace, Stranglethorn, Swamp of Sorrows, Thousand Needles." },
    { type = "train", rank = "Artisan", at = 225, reqLevel = 35 },
    { type = "gather", from = 225, to = 300, zone = "Feralas, Tanaris, Un'Goro and more",
      text = "Fish with Bright Baubles in Felwood, Feralas, The Hinterlands, Tanaris, Un'Goro Crater or Western Plaguelands." },
  },

  quests = {
    { id = 6607, name = "Nat Pagle, Angler Extreme", npc = "Nat Pagle", zone = "Dustwallow Marsh (Tidefury Cove)", faction = "Both",
      reqSkill = 225, reqLevel = 35,
      note = "Catch Savage Coast Blue Sailfin (Stranglethorn), Sar'theris Striker (Desolace), Misty Reed Mahi Mahi (Swamp of Sorrows), Feralas Ahi (Feralas)." },
  },
})
