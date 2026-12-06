-- Combined route: level Fishing and Cooking together 1-300 (cook the fish you catch).
-- Route based on https://www.wow-professions.com/forever/fishing-and-cooking-leveling-guide
-- (guide content (c) WoW-Professions.com, credited in README).
-- Shown as an alternative route under both Cooking and Fishing; each step says whose skill it uses.
-- Must load after Data\Cooking.lua and Data\Fishing.lua (it reuses their recipes, ranks and trainers).
local _, ns = ...

local C, F = 185, 356 -- Cooking, Fishing skill lines

-- NPCs this guide uses that the Cooking/Fishing files don't already locate
ns.Data.npcs["Belandiel Farflight"] = { map = 2521, x = 44.8, y = 45.1 } -- Shen'dar Village, Zephras Isle
ns.Data.npcs["Narret Shadowgrove"]  = { map = 1438, x = 55.3, y = 57.1 } -- Dolanaar, Teldrassil
ns.Data.npcs["Innkeeper Sikewa"]    = { map = 1443, x = 24.1, y = 68.2 } -- Shadowprey Village, Desolace
ns.Data.npcs["Sheendra Tallgrass"]  = { map = 1444, x = 74.5, y = 42.9 } -- Camp Mojache, Feralas
ns.Data.npcs["Vivianna"]            = { map = 1444, x = 31.3, y = 43.4 } -- Feathermoon Stronghold, Feralas

