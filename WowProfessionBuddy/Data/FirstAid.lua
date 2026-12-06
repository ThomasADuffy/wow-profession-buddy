-- First Aid 1-300 for WoW Forever.
-- Route based on https://www.wow-professions.com/forever/first-aid-leveling-guide and
-- /forever/first-aid-trainers (guide content (c) WoW-Professions.com, credited in README).
-- Spell and reagent IDs from the guide's Wowhead links. Bandage item IDs are the classic ones
-- (not linked in the guide) and are marked "-- verify".
local _, ns = ...

local LINEN, WOOL, SILK, MAGEWEAVE, RUNECLOTH = 2589, 2592, 4306, 4338, 14047
local AJ = { "Apprentice", "Journeyman" } -- these trainers teach 1-150

local function R(id, name, n) return { id = id, name = name, n = n } end
local function V(id, name, n) return { id = id, name = name, n = n, vendor = true } end
local TRAINER = function(rank) return { { type = "trainer", rank = rank } } end

local BOOK_VENDORS = {
  { name = "Deneb Walker", zone = "Arathi Highlands (Stromgarde Keep)", faction = "Alliance" },
  { name = "Balai Lok'Wein", zone = "Dustwallow Marsh (Brackenwall Village)", faction = "Horde" },
}
local function manualSources(cost)
  return {
    { type = "vendor", npc = "Deneb Walker", zone = "Arathi Highlands (Stromgarde Keep)", faction = "Alliance", cost = cost },
    { type = "vendor", npc = "Balai Lok'Wein", zone = "Dustwallow Marsh (Brackenwall Village)", faction = "Horde", cost = cost },
    { type = "other", note = "Auction House" },
  }
end

