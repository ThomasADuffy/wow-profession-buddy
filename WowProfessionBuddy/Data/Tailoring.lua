-- Tailoring 1-300 for WoW Forever.
-- Route based on https://www.wow-professions.com/forever/tailoring-leveling-guide and
-- /forever/tailoring-trainers (guide content (c) WoW-Professions.com, credited in README).
-- Spell and reagent IDs from the guide's Wowhead links. Crafted item IDs (except the silk,
-- mageweave and runecloth bolts) and some pattern item IDs are the classic ones (not linked in
-- the guide) and are marked "-- verify".
local _, ns = ...

local AJ  = { "Apprentice", "Journeyman" }           -- Zephras Isle trainers teach 1-150
local AJE = { "Apprentice", "Journeyman", "Expert" } -- Melanori and Charles Worth teach 1-225

local function R(id, name, n) return { id = id, name = name, n = n } end
local function V(id, name, n) return { id = id, name = name, n = n, vendor = true } end
local function C(id, name, n) return { id = id, name = name, n = n, crafted = true } end

local function trainer(rank, note) return { { type = "trainer", rank = rank, note = note } } end

-- Threads and dyes (Tailoring Supply vendors next to most trainers)
local COARSE, FINE, SILKEN, HEAVY_SILKEN, RUNE = 2320, 2321, 4291, 8343, 14341
-- Bolts crafted along the route
local BOLT_LINEN, BOLT_WOOL, BOLT_SILK, BOLT_MAGE, BOLT_RUNE = 2996, 2997, 4305, 4339, 14048

local QIA = { type = "vendor", npc = "Qia", zone = "Winterspring (Everlook)", faction = "Both" }
local MISHTA = "Mishta"

