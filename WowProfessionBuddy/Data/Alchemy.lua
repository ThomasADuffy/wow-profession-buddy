-- Alchemy 1-300 for WoW Forever.
-- Route based on https://www.wow-professions.com/forever/alchemy-leveling-guide
-- (guide content (c) WoW-Professions.com, credited in README). Spell/item IDs from the
-- Wowhead Forever links in that guide.
-- Unverified values are marked "-- verify".
local _, ns = ...

local VIAL, LEADED, CRYSTAL = 3371, 3372, 8925

local function V(id, name, n) return { id = id, name = name, n = n, vendor = true } end
local function R(id, name, n) return { id = id, name = name, n = n } end
local function C(id, name, n) return { id = id, name = name, n = n, crafted = true } end

local PESTLEZUGG = { type = "vendor", npc = "Alchemist Pestlezugg", zone = "Tanaris (Gadgetzan)", faction = "Both" }

ns.Data:Register({
  name = "Alchemy",
  skillLine = 171,
  icon = "Interface\\Icons\\Trade_Alchemy",

  ranks = {
    { name = "Apprentice", min = 1,   max = 75,  reqSkill = 0,   reqLevel = 1,  cost = 10 },    -- verify cost unit
    { name = "Journeyman", min = 75,  max = 150, reqSkill = 50,  reqLevel = 10, cost = 500 },
    { name = "Expert",     min = 150, max = 225, reqSkill = 125, reqLevel = 20, cost = 5000 },
    { name = "Artisan",    min = 225, max = 300, reqSkill = 200, reqLevel = 35, cost = 50000 },
  },

  trainers = {
    -- Apprentice
    { rank = "Apprentice", name = "Whuut", zone = "Orgrimmar (The Drag)", faction = "Horde" },
    { rank = "Apprentice", name = "Kray", zone = "Thunder Bluff", faction = "Horde" },
    { rank = "Apprentice", name = "Doctor Martin Felben", zone = "Undercity", faction = "Horde" },
    { rank = "Apprentice", name = "Miao'zan", zone = "Durotar (Sen'jin Village)", faction = "Horde" },
    { rank = "Apprentice", name = "Carolai Anise", zone = "Tirisfal Glades (Brill)", faction = "Horde" },
    { rank = "Apprentice", name = "Master Mycologist Shurome", zone = "Felwood (Emerald Sanctuary)", faction = "Both" },
    { rank = "Apprentice", name = "Iaadaria Bitterwind", zone = "Zephras Isle (Valanaar)", faction = "Both" },
    { rank = "Apprentice", name = "Nyassa Swiftdraught", zone = "Zephras Isle (Shen'dar Village)", faction = "Both" },
    { rank = "Apprentice", name = "Valiena Swiftgale", zone = "Zephras Isle (Valanaar)", faction = "Both" },
    { rank = "Apprentice", name = "Milla Fairancora", zone = "Darnassus", faction = "Alliance" },
    { rank = "Apprentice", name = "Vosur Brakthel", zone = "Ironforge", faction = "Alliance" },
    { rank = "Apprentice", name = "Tel'Athir", zone = "Stormwind City", faction = "Alliance" },
    { rank = "Apprentice", name = "Linzy Blackbolt", zone = "Dalaran", faction = "Alliance" },
    { rank = "Apprentice", name = "Alchemist Mallory", zone = "Elwynn Forest", faction = "Alliance" },
    { rank = "Apprentice", name = "Cyndra Kindwhisper", zone = "Teldrassil (Dolanaar)", faction = "Alliance" },
    { rank = "Apprentice", name = "Ghak Healtouch", zone = "Loch Modan (Thelsamar)", faction = "Alliance" },
    -- Journeyman
    { rank = "Journeyman", name = "Yelmak", zone = "Orgrimmar", faction = "Horde" },
    { rank = "Journeyman", name = "Bena Winterhoof", zone = "Thunder Bluff", faction = "Horde" },
    { rank = "Journeyman", name = "Doctor Marsh", zone = "Undercity", faction = "Horde" },
    { rank = "Journeyman", name = "Serge Hinott", zone = "Hillsbrad Foothills (Tarren Mill)", faction = "Horde" },
    { rank = "Journeyman", name = "Jaxin Chong", zone = "Stranglethorn Vale (Booty Bay)", faction = "Both" },
    { rank = "Journeyman", name = "Master Mycologist Shurome", zone = "Felwood (Emerald Sanctuary)", faction = "Both" },
    { rank = "Journeyman", name = "Sylvanna Forestmoon", zone = "Darnassus", faction = "Alliance" },
    { rank = "Journeyman", name = "Tally Berryfizz", zone = "Ironforge", faction = "Alliance" },
    { rank = "Journeyman", name = "Lilyssia Nightbreeze", zone = "Stormwind City", faction = "Alliance" },
    { rank = "Journeyman", name = "Kylanna", zone = "Ashenvale (Silverwind Refuge)", faction = "Alliance" },
    { rank = "Journeyman", name = "Linzy Blackbolt", zone = "Dalaran", faction = "Alliance" },
    { rank = "Journeyman", name = "Alchemist Narett", zone = "Dustwallow Marsh (Theramore Isle)", faction = "Alliance" },
    -- Expert
    { rank = "Expert", name = "Doctor Herbert Halsey", zone = "Undercity", faction = "Horde" },
    { rank = "Expert", name = "Master Mycologist Shurome", zone = "Felwood (Emerald Sanctuary)", faction = "Both" },
    { rank = "Expert", name = "Ainethil", zone = "Darnassus", faction = "Alliance" },
    { rank = "Expert", name = "Linzy Blackbolt", zone = "Dalaran", faction = "Alliance" },
    -- Artisan
    { rank = "Artisan", name = "Master Mycologist Shurome", zone = "Felwood (Emerald Sanctuary)", faction = "Both" },
    { rank = "Artisan", name = "Rogvar", zone = "Swamp of Sorrows (Stonard)", faction = "Horde" },
    { rank = "Artisan", name = "Kylanna Windwhisper", zone = "Feralas (Feathermoon Stronghold)", faction = "Alliance" },
  },

  recipes = {
    { spell = 1245250, name = "Elixir of Minor Force", skill = 1, -- Forever-specific spell id; verify
      reagents = { R(765, "Silverleaf", 1), V(VIAL, "Empty Vial", 1) },
      sources = { { type = "trainer", rank = "Apprentice" } } },
    { spell = 7183, name = "Elixir of Minor Defense", item = 5997, skill = 1,
      reagents = { R(765, "Silverleaf", 1), R(2447, "Peacebloom", 1), V(VIAL, "Empty Vial", 1) },
      sources = { { type = "trainer", rank = "Apprentice" } } },
    { spell = 2331, name = "Minor Mana Potion", item = 2455, skill = 25,
      reagents = { R(785, "Mageroyal", 1), R(2447, "Peacebloom", 1), V(VIAL, "Empty Vial", 1) },
      sources = { { type = "trainer", rank = "Apprentice" } } },
    { spell = 2334, name = "Elixir of Minor Fortitude", item = 2458, skill = 50,
      reagents = { R(2449, "Earthroot", 2), R(2447, "Peacebloom", 1), V(VIAL, "Empty Vial", 1) },
      sources = { { type = "trainer", rank = "Apprentice" } } },
    { spell = 6617, name = "Rage Potion", item = 5631, skill = 60, recipeItem = 5640,
      reagents = { R(5635, "Sharp Claw", 1), R(2450, "Briarthorn", 1), V(VIAL, "Empty Vial", 1) },
      sources = {
        { type = "vendor", npc = "Hagrus", zone = "Orgrimmar", faction = "Horde", note = "Limited supply" },
        { type = "vendor", npc = "Ranik", zone = "The Barrens (Ratchet)", faction = "Both", note = "Limited supply" },
        { type = "vendor", npc = "Xandar Goodbeard", zone = "Loch Modan", faction = "Alliance", note = "Limited supply" },
        { type = "other", note = "Auction House" },
      } },
    { spell = 3171, name = "Elixir of Wisdom", item = 3383, skill = 90,
      reagents = { R(785, "Mageroyal", 1), R(2450, "Briarthorn", 2), V(VIAL, "Empty Vial", 1) },
      sources = { { type = "trainer", rank = "Journeyman" } } },
    { spell = 3173, name = "Lesser Mana Potion", item = 3385, skill = 120,
      reagents = { R(785, "Mageroyal", 1), R(3820, "Stranglekelp", 1), V(VIAL, "Empty Vial", 1) },
      sources = { { type = "trainer", rank = "Journeyman" } } },
    { spell = 7837, name = "Fire Oil", item = 6371, yields = 2, skill = 130,
      reagents = { R(6359, "Firefin Snapper", 2), V(VIAL, "Empty Vial", 1) },
      sources = { { type = "trainer", rank = "Journeyman" } } },
    { spell = 7845, name = "Elixir of Fire Power", item = 6373, skill = 140,
      reagents = { C(6371, "Fire Oil", 2), R(3356, "Kingsblood", 1), V(LEADED, "Leaded Vial", 1) },
      sources = { { type = "trainer", rank = "Journeyman" } } },
    { spell = 3452, name = "Mana Potion", item = 3827, skill = 160,
      reagents = { R(3820, "Stranglekelp", 1), R(3356, "Kingsblood", 1), V(LEADED, "Leaded Vial", 1) },
      sources = { { type = "trainer", rank = "Expert" } } },
    { spell = 7259, name = "Nature Protection Potion", item = 6052, skill = 190, recipeItem = 6057,
      reagents = { R(3357, "Liferoot", 1), R(3820, "Stranglekelp", 1), V(LEADED, "Leaded Vial", 1) },
      sources = {
        { type = "vendor", npc = "Alchemist Pestlezugg", zone = "Tanaris (Gadgetzan)", faction = "Both", cost = 2000 }, -- verify cost
        { type = "vendor", npc = "Glyx Brewright", zone = "Stranglethorn Vale (Booty Bay)", faction = "Both" },
        { type = "vendor", npc = "Logannas", zone = "Feralas (Feathermoon Stronghold)", faction = "Alliance" },
        { type = "vendor", npc = "Bronk", zone = "Feralas (Camp Mojache)", faction = "Horde" },
      } },
    { spell = 11459, name = "Philosopher's Stone", item = 9149, skill = 225, recipeItem = 9303,
      reagents = { R(3575, "Iron Bar", 4), R(9262, "Black Vitriol", 1), R(8831, "Purple Lotus", 4), R(4625, "Firebloom", 4) },
      sources = { { type = "vendor", npc = PESTLEZUGG.npc, zone = PESTLEZUGG.zone, faction = "Both", cost = 8000 } } }, -- verify cost
    { spell = 11479, name = "Transmute: Iron to Gold", item = 3577, skill = 225, recipeItem = 9304,
      reagents = { R(3575, "Iron Bar", 1) },
      sources = { { type = "vendor", npc = PESTLEZUGG.npc, zone = PESTLEZUGG.zone, faction = "Both" } } },
    { spell = 11480, name = "Transmute: Mithril to Truesilver", item = 6037, skill = 225, recipeItem = 9305,
      reagents = { R(3860, "Mithril Bar", 1) },
      sources = { { type = "vendor", npc = PESTLEZUGG.npc, zone = PESTLEZUGG.zone, faction = "Both" } } },
    { spell = 11465, name = "Elixir of Greater Intellect", item = 9179, skill = 235,
      reagents = { R(8839, "Blindweed", 1), R(3358, "Khadgar's Whisker", 1), V(CRYSTAL, "Crystal Vial", 1) },
      sources = { { type = "trainer", rank = "Artisan" } } },
    { spell = 17551, name = "Stonescale Oil", item = 13423, yields = 2, skill = 250,
      reagents = { R(13422, "Stonescale Eel", 1), V(LEADED, "Leaded Vial", 1) },
      sources = { { type = "trainer", rank = "Artisan" } } },
    { spell = 17553, name = "Superior Mana Potion", item = 13443, skill = 260, recipeItem = 13477,
      reagents = { R(8838, "Sungrass", 2), R(8839, "Blindweed", 2), V(CRYSTAL, "Crystal Vial", 1) },
      sources = {
        { type = "vendor", npc = "Algernon", zone = "Undercity", faction = "Horde" },
        { type = "vendor", npc = "Ulthir", zone = "Darnassus", faction = "Alliance" },
      } },
    { spell = 17554, name = "Elixir of Greater Defense", item = 13445, skill = 265, recipeItem = 13478,
      reagents = { C(13423, "Stonescale Oil", 2), R(8838, "Sungrass", 1), V(CRYSTAL, "Crystal Vial", 1) },
      sources = {
        { type = "vendor", npc = "Kor'geld", zone = "Orgrimmar", faction = "Horde", cost = 13000 },        -- verify cost
        { type = "vendor", npc = "Soolie Berryfizz", zone = "Ironforge", faction = "Alliance", cost = 13000 },
      },
      note = "The recipe item is named \"Elixir of Superior Defense\" but teaches Elixir of Greater Defense." },
    { spell = 17187, name = "Transmute: Arcanite", item = 12360, skill = 275, recipeItem = 12958, -- verify spell id on Forever
      reagents = { R(12359, "Thorium Bar", 1), R(12363, "Arcane Crystal", 1) },
      sources = { { type = "vendor", npc = PESTLEZUGG.npc, zone = PESTLEZUGG.zone, faction = "Both", cost = 50000 } } }, -- verify cost
  },

  steps = {
    { type = "train", rank = "Apprentice", at = 0, reqLevel = 1, cost = 10 },
    { type = "craft", from = 1, to = 11, count = 10, spell = 1245250 },
    { type = "craft", from = 11, to = 56, count = 45, spell = 7183 },
    { type = "train", rank = "Journeyman", at = 50, reqLevel = 10, cost = 500 },
    { type = "craft", from = 56, to = 70, count = 15, spell = 2331 },
    { type = "craft", from = 70, to = 90, count = 23, spell = 2334,
      alt = "Rage Potion x20 (orange until 90, so fewer crafts) if you have the limited-supply recipe." },
    { type = "craft", from = 90, to = 120, count = 30, spell = 3171 },
    { type = "craft", from = 120, to = 130, count = 10, spell = 3173,
      note = "Lesser Mana stays useful to ~145, but switch to Fire Oil at 130." },
    { type = "train", rank = "Expert", at = 125, reqLevel = 20, cost = 5000 },
    { type = "craft", from = 130, to = 150, count = 20, spell = 7837,
      note = "Makes 2 per craft. Keep 32 Fire Oil for Elixir of Fire Power." },
    { type = "craft", from = 150, to = 166, count = 16, spell = 7845 },
    { type = "craft", from = 166, to = 195, count = 35, spell = 3452,
      note = "Mana Potion is taught by Expert trainers." },
    { type = "recipe", spell = 7259, recipeItem = 6057, name = "Recipe: Nature Protection Potion", at = 190, doneAt = 195,
      note = "Under level 35? Glyx Brewright in Booty Bay also sells it." },
    { type = "craft", from = 195, to = 225, count = 36, spell = 7259 },
    { type = "train", rank = "Artisan", at = 200, reqLevel = 35, cost = 50000 },
    { type = "craft", from = 225, to = 235, count = 31, spell = 7259, note = "Green for the last few points." },
    { type = "recipe", spell = 11459, recipeItem = 9303, name = "Recipe: Philosopher's Stone", at = 225 },
    { type = "craft", from = 225, to = 235, count = 1, spell = 11459, once = true,
      note = "Required in your bags for every transmute." },
    { type = "recipe", spell = 11479, recipeItem = 9304, name = "Recipe: Transmute Iron to Gold", at = 225, optional = true,
      note = "Optional 225-240 alternative (1 hour cooldown)." },
    { type = "recipe", spell = 11480, recipeItem = 9305, name = "Recipe: Transmute Mithril to Truesilver", at = 225, optional = true,
      note = "Optional 225-240 alternative (1 hour cooldown)." },
    { type = "craft", from = 235, to = 250, count = 15, spell = 11465,
      note = "Taught by Artisan trainers." },
    { type = "craft", from = 250, to = 260, count = 47, spell = 17551,
      note = "Makes 2 per craft; the oil is used for 265-300.",
      alt = "If Stonescale Eel is too pricey: ~21 more Elixir of Greater Intellect to 265, then Superior Mana Potion x55 for 265-300." },
    { type = "craft", from = 260, to = 265, count = 12, spell = 11465 },
    { type = "recipe", spell = 17554, recipeItem = 13478, name = "Recipe: Elixir of Superior Defense", at = 265,
      note = "Teaches Elixir of Greater Defense." },
    { type = "craft", from = 265, to = 300, count = 44, spell = 17554 },
    { type = "recipe", spell = 17187, recipeItem = 12958, name = "Recipe: Transmute Arcanite", at = 275, optional = true,
      note = "Not needed for leveling, but worth buying at 275." },
  },
})