local route = {
  key = "fishcook",
  name = "Fishing + Cooking together",
  desc = "Every fish you catch is cooked, so Cooking levels for free while you fish.",
  mixed = true, -- tag each step with its profession

  tools = {
    { prof = F, id = 6256, name = "Fishing Pole", vendor = true, note = "Equip it to fish." },
    { prof = F, id = 6529, name = "Shiny Bauble", n = 5, vendor = true, to = 130, note = "Lure until 130." },
    { prof = F, id = 6533, name = "Aquadynamic Fish Attractor", n = 1, vendor = true, to = 255,
      note = "Buy one if you see it and keep it for the Feralas quest fish." },
    { prof = F, id = 6530, name = "Nightcrawlers", n = 7, vendor = true, from = 130, to = 255,
      note = "2 until 150, keep 5 for Dustwallow Marsh." },
    { prof = F, id = 6532, name = "Bright Baubles", n = 12, vendor = true, from = 255,
      note = "Feralas: Sheendra Tallgrass (Camp Mojache) or Vivianna (Feathermoon). One every 10 minutes." },
    { prof = C, id = 8932, name = "Alterac Swiss", n = 20, vendor = true, from = 175, to = 226,
      note = "For the Artisan Cooking quest (Clamlette Surprise)." },
    { prof = C, id = 12207, name = "Giant Egg", n = 12, from = 200, to = 226,
      note = "Clamlette Surprise: dropped by Rocs, Fire Rocs and Searing Rocs in Tanaris." },
    { prof = C, id = 7974, name = "Zesty Clam Meat", n = 10, from = 200, to = 226,
      note = "Clamlette Surprise: from Big-mouth Clams (Steeljaw Snappers, Surf Gliders in Tanaris)." },
  },

  steps = {
    -- Fishing 1-75 in a starting zone; buy the first recipes on the way
    { prof = F, type = "train", rank = "Apprentice", at = 0, reqLevel = 1, cost = 100 },
    { prof = C, type = "recipe", spell = 7751, recipeItem = 6325, name = "Recipe: Brilliant Smallfish", at = 1,
      note = "Buy it now with your pole and a Shiny Bauble (keep any Aquadynamic Fish Attractor you find)." },
    { prof = C, type = "recipe", spell = 7753, recipeItem = 6328, name = "Recipe: Longjaw Mud Snapper", at = 50,
      note = "Buy it now too if your vendor sells it." },
    { prof = F, type = "gather", from = 1, to = 75, faction = "Horde",
      zone = "Mulgore (Stonebull Lake)",
      text = "Shiny Bauble on, fish Stonebull Lake. Harn Longcast in Bloodhoof Village sells both recipes and the pole. "
        .. "About 45 Raw Brilliant Smallfish and 30 Raw Longjaw Mud Snapper; keep them all.",
      alt = "Durotar: coast by Lau'Tiki south of Sen'jin (mostly Raw Slitherskin Mackerel; recipe from Zansoa). "
        .. "Tirisfal: Brightwater Lake (recipe from Martine Tramblay). Zephras Isle: by the trainer in Shen'dar Village or Valanaar." },
    { prof = F, type = "gather", from = 1, to = 75, faction = "Alliance",
      zone = "Elwynn Forest (Crystal Lake)",
      text = "Shiny Bauble on, fish Crystal Lake east of Goldshire. Tharynn Bouden in Goldshire sells both recipes and the pole. "
        .. "About 45 Raw Brilliant Smallfish and 30 Raw Longjaw Mud Snapper; keep them all.",
      alt = "Dun Morogh: Iceflow Lake (recipe and pole from Gretta Ganter). Teldrassil: Lake Al'Ameth (trainer Astaia in Darnassus, "
        .. "recipes Nyoma, pole Narret Shadowgrove). Zephras Isle: by the trainer in Shen'dar Village or Valanaar (pole Belandiel Farflight)." },
    { prof = F, type = "train", rank = "Journeyman", at = 50, reqLevel = 10, cost = 500 },

    -- Fishing 75-130 in a capital, then cook it all: Cooking 1-100
    { prof = F, type = "gather", from = 75, to = 130, faction = "Horde",
      zone = "Your capital city",
      text = "Thunder Bluff pond by the Auction House, Orgrimmar pond in the Valley of Honor, or the Undercity canals (lots of junk). "
        .. "About 20 Brilliant Smallfish, 60 Longjaw Mud Snapper, 30 Bristle Whisker Catfish." },
    { prof = F, type = "gather", from = 75, to = 130, faction = "Alliance",
      zone = "Stormwind City (canals)",
      text = "Fish the canals. About 20 Brilliant Smallfish, 60 Longjaw Mud Snapper, 30 Bristle Whisker Catfish." },
    { prof = C, type = "recipe", spell = 7755, recipeItem = 6330, name = "Recipe: Bristle Whisker Catfish", at = 100,
      note = "Buy it while you're in the city (nobody sells it in Orgrimmar)." },
    { prof = C, type = "note", at = 0, faction = "Alliance",
      text = "In Stormwind, buy 20 Alterac Swiss from Ben Trias for the Artisan Cooking quest." },
    { prof = C, type = "train", rank = "Apprentice", at = 0, reqLevel = 1, cost = 100 },
    { prof = C, type = "craft", from = 1, to = 50, count = 55, spell = 7751, -- verify count
      note = "Cook every Raw Brilliant Smallfish. A few points short? Catch and cook a few more.",
      alt = "Fished in Durotar? Cook Slitherskin Mackerel instead (Recipe: Slitherskin Mackerel)." },
    { prof = C, type = "train", rank = "Journeyman", at = 50, reqLevel = 1, cost = 500 },
    { prof = C, type = "craft", from = 50, to = 100, count = 55, spell = 7753, -- verify count
      note = "Should take you past 100. If not, you'll catch more Longjaw later." },

    -- Expert Fishing, recipes from Booty Bay, Fishing 130-205
    { prof = F, type = "train", rank = "Expert", at = 125, reqLevel = 20, cost = 10000,
      note = "Check the Auction House first. In Booty Bay also buy the two recipes below from Kelsey Yance." },
    { prof = C, type = "recipe", spell = 20916, recipeItem = 17062, name = "Recipe: Mithril Head Trout", at = 175,
      note = "Buy now in Booty Bay (or the Auction House)." },
    { prof = C, type = "recipe", spell = 18241, recipeItem = 13941, name = "Recipe: Filet of Redgill", at = 250,
      note = "Buy now in Booty Bay (or the Auction House)." },
    { prof = F, type = "gather", from = 130, to = 205, faction = "Horde",
      zone = "Stonetalon (Sun Rock Retreat)",
      text = "Buy 7 Nightcrawlers from Kulwia, put one on and fish the small pond. About 95 Longjaw Mud Snapper and 145 Bristle Whisker Catfish." },
    { prof = F, type = "gather", from = 130, to = 205, faction = "Alliance",
      zone = "Ashenvale (Mystral Lake)",
      text = "Buy the Expert Cookbook and 7 Nightcrawlers from Shandrina, put one on and fish Mystral Lake. "
        .. "About 95 Longjaw Mud Snapper and 145 Bristle Whisker Catfish." },
    { prof = C, type = "note", at = 0, faction = "Horde",
      text = "Fly to Shadowprey Village (Desolace): Expert Cookbook from Wulan (top floor, eastern-most building), "
        .. "20 Alterac Swiss from Innkeeper Sikewa for the Artisan Cooking quest." },

    -- Cooking 100-175
    { prof = C, type = "train", rank = "Expert", at = 125, reqLevel = 1, cost = 10000,
      note = "Read the Expert Cookbook as soon as you reach 125; without it you stop gaining skill at 150." },
    { prof = C, type = "craft", from = 100, to = 175, count = 90, spell = 7755, -- verify count
      note = "Cook every Raw Bristle Whisker Catfish (and leftover Longjaw if still under 100). You'll catch more later if you fall short." },

    -- Dustwallow Marsh: Fishing 205-225, Artisan quest, Fishing 225-255
    { prof = F, type = "gather", from = 205, to = 225,
      zone = "Dustwallow Marsh (swamp)",
      text = "Fish anywhere in the swamp, not the ocean. Keep a Nightcrawler on until 225.",
      note = "Out of Nightcrawlers? Kilxx in Ratchet or Helenia Olden in Theramore sell them." },
    { prof = F, type = "train", rank = "Artisan", at = 225, reqLevel = 35,
      note = "Quest fish: Savage Coast Blue Sailfin (Stranglethorn west coast), Sar'theris Striker (Desolace coast; "
        .. "the northern tower works for Alliance), Misty Reed Mahi Mahi (Swamp of Sorrows, Misty Reed Strand), "
        .. "Feralas Ahi (Verdantis River west of the road bridge; use the Aquadynamic Fish Attractor or Bright Baubles)." },
    { prof = F, type = "gather", from = 225, to = 255,
      zone = "Dustwallow Marsh (swamp)",
      text = "Keep fishing the swamp, not the ocean (the ocean gives Rockscale Cod instead of Mithril Head Trout)." },

    -- Cooking 175-225, Artisan Cooking quest
    { prof = C, type = "craft", from = 175, to = 225, count = 55, spell = 20916, -- verify count
      note = "Cook in Brackenwall Village / Theramore or at a campfire. Keep the leftover Raw Mithril Head Trout for 225-250." },
    { prof = C, type = "train", rank = "Artisan", at = 225, reqLevel = 35,
      note = "No quest marker at high level? Turn on low-level quest tracking." },

    -- Feralas: Fishing 255-300, Cooking 225-300
    { prof = F, type = "gather", from = 255, to = 300,
      zone = "Feralas",
      text = "Fly to Camp Mojache (Horde) or Feathermoon Stronghold (Alliance), buy 12 Bright Baubles and fish any lake or river "
        .. "except Jademir Lake. Use a new bauble every 10 minutes." },
    { prof = C, type = "craft", from = 225, to = 250, count = 40, spell = 20916, -- verify count
      note = "Your leftover Raw Mithril Head Trout." },
    { prof = C, type = "craft", from = 250, to = 300, count = 65, spell = 18241, -- verify count
      note = "Cook the Raw Redgill from Feralas. Run out before 300? Fish a bit more." },
  },
}

ns.Data:AddRoute(C, route)
ns.Data:AddRoute(F, route)
