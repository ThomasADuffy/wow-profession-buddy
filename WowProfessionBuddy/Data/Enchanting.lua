-- Enchanting 1-300 for WoW Forever.
-- Route based on https://www.wow-professions.com/forever/enchanting-leveling-guide and
-- /forever/enchanting-trainers (guide content (c) WoW-Professions.com, credited in README).
-- Spell, reagent and formula IDs from the guide's Wowhead links. Crafted item IDs (runed rods,
-- wand, oils), Lesser Nether Essence and the recipe skill levels are the classic values (not in
-- the guide) and are marked "-- verify". Reagent counts per craft are derived from the guide's
-- step totals (Forever changed several low-level recipes).
-- Main route = the Strange Dust route; the guide's Lesser Magic Essence route (70-150) is given
-- as alternatives.
local _, ns = ...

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
local function TRAINER(rank, cost) return { { type = "trainer", rank = rank, cost = cost } } end

local STRANGE, LME = 10940, 10938 -- Strange Dust, Lesser Magic Essence
local SOUL, VISION, DREAM, ILLUSION = 11083, 11137, 11176, 16204
local LEADED, CRYSTAL = 3372, 8925

-- Enchanting Supplies vendors in the capitals (formulas for Minor Mana Oil / Lesser Wizard Oil).
local CAPITAL_SUPPLIES = {
  { "Kithas", "Orgrimmar (The Drag)", "Horde" },
  { "Nata Dawnstrider", "Thunder Bluff", "Horde" },
  { "Thaddeus Webb", "Undercity (The Apothecarium)", "Horde" },
  { "Vaean", "Darnassus (Craftsmen's Terrace)", "Alliance" },
  { "Tilli Thistlefuzz", "Ironforge (The Great Forge)", "Alliance" },
  { "Jessara Cordell", "Stormwind City (The Canals)", "Alliance" },
}
local KANIA = { { "Kania", "Silithus (Cenarion Hold, inn upstairs)", "Both" } }