ns.Data:Register({
  name = "First Aid",
  skillLine = 129,
  icon = "Interface\\Icons\\Spell_Holy_SealOfSacrifice",

  ranks = {
    { name = "Apprentice", min = 1,   max = 75,  reqSkill = 0,   reqLevel = 1, cost = 100 },
    { name = "Journeyman", min = 75,  max = 150, reqSkill = 50,  reqLevel = 1, cost = 500 },
    { name = "Expert",     min = 150, max = 225, reqSkill = 125, reqLevel = 1, cost = 10000,
      via = "book", item = 16084, itemName = "Expert First Aid - Under Wraps", npcs = BOOK_VENDORS,
      note = "Buy the book (no level requirement), and the two manuals below while you are there." },
    { name = "Artisan",    min = 225, max = 300, reqSkill = 225, reqLevel = 35,
      via = "quest", quest = { Horde = 6622, Alliance = 6624 },
      npcs = {
        { name = "Doctor Gustaf VanHowzen", zone = "Dustwallow Marsh (Theramore, Foothold Citadel)", faction = "Alliance" },
        { name = "Doctor Gregory Victor", zone = "Arathi Highlands (Hammerfall)", faction = "Horde" },
      },
      note = "Triage quest: bandage 15 patients, critical ones first. Bring ~90 Mageweave and ~70 Runecloth; "
        .. "the same doctor teaches the next three bandages." },
  },

  trainers = {
    { rank = AJ, name = "Arnok", zone = "Orgrimmar (Valley of Spirits)", faction = "Horde" },
    { rank = AJ, name = "Pand Stonebinder", zone = "Thunder Bluff (Spirit Rise)", faction = "Horde" },
    { rank = AJ, name = "Mary Edras", zone = "Undercity (Rogues' Quarter)", faction = "Horde" },
    { rank = AJ, name = "Rawrk", zone = "Durotar (Razor Hill)", faction = "Horde" },
    { rank = AJ, name = "Vira Younghoof", zone = "Mulgore (Bloodhoof Village)", faction = "Horde" },
    { rank = AJ, name = "Nurse Neela", zone = "Tirisfal Glades (Brill)", faction = "Horde" },
    { rank = AJ, name = "Melasa Fairmend", zone = "Zephras Isle (Valanaar)", faction = "Both" },
    { rank = AJ, name = "Naleeia Tattermend", zone = "Zephras Isle (Shen'dar Village)", faction = "Both" },
    { rank = AJ, name = "Dannelor", zone = "Darnassus (Craftsmen's Terrace)", faction = "Alliance" },
    { rank = AJ, name = "Nissa Firestone", zone = "Ironforge (The Great Forge)", faction = "Alliance" },
    { rank = AJ, name = "Shaina Fuller", zone = "Stormwind City (Cathedral of Light)", faction = "Alliance" },
    { rank = AJ, name = "Angelique Butler", zone = "Dalaran (Alterac Mountains)", faction = "Alliance" },
    { rank = AJ, name = "Thamner Pol", zone = "Dun Morogh (Thunderbrew Distillery)", faction = "Alliance" },
    { rank = AJ, name = "Michelle Belle", zone = "Elwynn Forest (Goldshire)", faction = "Alliance" },
    { rank = AJ, name = "Byancie", zone = "Teldrassil (Dolanaar)", faction = "Alliance" },
    { rank = AJ, name = "Fremal Doohickey", zone = "Wetlands (Deepwater Tavern)", faction = "Alliance" },
  },

  npcs = {
    ["Arnok"]                   = { map = 1454, x = 34.1, y = 84.4 },
    ["Pand Stonebinder"]        = { map = 1456, x = 29.2, y = 21.0 },
    ["Mary Edras"]              = { map = 1458, x = 73.5, y = 55.5 },
    ["Rawrk"]                   = { map = 1411, x = 54.2, y = 42.0 },
    ["Vira Younghoof"]          = { map = 1412, x = 46.1, y = 63.9 },
    ["Nurse Neela"]             = { map = 1420, x = 61.8, y = 52.8 },
    ["Melasa Fairmend"]         = { map = 2521, x = 63.1, y = 72.6 },
    ["Naleeia Tattermend"]      = { map = 2521, x = 43.1, y = 46.3 },
    ["Dannelor"]                = { map = 1457, x = 51.7, y = 12.5 },
    ["Nissa Firestone"]         = { map = 1455, x = 54.9, y = 58.5 },
    ["Shaina Fuller"]           = { map = 1453, x = 52.9, y = 44.7 },
    ["Angelique Butler"]        = { map = 1416, x = 17.1, y = 61.0 },
    ["Thamner Pol"]             = { map = 1426, x = 47.2, y = 52.5 },
    ["Michelle Belle"]          = { map = 1429, x = 43.4, y = 65.6 },
    ["Byancie"]                 = { map = 1438, x = 55.3, y = 56.8 },
    ["Fremal Doohickey"]        = { map = 1437, x = 10.8, y = 61.3 },
    ["Balai Lok'Wein"]          = { map = 1445, x = 36.5, y = 30.4 },
    ["Deneb Walker"]            = { map = 1417, x = 27.1, y = 58.8 },
    ["Doctor Gregory Victor"]   = { map = 1417, x = 73.4, y = 36.8 },
    ["Doctor Gustaf VanHowzen"] = { map = 1445, x = 67.8, y = 49.0 },
  },

  recipes = {
    { spell = 3275, name = "Linen Bandage", item = 1251, skill = 1, -- verify item
      reagents = { R(LINEN, "Linen Cloth", 1) }, sources = TRAINER("Apprentice") },
    { spell = 3276, name = "Heavy Linen Bandage", item = 2581, skill = 40, -- verify item
      reagents = { R(LINEN, "Linen Cloth", 2) }, sources = TRAINER("Apprentice") },
    { spell = 1244431, name = "Minor Healing Potion", skill = 1, -- Forever recipe; crafted item id not in guide
      reagents = { R(2447, "Peacebloom", 1), V(2678, "Mild Spices", 1), V(3371, "Empty Vial", 1) },
      sources = TRAINER("Apprentice") },
    { spell = 3277, name = "Wool Bandage", item = 3530, skill = 80, -- verify item
      reagents = { R(WOOL, "Wool Cloth", 1) }, sources = TRAINER("Journeyman") },
    { spell = 3278, name = "Heavy Wool Bandage", item = 3531, skill = 115, -- verify item
      reagents = { R(WOOL, "Wool Cloth", 2) }, sources = TRAINER("Journeyman") },
    { spell = 1259342, name = "Simple Poultice", skill = 90, -- Forever recipe
      reagents = { R(3174, "Spider Ichor", 1), V(2678, "Mild Spices", 1), V(2723, "Bottle of Dalaran Noir", 1) },
      sources = TRAINER("Journeyman") },
    { spell = 1244433, name = "Healing Potion", skill = 125, -- Forever recipe
      reagents = { R(2453, "Bruiseweed", 1), V(2692, "Hot Spices", 1), V(3372, "Leaded Vial", 1) },
      sources = TRAINER("Journeyman") },
    { spell = 7928, name = "Silk Bandage", item = 6450, skill = 150, -- verify item
      reagents = { R(SILK, "Silk Cloth", 1) }, sources = TRAINER("Journeyman"),
      note = "The last recipe the trainers teach; learn it before you leave." },
    { spell = 7929, name = "Heavy Silk Bandage", item = 6451, skill = 180, recipeItem = 16112, -- verify item
      reagents = { R(SILK, "Silk Cloth", 2) }, sources = manualSources(2200) },
    { spell = 10840, name = "Mageweave Bandage", item = 8544, skill = 210, recipeItem = 16113, -- verify item
      reagents = { R(MAGEWEAVE, "Mageweave Cloth", 1) }, sources = manualSources(5000) },
    { spell = 10841, name = "Heavy Mageweave Bandage", item = 8545, skill = 240, -- verify item
      reagents = { R(MAGEWEAVE, "Mageweave Cloth", 2) },
      sources = { { type = "quest", npc = "Doctor Gustaf VanHowzen", zone = "Dustwallow Marsh (Theramore)", faction = "Alliance", note = "after Triage" },
                  { type = "quest", npc = "Doctor Gregory Victor", zone = "Arathi Highlands (Hammerfall)", faction = "Horde", note = "after Triage" } } },
    { spell = 18629, name = "Runecloth Bandage", item = 14529, skill = 260, -- verify item
      reagents = { R(RUNECLOTH, "Runecloth", 1) },
      sources = { { type = "quest", npc = "Doctor Gustaf VanHowzen", zone = "Dustwallow Marsh (Theramore)", faction = "Alliance", note = "after Triage" },
                  { type = "quest", npc = "Doctor Gregory Victor", zone = "Arathi Highlands (Hammerfall)", faction = "Horde", note = "after Triage" } } },
    { spell = 18630, name = "Heavy Runecloth Bandage", item = 14530, skill = 290, -- verify item
      reagents = { R(RUNECLOTH, "Runecloth", 2) },
      sources = { { type = "quest", npc = "Doctor Gustaf VanHowzen", zone = "Dustwallow Marsh (Theramore)", faction = "Alliance", note = "after Triage" },
                  { type = "quest", npc = "Doctor Gregory Victor", zone = "Arathi Highlands (Hammerfall)", faction = "Horde", note = "after Triage" } } },
    { spell = 1244436, name = "Major Healing Potion", skill = 275, recipeItem = 255729, -- Forever recipe
      reagents = { R(13464, "Golden Sansam", 1), V(3713, "Soothing Spices", 3), V(8925, "Crystal Vial", 1) }, -- verify Golden Sansam / Soothing Spices ids
      sources = { { type = "vendor", npc = "Pexmit", zone = "Mount Hyjal", faction = "Both", cost = 80000 },
                  { type = "quest", npc = "Ortak Lomgok", zone = "Mount Hyjal (Elderwild)", faction = "Horde", note = "A Rest Without Pain" },
                  { type = "other", note = "Auction House (buy if under 8g)" } } },
  },

  steps = {
    { type = "train", rank = "Apprentice", at = 0, reqLevel = 1, cost = 100 },
    { type = "craft", from = 1, to = 40, count = 50, spell = 3275,
      alt = "Have herbs instead of cloth? Minor Healing Potion x86 takes you 1-75 (Peacebloom + Mild Spices + Empty Vial)." },
    { type = "craft", from = 40, to = 75, count = 49, spell = 3276 },
    { type = "train", rank = "Journeyman", at = 50, reqLevel = 1, cost = 500 },
    { type = "craft", from = 75, to = 80, count = 16, spell = 3276 },
    { type = "craft", from = 80, to = 115, count = 55, spell = 3277,
      alt = "Buying everything? From 90: Simple Poultice x54 to 125, then Healing Potion x31 to 150." },
    { type = "craft", from = 115, to = 150, count = 54, spell = 3278 },
    { type = "train", rank = "Expert", at = 125, reqLevel = 1, cost = 10000,
      note = "Learn Silk Bandage from your trainer before you travel." },
    { type = "craft", from = 150, to = 180, count = 47, spell = 7928 },
    { type = "recipe", spell = 7929, recipeItem = 16112, name = "Manual: Heavy Silk Bandage", at = 180 },
    { type = "craft", from = 180, to = 210, count = 47, spell = 7929 },
    { type = "recipe", spell = 10840, recipeItem = 16113, name = "Manual: Mageweave Bandage", at = 210 },
    { type = "craft", from = 210, to = 225, count = 19, spell = 10840 },
    { type = "train", rank = "Artisan", at = 225, reqLevel = 35 },
    { type = "craft", from = 225, to = 240, count = 29, spell = 10840 },
    { type = "craft", from = 240, to = 260, count = 30, spell = 10841, note = "The doctor teaches it at 240." },
    { type = "craft", from = 260, to = 290, count = 47, spell = 18629, note = "The doctor teaches it at 260.",
      alt = "Want sellable potions? Stop bandages at 275 and make Major Healing Potion x30 to 300 (recipe: Manual: Major Healing Potion)." },
    { type = "craft", from = 290, to = 300, count = 12, spell = 18630, note = "The doctor teaches it at 290." },
  },

  quests = {
    { id = 6624, name = "Triage", npc = "Doctor Gustaf VanHowzen", zone = "Dustwallow Marsh (Theramore)", faction = "Alliance",
      reqSkill = 225, reqLevel = 35, note = "Unlocks Artisan First Aid. If the doctor doesn't offer it, wait and talk to him again." },
    { id = 6622, name = "Triage", npc = "Doctor Gregory Victor", zone = "Arathi Highlands (Hammerfall)", faction = "Horde",
      reqSkill = 225, reqLevel = 35, note = "Unlocks Artisan First Aid. If the doctor doesn't offer it, wait and talk to him again." },
  },
})
