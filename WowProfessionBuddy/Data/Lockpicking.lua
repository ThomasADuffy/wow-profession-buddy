-- Lockpicking 1-300 for WoW Forever (Rogue only).
-- Route based on https://www.wow-professions.com/forever/lockpicking-leveling-guide
-- (guide content (c) WoW-Professions.com, credited in README).
-- The guide has no trainers page, ranks, quests or tools: Lockpicking is a Rogue class skill and is
-- capped at 5x the character level. skillLine, icon, the learn level and how it's learned are not
-- from the guide and are marked "-- verify". The only Wowhead links in the guide are two game
-- objects (Waterlogged Footlocker 179487 on the shore, 179489 in the water); the schema has no
-- object field, so they are only noted in comments.
local _, ns = ...

ns.Data:Register({
  name = "Lockpicking",
  skillLine = 633, -- verify
  icon = "Interface\\Icons\\Spell_Nature_MoonKey", -- verify
  gathering = true,
  class = "ROGUE",

  ranks = {
    { name = "Lockpicking", min = 1, max = 300, reqSkill = 0, reqLevel = 16, -- verify level
      note = "Rogues learn Pick Lock from their class trainer. Max skill is 5x your level "
        .. "(20 for 100, 30 for 150, 45 for 225, 60 for 300)." }, -- verify how it's learned
  },

  trainers = {},
  npcs = {},
  recipes = {},

  steps = {
    { type = "note", at = 0,
      text = "Lockpicking can't go above 5x your level: level 20 for 100, 30 for 150, 45 for 225, 60 for 300." },

    { type = "gather", from = 1, to = 100, zone = "The Barrens (pirate ship near Ratchet)", faction = "Horde",
      text = "Pick the Buccaneer's Strongboxes inside the ship; they respawn within seconds, so two rogues can share.",
      note = "Needs level 20 to finish. Leave The Jewel of the Southsea chest at the bottom of the ship alone "
        .. "while low level: it spawns a deadly mob." },
    { type = "gather", from = 1, to = 100, zone = "Redridge Mountains (north of Lake Everstill)", faction = "Alliance",
      text = "Pick the Practice Lockboxes; they respawn very fast.",
      note = "Needs level 20 to finish." },

    -- Waterlogged Footlocker: object 179487 (shore), 179489 (in the water)
    { type = "gather", from = 100, to = 150, zone = "Ashenvale (Zoram Strand)",
      text = "Pick the Waterlogged Footlockers on land along the shore.",
      note = "Needs level 30 to finish. From 110 the Waterlogged Footlockers in the water work too; "
        .. "without competition the shore ones are enough for 150." },

    { type = "gather", from = 150, to = 175, zone = "Badlands (Angor Fortress)",
      text = "Pick the Battered Footlockers upstairs.",
      note = "Pickpocketed lockboxes from the mobs here are too low to give skill." },
    { type = "gather", from = 175, to = 225, zone = "Badlands (Angor Fortress)",
      text = "Add the Dented Footlockers downstairs; they give a point every time until 215 and still work to 225.",
      note = "Needs level 45 to finish." },

    { type = "gather", from = 225, to = 300, zone = "Searing Gorge (The Slag Pit)",
      text = "Pick the Dented Footlockers in the cave: the lower ones (need 200) until they go grey, "
        .. "then the upper ones (need 225), which last to 300.",
      note = "Needs level 60 to finish. The upper footlockers turn green at 290, so the last points are slower. "
        .. "Pickpocketed boxes here give little skill.",
      alt = "Too many rogues? Lost Rigger Cove (pirate camp, east coast of Tanaris) has the same 225 Dented Footlockers, good to 300." },
  },

  quests = {},
})