ns.Data:Register({
  name = "Enchanting",
  skillLine = 333,
  icon = "Interface\\Icons\\Trade_Engraving",

  ranks = {
    { name = "Apprentice", min = 1,   max = 75,  reqSkill = 0,   reqLevel = 1,  cost = 10,
      note = "No level requirement in Forever. Disenchant comes with it (in the Professions window, not the spellbook)." },
    { name = "Journeyman", min = 75,  max = 150, reqSkill = 50,  reqLevel = 10, cost = 500,
      note = "Starting-zone trainers only teach recipes up to 70; use a capital-city Journeyman trainer." },
    { name = "Expert",     min = 150, max = 225, reqSkill = 125, reqLevel = 20, cost = 5000,
      note = "Reach 150 before the trip; Expert trainers also teach the 150-225 recipes." },
    { name = "Artisan",    min = 225, max = 300, reqSkill = 200, reqLevel = 35, cost = 50000,
      note = "Only Annora in Uldaman (Badlands) teaches it; she appears after her area is cleared. "
        .. "Bring ~12g to learn all her recipes (230+ are taught nowhere else)." },
  },

  -- Runed rods are crafted in the route and must be in your bags for most enchants.
  tools = {
    { id = 6218, name = "Runed Copper Rod", crafted = true, to = 110, note = "Crafted at 1 (Copper Rod + Mote of Magic)." },   -- verify id
    { id = 6339, name = "Runed Silver Rod", crafted = true, from = 110, to = 151, note = "Crafted at 109." },                   -- verify id
    { id = 11130, name = "Runed Golden Rod", crafted = true, from = 151, to = 201, note = "Crafted at 150." },                  -- verify id
    { id = 11145, name = "Runed Truesilver Rod", crafted = true, from = 201, note = "Crafted at 200." },                       -- verify id
  },

  trainers = {
    -- Apprentice
    { rank = "Apprentice", name = "Jhag", zone = "Orgrimmar (The Drag)", faction = "Horde" },
    { rank = "Apprentice", name = "Mot Dawnstrider", zone = "Thunder Bluff", faction = "Horde" },
    { rank = "Apprentice", name = "Malcomb Wynn", zone = "Undercity (The Apothecarium)", faction = "Horde" },
    { rank = "Apprentice", name = "Pa'zula", zone = "Durotar (Sen'jin Village)", faction = "Horde" },
    { rank = "Apprentice", name = "Vance Undergloom", zone = "Tirisfal Glades (Brill, inn upstairs)", faction = "Horde" },
    { rank = "Apprentice", name = "Eaysaa Brightgust", zone = "Zephras Isle (Valanaar)", faction = "Both" },
    { rank = "Apprentice", name = "Nasalanna Windsinger", zone = "Zephras Isle (Shen'dar Village)", faction = "Both" },
    { rank = "Apprentice", name = "Lalina Summermoon", zone = "Darnassus (Craftsmen's Terrace)", faction = "Alliance" },
    { rank = "Apprentice", name = "Thonys Pillarstone", zone = "Ironforge (The Great Forge)", faction = "Alliance" },
    { rank = "Apprentice", name = "Betty Quin", zone = "Stormwind City (The Canals)", faction = "Alliance" },
    { rank = "Apprentice", name = "Alanna Raveneye", zone = "Teldrassil (The Oracle Glade)", faction = "Alliance" },
    -- Journeyman
    { rank = "Journeyman", name = "Godan", zone = "Orgrimmar (The Drag)", faction = "Horde" },
    { rank = "Journeyman", name = "Teg Dawnstrider", zone = "Thunder Bluff", faction = "Horde" },
    { rank = "Journeyman", name = "Lavinia Crowe", zone = "Undercity (The Apothecarium)", faction = "Horde" },
    { rank = "Journeyman", name = "Taladan", zone = "Darnassus (Craftsmen's Terrace)", faction = "Alliance" },
    { rank = "Journeyman", name = "Gimble Thistlefuzz", zone = "Ironforge", faction = "Alliance" },
    { rank = "Journeyman", name = "Lucan Cordell", zone = "Stormwind City (The Canals)", faction = "Alliance" },
    { rank = "Journeyman", name = "Xylinnia Starshine", zone = "Feralas (Feathermoon Stronghold)", faction = "Alliance" },
    -- Apprentice to Expert
    { rank = { "Apprentice", "Journeyman", "Expert" }, name = "Vanessa Sellers", zone = "Dalaran (Alterac Mountains)", faction = "Alliance" },
    -- Expert
    { rank = "Expert", name = "Hgarth", zone = "Stonetalon Mountains (Sun Rock Retreat)", faction = "Horde" },
    { rank = "Expert", name = "Kitta Firewind", zone = "Elwynn Forest (Tower of Azora)", faction = "Alliance" },
    { rank = "Expert", name = "Melanie Sable", zone = "Riverglades (Farholde Keep)", faction = "Alliance" },
    -- Artisan
    { rank = "Artisan", name = "Annora", zone = "Uldaman (Badlands, back entrance)", faction = "Both" },
  },

  npcs = {
    -- Trainers (Annora is inside Uldaman; no map pin in the guide)
    ["Jhag"]                 = { map = 1454, x = 53.5, y = 38.4 },
    ["Mot Dawnstrider"]      = { map = 1456, x = 44.9, y = 39.0 },
    ["Malcomb Wynn"]         = { map = 1458, x = 62.3, y = 60.5 },
    ["Pa'zula"]              = { map = 1411, x = 56.7, y = 73.7 },
    ["Vance Undergloom"]     = { map = 1420, x = 61.8, y = 51.6 },
    ["Eaysaa Brightgust"]    = { map = 2521, x = 59.2, y = 76.3 },
    ["Nasalanna Windsinger"] = { map = 2521, x = 43.2, y = 43.2 },
    ["Lalina Summermoon"]    = { map = 1457, x = 58.9, y = 12.8 },
    ["Thonys Pillarstone"]   = { map = 1455, x = 60.4, y = 44.9 },
    ["Betty Quin"]           = { map = 1453, x = 53.1, y = 73.8 },
    ["Vanessa Sellers"]      = { map = 1416, x = 16.8, y = 62.3 }, -- Dalaran, on the Alterac Mountains map
    ["Alanna Raveneye"]      = { map = 1438, x = 36.8, y = 34.2 },
    ["Godan"]                = { map = 1454, x = 53.9, y = 38.4 },
    ["Teg Dawnstrider"]      = { map = 1456, x = 44.9, y = 37.7 },
    ["Lavinia Crowe"]        = { map = 1458, x = 62.4, y = 61.6 },
    ["Taladan"]              = { map = 1457, x = 58.6, y = 13.2 },
    ["Gimble Thistlefuzz"]   = { map = 1455, x = 59.8, y = 45.5 },
    ["Lucan Cordell"]        = { map = 1453, x = 53.1, y = 74.3 },
    ["Xylinnia Starshine"]   = { map = 1444, x = 31.5, y = 44.2 },
    ["Hgarth"]               = { map = 1442, x = 49.2, y = 57.1 },
    ["Kitta Firewind"]       = { map = 1429, x = 64.9, y = 70.6 },
    ["Melanie Sable"]        = { map = 2548, x = 66.2, y = 83.2 },
    -- Formula vendors
    ["Kithas"]               = { map = 1454, x = 53.7, y = 38.0 },
    ["Nata Dawnstrider"]     = { map = 1456, x = 44.9, y = 39.0 },
    ["Leo Sarn"]             = { map = 1421, x = 54.0, y = 82.1 },
    ["Tilli Thistlefuzz"]    = { map = 1455, x = 60.8, y = 44.1 },
    ["Thaddeus Webb"]        = { map = 1458, x = 62.0, y = 60.9 },
    ["Vaean"]                = { map = 1457, x = 58.5, y = 14.2 },
    ["Jessara Cordell"]      = { map = 1453, x = 52.9, y = 74.1 },
    ["Kania"]                = { map = 1451, x = 52.0, y = 39.6 },
    ["Daniel Bartlett"]      = { map = 1458, x = 64.2, y = 37.7 },
    ["Mythrin'dir"]          = { map = 1457, x = 61.0, y = 18.2 },
    ["Lorelae Wintersong"]   = { map = 1450, x = 48.3, y = 40.2 },
    -- Reagent vendors (Maple / Stranglethorn Seed, Leaded / Crystal Vial)
    ["Jeeda"]                = { map = 1442, x = 47.6, y = 61.6 },
    ["Kulwia"]               = { map = 1442, x = 45.4, y = 59.4 },
    ["Dawn Brightstar"]      = { map = 1429, x = 64.9, y = 69.3 },
    ["Hagatha Moorehead"]    = { map = 1416, x = 14.0, y = 63.5 },
    ["Jack Findle"]          = { map = 1416, x = 13.2, y = 71.6 },
    ["Mishta"]               = { map = 1451, x = 49.9, y = 36.5 },
  },

  recipes = {
    -- Apprentice
    { spell = 7421, name = "Runed Copper Rod", item = 6218, skill = 1, -- verify item
      reagents = { V(6217, "Copper Rod", 1), V(247786, "Mote of Magic", 1) },
      sources = TRAINER("Apprentice") },
    { spell = 7418, name = "Enchant Bracer - Inferior Stamina", skill = 1, -- verify skill
      reagents = { V(247786, "Mote of Magic", 1) },
      sources = TRAINER("Apprentice") },
    { spell = 7420, name = "Enchant Chest - Inferior Stamina", skill = 15, -- verify skill
      reagents = { R(STRANGE, "Strange Dust", 1) },
      sources = TRAINER("Apprentice") },
    { spell = 7428, name = "Enchant Bracer - Minor Deflect", skill = 1, -- verify skill
      reagents = { R(LME, "Lesser Magic Essence", 1) },
      sources = TRAINER("Apprentice") },
    -- Journeyman
    { spell = 7426, name = "Enchant Chest - Minor Absorption", skill = 40, -- verify skill
      reagents = { R(LME, "Lesser Magic Essence", 1) },
      sources = TRAINER("Journeyman") },
    { spell = 7457, name = "Enchant Bracer - Minor Stamina", skill = 50, -- verify skill
      reagents = { R(STRANGE, "Strange Dust", 2) },
      sources = TRAINER("Journeyman") },
    { spell = 7771, name = "Enchant Cloak - Minor Protection", skill = 70, -- verify skill
      reagents = { R(STRANGE, "Strange Dust", 2) },
      sources = TRAINER("Journeyman") },
    { spell = 7795, name = "Runed Silver Rod", item = 6339, skill = 100, -- verify item, skill
      reagents = { R(6338, "Silver Rod", 1), R(STRANGE, "Strange Dust", 3), R(LME, "Lesser Magic Essence", 4),
                   R(1210, "Shadowgem", 1) },
      sources = TRAINER("Journeyman") },
    { spell = 14807, name = "Greater Magic Wand", item = 11288, skill = 110, -- verify item, skill
      reagents = { V(4470, "Simple Wood", 1), R(LME, "Lesser Magic Essence", 2) },
      sources = TRAINER("Journeyman") },
    { spell = 7793, name = "Enchant 2H Weapon - Lesser Intellect", skill = 100, recipeItem = 6349, -- verify skill
      reagents = { R(LME, "Lesser Magic Essence", 4) },
      sources = sold(500, {
        { "Kithas", "Orgrimmar (The Drag)", "Horde" },
        { "Nata Dawnstrider", "Thunder Bluff", "Horde" },
        { "Leo Sarn", "Silverpine Forest", "Horde" },
        { "Tilli Thistlefuzz", "Ironforge (The Great Forge)", "Alliance" },
      }) },
    { spell = 7863, name = "Enchant Boots - Minor Stamina", skill = 125, -- verify skill
      reagents = { R(STRANGE, "Strange Dust", 4) },
      sources = TRAINER("Journeyman") },
    { spell = 13501, name = "Enchant Bracer - Lesser Stamina", skill = 130, -- verify skill, source rank
      reagents = { R(SOUL, "Soul Dust", 1) },
      sources = TRAINER("Journeyman") },
    -- Expert
    { spell = 13628, name = "Runed Golden Rod", item = 11130, skill = 150, -- verify item
      reagents = { R(11128, "Golden Rod", 1), R(5500, "Iridescent Pearl", 1), R(11082, "Greater Astral Essence", 1),
                   R(SOUL, "Soul Dust", 1) },
      sources = TRAINER("Expert") },
    { spell = 25125, name = "Minor Mana Oil", item = 20745, skill = 150, recipeItem = 20752, -- verify item
      reagents = { R(SOUL, "Soul Dust", 1), V(17034, "Maple Seed", 2), V(LEADED, "Leaded Vial", 1) },
      sources = sold(3000, CAPITAL_SUPPLIES) },
    { spell = 13637, name = "Enchant Boots - Lesser Agility", skill = 160, -- verify skill
      reagents = { R(SOUL, "Soul Dust", 1) },
      sources = TRAINER("Expert") },
    { spell = 13661, name = "Enchant Bracer - Strength", skill = 180, -- verify skill
      reagents = { R(VISION, "Vision Dust", 1) },
      sources = TRAINER("Expert") },
    { spell = 13702, name = "Runed Truesilver Rod", item = 11145, skill = 200, -- verify item
      reagents = { R(11144, "Truesilver Rod", 1), R(7971, "Black Pearl", 1), R(11135, "Greater Mystic Essence", 1),
                   R(VISION, "Vision Dust", 1) },
      sources = TRAINER("Expert") },
    { spell = 25126, name = "Lesser Wizard Oil", item = 20746, skill = 200, recipeItem = 20753, -- verify item
      reagents = { R(VISION, "Vision Dust", 1), V(17035, "Stranglethorn Seed", 2), V(LEADED, "Leaded Vial", 1) },
      sources = sold(4000, CAPITAL_SUPPLIES) },
    { spell = 13746, name = "Enchant Cloak - Greater Defense", skill = 205, -- verify skill
      reagents = { R(VISION, "Vision Dust", 1) },
      sources = TRAINER("Expert") },
    { spell = 13815, name = "Enchant Gloves - Agility", skill = 210, -- verify skill, source rank
      reagents = { R(VISION, "Vision Dust", 1) },
      sources = TRAINER("Expert") },
    -- Artisan
    { spell = 25127, name = "Lesser Mana Oil", item = 20747, skill = 250, recipeItem = 20754, -- verify item
      reagents = { R(DREAM, "Dream Dust", 1), R(8831, "Purple Lotus", 1), V(CRYSTAL, "Crystal Vial", 1) },
      sources = sold(10000, KANIA) },
    { spell = 13939, name = "Enchant Bracer - Greater Strength", skill = 240,
      reagents = { R(DREAM, "Dream Dust", 1), R(11174, "Lesser Nether Essence", 2) }, -- verify id
      sources = { { type = "trainer", rank = "Artisan", npc = "Annora", zone = "Uldaman", faction = "Both", cost = 6200 } } },
    { spell = 20017, name = "Enchant Shield - Greater Stamina", skill = 265, recipeItem = 16217,
      reagents = { R(DREAM, "Dream Dust", 6) },
      sources = sold(12000, {
        { "Daniel Bartlett", "Undercity (Trade Quarter)", "Horde" },
        { "Mythrin'dir", "Darnassus", "Alliance" },
      }) },
    { spell = 25128, name = "Wizard Oil", item = 20750, skill = 275, recipeItem = 20755, -- verify item
      reagents = { R(ILLUSION, "Illusion Dust", 3), R(4625, "Firebloom", 2), V(CRYSTAL, "Crystal Vial", 1) },
      sources = sold(20000, KANIA) },
    { spell = 20051, name = "Runed Arcanite Rod", item = 16207, skill = 290, recipeItem = 16243, -- verify item
      reagents = { R(16206, "Arcanite Rod", 1), R(13926, "Golden Pearl", 1), R(ILLUSION, "Illusion Dust", 10),
                   R(16203, "Greater Eternal Essence", 4), R(14343, "Small Brilliant Shard", 4),
                   R(14344, "Large Brilliant Shard", 2) },
      sources = sold(22000, { { "Lorelae Wintersong", "Moonglade (Nighthaven)", "Both" } }) },
  },

  steps = {
    { type = "train", rank = "Apprentice", at = 0, reqLevel = 1, cost = 10,
      note = "Disenchant comes with it; it sits in the Enchanting box of the Professions window." },
    { type = "craft", from = 1, to = 2, count = 1, spell = 7421, once = true,
      note = "Copper Rod and Mote of Magic come from the Enchanting Supplies vendor (Mote is not sold by trade vendors)." },
    { type = "craft", from = 2, to = 21, count = 19, spell = 7418,
      note = "Disenchanting also gives skill (every time until 20), so disenchant your spare items first." },
    { type = "craft", from = 21, to = 70, count = 49, spell = 7420,
      alt = "Enchant Bracer - Minor Deflect x49 (Lesser Magic Essence) if essences are cheaper than dust." },
    { type = "train", rank = "Journeyman", at = 50, reqLevel = 10, cost = 500,
      note = "Your starting trainer stops at 70: learn it in a capital, or you gain nothing past 75." },
    { type = "craft", from = 70, to = 85, count = 21, spell = 7420,
      alt = "Lesser Magic Essence route: Chest - Minor Absorption x49 (70-109), the Silver Rod, "
        .. "Greater Magic Wand x23 (110-125), 2H Weapon - Lesser Intellect x37 (125-150)." },
    { type = "craft", from = 85, to = 100, count = 15, spell = 7457 },
    { type = "craft", from = 100, to = 109, count = 9, spell = 7771 },
    { type = "craft", from = 109, to = 110, count = 1, spell = 7795, once = true,
      note = "Silver, Golden, Truesilver and Arcanite Rods are made by Blacksmiths; buy them on the Auction House." },
    { type = "craft", from = 110, to = 130, count = 29, spell = 7771,
      note = "Yellow the whole way; if you stall short of 130, move on to the boots." },
    { type = "recipe", spell = 7793, recipeItem = 6349, name = "Formula: Enchant 2H Weapon - Lesser Intellect", at = 125,
      optional = true, note = "Only for the Lesser Magic Essence route (125-150)." },
    { type = "craft", from = 130, to = 150, count = 20, spell = 7863,
      alt = "Enchant Bracer - Lesser Stamina x20 if 20 Soul Dust cost less than 80 Strange Dust." },
    { type = "note", at = 140,
      text = "Before the Expert trip, buy Formula: Minor Mana Oil and Formula: Lesser Wizard Oil from the Enchanting Supplies vendor in a capital." },
    { type = "train", rank = "Expert", at = 125, reqLevel = 20, cost = 5000,
      note = "Be at 150 before you travel. Expert trainers also teach the 150-225 recipes." },
    { type = "craft", from = 150, to = 151, count = 1, spell = 13628, once = true },
    { type = "recipe", spell = 25125, recipeItem = 20752, name = "Formula: Minor Mana Oil", at = 150, doneAt = 165,
      note = "Forgot it? An alt can buy it and mail it to you." },
    { type = "craft", from = 151, to = 165, count = 16, spell = 25125,
      note = "Seeds and vials are also sold near the Expert trainers (Jeeda/Kulwia, Dawn Brightstar, Hagatha Moorehead/Jack Findle)." },
    { type = "craft", from = 165, to = 200, count = 44, spell = 13637,
      note = "Taught by Expert trainers. Yellow from 180, so you may need a few extra.",
      alt = "If 2 Vision Dust cost less than 3 Soul Dust: stop the boots at 185, then Enchant Bracer - Strength x15 to 200." },
    { type = "craft", from = 200, to = 201, count = 1, spell = 13702, once = true },
    { type = "recipe", spell = 25126, recipeItem = 20753, name = "Formula: Lesser Wizard Oil", at = 200, doneAt = 220 },
    { type = "craft", from = 201, to = 220, count = 25, spell = 25126,
      note = "Stranglethorn Seed and Leaded Vial come from the same vendors as the Maple Seed." },
    { type = "craft", from = 220, to = 225, count = 5, spell = 13746 },
    { type = "train", rank = "Artisan", at = 200, reqLevel = 35, cost = 50000,
      note = "Annora in Uldaman (back entrance) spawns once her area is cleared; bring a group, ~12g and ~50 Vision Dust." },
    { type = "craft", from = 225, to = 250, count = 37, spell = 13815,
      note = "Yellow from 230; make a few more if needed." },
    { type = "recipe", spell = 25127, recipeItem = 20754, name = "Formula: Lesser Mana Oil", at = 250, doneAt = 270,
      note = "Kania, upstairs in the Cenarion Hold inn. Buy Formula: Wizard Oil there too; Crystal Vials from Mishta." },
    { type = "craft", from = 250, to = 270, count = 26, spell = 25127,
      alt = "No Purple Lotus? Enchant Bracer - Greater Strength x23 (Dream Dust + 2 Lesser Nether Essence each)." },
    { type = "recipe", spell = 20017, recipeItem = 16217, name = "Formula: Enchant Shield - Greater Stamina", at = 270, doneAt = 299,
      note = "Bind on pickup, so buy it on this character." },
    { type = "craft", from = 270, to = 275, count = 5, spell = 20017 },
    { type = "recipe", spell = 25128, recipeItem = 20755, name = "Formula: Wizard Oil", at = 275, doneAt = 295 },
    { type = "craft", from = 275, to = 295, count = 26, spell = 25128,
      alt = "Illusion Dust expensive? Make 23 Enchant Shield - Greater Stamina instead (138 Dream Dust)." },
    { type = "craft", from = 295, to = 299, count = 8, spell = 20017,
      alt = "If Wizard Oil sells well, keep making oils instead (~15)." },
    { type = "recipe", spell = 20051, recipeItem = 16243, name = "Formula: Runed Arcanite Rod", at = 290, doneAt = 300,
      note = "Lorelae Wintersong in Nighthaven, Moonglade. Bind on pickup." },
    { type = "craft", from = 299, to = 300, count = 1, spell = 20051, once = true,
      note = "Needed for many 290-300 enchants. Not needed yet? Make one more shield for the last point." },
  },

  quests = {},
})