ns.Data:Register({
  name = "Tailoring",
  skillLine = 197,
  icon = "Interface\\Icons\\Trade_Tailoring",

  ranks = {
    { name = "Apprentice", min = 1,   max = 75,  reqSkill = 0,   reqLevel = 1,  cost = 10,
      note = "No level requirement in Forever." },
    { name = "Journeyman", min = 75,  max = 150, reqSkill = 50,  reqLevel = 10, cost = 500,
      note = "Learn it before 75, or you stop getting skill points." },
    { name = "Expert",     min = 150, max = 225, reqSkill = 125, reqLevel = 20, cost = 5000 },
    { name = "Artisan",    min = 225, max = 300, reqSkill = 200, reqLevel = 35, cost = 50000 },
  },

  trainers = {
    -- Apprentice
    { rank = "Apprentice", name = "Snang", zone = "Orgrimmar (The Drag)", faction = "Horde" },
    { rank = "Apprentice", name = "Vhan", zone = "Thunder Bluff", faction = "Horde" },
    { rank = "Apprentice", name = "Victor Ward", zone = "Undercity (Magic Quarter)", faction = "Horde" },
    { rank = "Apprentice", name = "Kil'hala", zone = "The Barrens (The Crossroads)", faction = "Horde" },
    { rank = "Apprentice", name = "Bowen Brisboise", zone = "Tirisfal Glades (Cold Hearth Manor)", faction = "Horde" },
    { rank = AJE, name = "Melanori", zone = "Shen'dralas", faction = "Both" },
    { rank = AJ, name = "Othesia Evengale", zone = "Zephras Isle (Valanaar)", faction = "Both" },
    { rank = AJ, name = "Taleen Shimmerthread", zone = "Zephras Isle (Shen'dar Village)", faction = "Both" },
    { rank = "Apprentice", name = "Trianna", zone = "Darnassus (Craftsmen's Terrace)", faction = "Alliance" },
    { rank = "Apprentice", name = "Uthrar Threx", zone = "Ironforge (The Great Forge)", faction = "Alliance" },
    { rank = "Apprentice", name = "Lawrence Schneider", zone = "Stormwind City (Mage Quarter)", faction = "Alliance" },
    { rank = AJE, name = "Charles Worth", zone = "Dalaran (Alterac Mountains)", faction = "Alliance" },
    { rank = "Apprentice", name = "Grondal Moonbreeze", zone = "Darkshore (Auberdine)", faction = "Alliance" },
    { rank = "Apprentice", name = "Eldrin", zone = "Elwynn Forest (Eastvale Logging Camp)", faction = "Alliance" },
    -- Journeyman
    { rank = "Journeyman", name = "Magar", zone = "Orgrimmar (The Drag)", faction = "Horde" },
    { rank = "Journeyman", name = "Tepa", zone = "Thunder Bluff", faction = "Horde" },
    { rank = "Journeyman", name = "Rhiannon Davis", zone = "Undercity (Magic Quarter)", faction = "Horde" },
    { rank = "Journeyman", name = "Grarnik Goodstitch", zone = "Stranglethorn Vale (Booty Bay)", faction = "Both" },
    { rank = "Journeyman", name = "Mahani", zone = "The Barrens (Camp Taurajo)", faction = "Horde" },
    { rank = "Journeyman", name = "Me'lynn", zone = "Darnassus (Craftsmen's Terrace)", faction = "Alliance" },
    { rank = "Journeyman", name = "Jormund Stonebrow", zone = "Ironforge (The Great Forge)", faction = "Alliance" },
    { rank = "Journeyman", name = "Sellandus", zone = "Stormwind City (Mage Quarter)", faction = "Alliance" },
    -- Expert
    { rank = "Expert", name = "Josef Gregorian", zone = "Undercity (Magic Quarter)", faction = "Horde" },
    { rank = "Expert", name = "Georgio Bolero", zone = "Stormwind City (Mage Quarter)", faction = "Alliance" },
    -- Artisan
    { rank = "Artisan", name = "Daryl Stack", zone = "Hillsbrad Foothills (Tarren Mill)", faction = "Horde" },
    { rank = "Artisan", name = "Timothy Worthington", zone = "Dustwallow Marsh (Theramore Isle)", faction = "Alliance" },
  },

  npcs = {
    -- Trainers
    ["Snang"]                = { map = 1454, x = 62.9, y = 49.4 },
    ["Vhan"]                 = { map = 1456, x = 44.1, y = 44.5 },
    ["Victor Ward"]          = { map = 1458, x = 70.2, y = 29.7 },
    ["Melanori"]             = { map = 2652, x = 43.7, y = 77.6 },
    ["Kil'hala"]             = { map = 1413, x = 52.2, y = 31.7 },
    ["Bowen Brisboise"]      = { map = 1420, x = 52.6, y = 55.6 },
    ["Othesia Evengale"]     = { map = 2521, x = 64.3, y = 81.1 },
    ["Taleen Shimmerthread"] = { map = 2521, x = 44.9, y = 44.2 },
    ["Trianna"]              = { map = 1457, x = 63.6, y = 21.3 },
    ["Uthrar Threx"]         = { map = 1455, x = 43.7, y = 28.2 },
    ["Lawrence Schneider"]   = { map = 1453, x = 53.4, y = 81.5 },
    ["Charles Worth"]        = { map = 1416, x = 17.7, y = 60.4 }, -- Dalaran, on the Alterac Mountains map
    ["Grondal Moonbreeze"]   = { map = 1439, x = 38.2, y = 40.5 },
    ["Eldrin"]               = { map = 1429, x = 79.3, y = 69.0 },
    ["Magar"]                = { map = 1454, x = 63.5, y = 50.0 },
    ["Tepa"]                 = { map = 1456, x = 44.5, y = 45.4 },
    ["Rhiannon Davis"]       = { map = 1458, x = 70.1, y = 30.1 },
    ["Grarnik Goodstitch"]   = { map = 1434, x = 28.7, y = 76.8 },
    ["Mahani"]               = { map = 1413, x = 44.9, y = 59.4 },
    ["Me'lynn"]              = { map = 1457, x = 63.2, y = 22.3 },
    ["Jormund Stonebrow"]    = { map = 1455, x = 43.3, y = 28.9 },
    ["Sellandus"]            = { map = 1453, x = 52.3, y = 83.4 },
    ["Josef Gregorian"]      = { map = 1458, x = 70.8, y = 30.6 },
    ["Georgio Bolero"]       = { map = 1453, x = 53.3, y = 81.5 },
    ["Daryl Stack"]          = { map = 1424, x = 63.7, y = 20.8 },
    ["Timothy Worthington"]  = { map = 1445, x = 66.2, y = 51.8 },
    -- Vendors
    ["Abigail Shiel"]        = { map = 1420, x = 61.0, y = 52.4 }, -- Coarse Thread in Brill
    ["Qia"]                  = { map = 1452, x = 61.2, y = 37.2 },
    ["Pexmit"]               = { map = 2482, x = 59.7, y = 49.2 }, -- one of several spawn spots
    ["Mishta"]               = { map = 1451, x = 49.9, y = 36.5 },
    -- Kal'tinzan (Elderwild, Mount Hyjal): no coordinates on the guide site -- verify
  },

  recipes = {
    -- Apprentice
    { spell = 2963, name = "Bolt of Linen Cloth", item = BOLT_LINEN, skill = 1, -- verify item
      reagents = { R(2589, "Linen Cloth", 2) },
      sources = trainer("Apprentice") },
    { spell = 8776, name = "Linen Belt", item = 7026, skill = 30, -- verify item, skill
      reagents = { C(BOLT_LINEN, "Bolt of Linen Cloth", 1), V(COARSE, "Coarse Thread", 1) },
      sources = trainer("Apprentice") },
    -- Journeyman
    { spell = 2964, name = "Bolt of Woolen Cloth", item = BOLT_WOOL, skill = 55, -- verify item, skill
      reagents = { R(2592, "Wool Cloth", 3) },
      sources = trainer("Journeyman") },
    { spell = 2402, name = "Woolen Cape", item = 2580, skill = 80, -- verify item, skill
      reagents = { C(BOLT_WOOL, "Bolt of Woolen Cloth", 1), V(FINE, "Fine Thread", 1) },
      sources = trainer("Journeyman") },
    { spell = 3848, name = "Double-stitched Woolen Shoulders", item = 4314, skill = 95, -- verify item, skill
      reagents = { C(BOLT_WOOL, "Bolt of Woolen Cloth", 3), V(FINE, "Fine Thread", 2) },
      sources = trainer("Journeyman") },
    { spell = 3839, name = "Bolt of Silk Cloth", item = BOLT_SILK, skill = 100, -- verify skill
      reagents = { R(4306, "Silk Cloth", 4) },
      sources = trainer("Journeyman") },
    { spell = 8760, name = "Azure Silk Hood", item = 7048, skill = 120, -- verify item, skill
      reagents = { C(BOLT_SILK, "Bolt of Silk Cloth", 2), V(6260, "Blue Dye", 2), V(FINE, "Fine Thread", 1) },
      sources = trainer("Journeyman") },
    { spell = 3813, name = "Small Silk Pack", item = 4245, skill = 125, -- verify item, skill
      reagents = { C(BOLT_SILK, "Bolt of Silk Cloth", 3), R(4234, "Heavy Leather", 2), V(FINE, "Fine Thread", 3) },
      sources = trainer("Journeyman") },
    -- Expert
    { spell = 3865, name = "Bolt of Mageweave", item = BOLT_MAGE, skill = 140, -- verify skill
      reagents = { R(4338, "Mageweave Cloth", 5) },
      sources = trainer("Expert", "Journeyman trainers don't teach it; learn it from an Expert trainer.") },
    { spell = 8791, name = "Crimson Silk Vest", item = 7058, skill = 150, -- verify item, skill
      reagents = { C(BOLT_SILK, "Bolt of Silk Cloth", 4), V(2604, "Red Dye", 2), V(FINE, "Fine Thread", 2) },
      sources = trainer("Expert") },
    { spell = 8799, name = "Crimson Silk Pantaloons", item = 7062, skill = 171, -- verify item, skill
      reagents = { C(BOLT_SILK, "Bolt of Silk Cloth", 4), V(2604, "Red Dye", 2), V(SILKEN, "Silken Thread", 2) },
      sources = trainer("Expert") },
    { spell = 12049, name = "Black Mageweave Leggings", item = 9999, skill = 185, -- verify item, skill
      reagents = { C(BOLT_MAGE, "Bolt of Mageweave", 2), V(SILKEN, "Silken Thread", 3) },
      sources = trainer("Expert") },
    -- Artisan
    { spell = 12074, name = "Black Mageweave Shoulders", item = 10027, skill = 200, -- verify item, skill
      reagents = { C(BOLT_MAGE, "Bolt of Mageweave", 3), V(HEAVY_SILKEN, "Heavy Silken Thread", 2) },
      sources = trainer("Artisan", "Only the Artisan trainers teach it, not the Expert ones.") },
    { spell = 18401, name = "Bolt of Runecloth", item = BOLT_RUNE, skill = 205, -- verify skill
      reagents = { R(14047, "Runecloth", 5) },
      sources = trainer("Artisan") },
    { spell = 12079, name = "Red Mageweave Bag", item = 10051, skill = 215, -- verify item, skill
      reagents = { C(BOLT_MAGE, "Bolt of Mageweave", 5), V(2604, "Red Dye", 2), V(HEAVY_SILKEN, "Heavy Silken Thread", 2) },
      sources = trainer("Artisan") },
    { spell = 18402, name = "Runecloth Belt", item = 13856, skill = 215, -- verify item, skill
      reagents = { C(BOLT_RUNE, "Bolt of Runecloth", 3), V(RUNE, "Rune Thread", 1) },
      sources = trainer("Artisan") },
    { spell = 18560, name = "Mooncloth", item = 14342, skill = 230, recipeItem = 14526, -- verify item
      reagents = { R(14256, "Felcloth", 2) }, -- verify reagent (not in the guide)
      sources = { { type = QIA.type, npc = QIA.npc, zone = QIA.zone, faction = QIA.faction, cost = 20000 } },
      note = "4 day cooldown; must be made at a Moonwell. Good for gold, not needed for leveling." },
    { spell = 18417, name = "Runecloth Gloves", item = 13863, skill = 230, recipeItem = 14481, -- verify item
      reagents = { C(BOLT_RUNE, "Bolt of Runecloth", 4), R(8170, "Rugged Leather", 4), V(RUNE, "Rune Thread", 1) },
      sources = { { type = QIA.type, npc = QIA.npc, zone = QIA.zone, faction = QIA.faction, cost = 16000,
        note = "Bind on pickup" } } },
    { spell = 18420, name = "Brightcloth Cloak", item = 14103, skill = 240, recipeItem = 14484, -- verify item, skill
      reagents = { C(BOLT_RUNE, "Bolt of Runecloth", 4), R(3577, "Gold Bar", 2), V(RUNE, "Rune Thread", 1) },
      sources = { { type = "other", note = "Auction House" } } }, -- verify source
    { spell = 1257487, name = "Runecloth Cuffs", skill = 250, recipeItem = 254124, -- crafted item id unknown -- verify
      reagents = { C(BOLT_RUNE, "Bolt of Runecloth", 5), R(14227, "Ironweb Spider Silk", 1), V(RUNE, "Rune Thread", 1) },
      sources = {
        { type = "vendor", npc = "Pexmit", zone = "Mount Hyjal (Dae'gun)", faction = "Both", cost = 100000,
          note = "Bind on pickup. Roaming spawn: up ~40 min, gone ~2 h; try other layers." },
        { type = "quest", npc = "Kal'tinzan", zone = "Mount Hyjal (Elderwild)", faction = "Horde",
          note = "Reward of Threading a Solution (level 54, tailors only)." },
      } },
    { spell = 18449, name = "Runecloth Shoulders", item = 13867, skill = 260, recipeItem = 14504, -- verify item, skill
      reagents = { C(BOLT_RUNE, "Bolt of Runecloth", 7), R(14227, "Ironweb Spider Silk", 2), R(8170, "Rugged Leather", 4),
        V(RUNE, "Rune Thread", 1) },
      sources = { { type = "drop", note = "World drop; buy it on the Auction House" } } },
    { spell = 18450, name = "Wizardweave Turban", item = 14130, skill = 280, -- verify item, skill; pattern item id unknown
      reagents = { C(BOLT_RUNE, "Bolt of Runecloth", 6), R(11176, "Dream Dust", 4), R(7910, "Star Ruby", 1), V(RUNE, "Rune Thread", 1) },
      sources = { { type = "drop", note = "Rare pattern; Auction House" } } },
    -- Cenarion Circle patterns (need a Loom, which only a 300 tailor can make). Item IDs unknown.
    -- The Water/Air pairing below is assumed from the guide's "X or Y" listing -- verify.
    { spell = 1297123, name = "Swarmtender's Gloves", skill = 285,
      reagents = { C(BOLT_RUNE, "Bolt of Runecloth", 4), R(14343, "Small Brilliant Shard", 1), R(7080, "Essence of Water", 3),
        V(RUNE, "Rune Thread", 6) },
      sources = { { type = "vendor", npc = MISHTA, zone = "Silithus (Cenarion Hold)", faction = "Both", note = "Cenarion Circle Friendly; needs a Loom" } } },
    { spell = 1297120, name = "Venomspew Gloves", skill = 285,
      reagents = { C(BOLT_RUNE, "Bolt of Runecloth", 4), R(14343, "Small Brilliant Shard", 1), R(7082, "Essence of Air", 3),
        V(RUNE, "Rune Thread", 6) },
      sources = { { type = "vendor", npc = MISHTA, zone = "Silithus (Cenarion Hold)", faction = "Both", note = "Cenarion Circle Friendly; needs a Loom" } } },
    { spell = 1297124, name = "Swarmtender's Cord", skill = 290,
      reagents = { C(BOLT_RUNE, "Bolt of Runecloth", 6), R(14343, "Small Brilliant Shard", 1), R(7080, "Essence of Water", 3),
        V(RUNE, "Rune Thread", 6) },
      sources = { { type = "vendor", npc = MISHTA, zone = "Silithus (Cenarion Hold)", faction = "Both", note = "Cenarion Circle Honored; needs a Loom" } } },
    { spell = 1297121, name = "Venomspew Cord", skill = 290,
      reagents = { C(BOLT_RUNE, "Bolt of Runecloth", 6), R(14343, "Small Brilliant Shard", 1), R(7082, "Essence of Air", 3),
        V(RUNE, "Rune Thread", 6) },
      sources = { { type = "vendor", npc = MISHTA, zone = "Silithus (Cenarion Hold)", faction = "Both", note = "Cenarion Circle Honored; needs a Loom" } } },
    { spell = 1297125, name = "Swarmtender's Footpads", skill = 295,
      reagents = { C(BOLT_RUNE, "Bolt of Runecloth", 5), R(14343, "Small Brilliant Shard", 1), R(7080, "Essence of Water", 3),
        V(RUNE, "Rune Thread", 6) },
      sources = { { type = "vendor", npc = MISHTA, zone = "Silithus (Cenarion Hold)", faction = "Both", note = "Cenarion Circle Honored; needs a Loom" } } },
    { spell = 1297122, name = "Venomspew Footpads", skill = 295,
      reagents = { C(BOLT_RUNE, "Bolt of Runecloth", 5), R(14343, "Small Brilliant Shard", 1), R(7082, "Essence of Air", 3),
        V(RUNE, "Rune Thread", 6) },
      sources = { { type = "vendor", npc = MISHTA, zone = "Silithus (Cenarion Hold)", faction = "Both", note = "Cenarion Circle Honored; needs a Loom" } } },
  },

  steps = {
    { type = "train", rank = "Apprentice", at = 0, reqLevel = 1, cost = 10,
      note = "Buy threads and dyes from the Tailoring Supply vendor near your trainer (up to 20 per Shift-click)." },
    { type = "craft", from = 1, to = 30, count = 30, spell = 2963,
      note = "Keep the bolts; the belts use all of them." },
    { type = "craft", from = 30, to = 55, count = 28, spell = 8776,
      note = "Tirisfal has no supply vendor at the trainer: Abigail Shiel in Brill sells Coarse Thread." },
    { type = "train", rank = "Journeyman", at = 50, reqLevel = 10, cost = 500,
      note = "Your first trainer stops at 55 recipes; Journeyman trainers teach the next ones. No points past 75 without it." },
    { type = "craft", from = 55, to = 80, count = 37, spell = 2964,
      note = "Keep the bolts for the capes and shoulders." },
    { type = "craft", from = 80, to = 95, count = 22, spell = 2402,
      note = "If the bolts already got you past 80, make capes until 95." },
    { type = "craft", from = 95, to = 100, count = 5, spell = 3848 },
    { type = "craft", from = 100, to = 120, count = 55, spell = 3839,
      note = "Keep the bolts. You need 203 Bolts of Silk Cloth up to 185, so you can make them all now." },
    { type = "craft", from = 120, to = 125, count = 5, spell = 8760 },
    { type = "craft", from = 125, to = 140, count = 15, spell = 3813 },
    { type = "train", rank = "Expert", at = 125, reqLevel = 20, cost = 5000,
      note = "Expert trainers (Undercity, Stormwind) teach every recipe from 140 to 200." },
    { type = "craft", from = 140, to = 150, count = 23, spell = 3865,
      note = "Keep the bolts. You need 144 Bolts of Mageweave up to 225, so you can make them all now." },
    { type = "craft", from = 150, to = 171, count = 21, spell = 8791 },
    { type = "craft", from = 171, to = 185, count = 16, spell = 8799 },
    { type = "craft", from = 185, to = 200, count = 22, spell = 12049,
      note = "Yellow the whole way; make a few extra if you fall short of 200." },
    { type = "train", rank = "Artisan", at = 200, reqLevel = 35, cost = 50000,
      note = "Artisan trainers teach the 200+ recipes. Alliance: buy Rune Thread before going to Theramore." },
    { type = "craft", from = 200, to = 205, count = 5, spell = 12074 },
    { type = "craft", from = 205, to = 215, count = 23, spell = 18401,
      note = "Keep the bolts. You need 311 Bolts of Runecloth up to 280, so you can make them all now." },
    { type = "craft", from = 215, to = 225, count = 17, spell = 12079,
      note = "Yellow the whole way; if you stop short of 225, continue with Runecloth Belts.",
      alt = "Runecloth Belt x10 if you don't want the bags." },
    { type = "recipe", spell = 18560, recipeItem = 14526, name = "Pattern: Mooncloth", at = 230, optional = true,
      note = "Not for leveling, but start the 4 day cooldown early (made at a Moonwell)." },
    { type = "recipe", spell = 18417, recipeItem = 14481, name = "Pattern: Runecloth Gloves", at = 230, doneAt = 250,
      note = "Bind on pickup; buy it with your tailor while you're at Qia." },
    { type = "craft", from = 225, to = 240, count = 24, spell = 18402 },
    { type = "craft", from = 240, to = 250, count = 11, spell = 18417,
      alt = "Brightcloth Cloak x11 if you already have that pattern." },
    { type = "recipe", spell = 1257487, recipeItem = 254124, name = "Pattern: Runecloth Cuffs", at = 250, doneAt = 280,
      note = "Horde: quest Threading a Solution. Otherwise buy it from Pexmit (roaming spawn, bind on pickup)." },
    { type = "craft", from = 250, to = 280, count = 39, spell = 1257487,
      alt = "No Cuffs pattern: Runecloth Gloves x19 to 260, then Runecloth Shoulders x21 to 280 (pricier)." },
    { type = "recipe", spell = 18449, recipeItem = 14504, name = "Pattern: Runecloth Shoulders", at = 280,
      note = "World drop; look on the Auction House." },
    { type = "craft", from = 280, to = 300, count = 58, spell = 18449,
      alt = "Wizardweave Turban x58 if you find that rare pattern." },
    { type = "note", at = 285,
      text = "The Cenarion Circle patterns from Mishta (Silithus) also give points to 300, but need a Loom placed by a 300 tailor." },
  },

  quests = {
    { id = 95769, name = "Threading a Solution", npc = "Kal'tinzan", zone = "Mount Hyjal (Elderwild)", faction = "Horde",
      reqLevel = 54, chain = { 92592, 95026 }, -- reqSkill not stated in the guide -- verify
      note = "Rewards Pattern: Runecloth Cuffs. Bring 6 Bolt of Runecloth; finish Final Death and Blight No More first. Tailors only." },
    { id = 93394, name = "Meeting the Magister", npc = "Melanori", zone = "Shen'dralas", faction = "Both",
      chain = { 92914, 96010, 96018, 93016 },
      note = "Last of the chain (Strange Pylons ... Meeting the Magister) that lets you talk to Melanori, who trains Apprentice to Expert." }, -- npc is the trainer, not the quest giver -- verify
  },
})
