# Profession Buddy (WoW Forever)

In-game profession leveling companion for **WoW Forever**.

A journal-style window: your professions on the left, a page per profession on the right with your skill and next step, and three tabs:

- **Leveling**: a 1-300 route per profession (Cooking and Fishing can switch to a combined "Fishing + Cooking together" route), including when to train each rank and which recipes to buy, with your current step highlighted, crafts left, and materials (have / need, counting bags + bank).
- **Training**: rank-ups with requirements and trainers for your faction, recipes to buy and where, and profession quests.
- **Recipes**: search every recipe by name, reagent, vendor or zone; see its sources and the recipe + crafted item tooltips side by side.

Also:

- **Map pins**: trainers and vendors show their coordinates; click one to put a pin on your map (and in TomTom, if installed).
- Prices are shown with gold / silver / copper coin icons.
- **Minimap button**: left-click toggles the window, right-click opens settings, drag to move it.
- **Settings**: minimap button, window lock, TomTom pins, other-faction NPCs, plus rescan / reset / reload buttons. Also listed under Options > AddOns.
- The window is movable, resizable (bottom-right grip) and can be minimized to its title bar.

Commands: `/pb` (toggle), `/pb config` (settings), `/pb minimap` (show/hide minimap button), `/pb reset` (reset window), `/pb scan` (rescan professions). Also available from the addon compartment (minimap addon menu).

## Installing

1. Download `WowProfessionBuddy-<version>.zip` from the [Releases page](https://github.com/ThomasADuffy/wow-profession-buddy/releases).
2. Unzip it into `World of Warcraft\_forever_\Interface\AddOns\` so you end up with `AddOns\WowProfessionBuddy\WowProfessionBuddy.toc`.
3. Restart the game and type `/pb`.

## Credits & data sources

The leveling routes, shopping lists, trainer lists and recipe vendors in this addon are based on the **WoW Forever profession guides by [WoW-Professions.com](https://www.wow-professions.com/forever)**. All credit for the routes goes to them; please visit the site for the full guides and explanations. Guide content © WoW-Professions.com. If you are the site owner and want anything changed or removed, please open an issue.

Item, spell, NPC and quest IDs come from the [Wowhead Forever](https://www.wowhead.com/forever) links in those guides; trainer and vendor coordinates come from the map pins on the guide pages. Tooltips, skill levels and item counts are read from the game client at runtime.

## Status

Early development (beta). Guides for all twelve professions (Alchemy, Blacksmithing, Enchanting, Engineering, Leatherworking, Tailoring, Mining, Herbalism, Skinning, First Aid, Cooking, Fishing) plus Lockpicking for rogues, and a combined Fishing + Cooking route. Values the guides don't state are marked `-- verify` in the data files and still need checking in game.

## Development

The addon lives in `WowProfessionBuddy/`. Link it into the game's AddOns folder (PowerShell, adjust the game path):

```powershell
New-Item -ItemType Junction -Path "C:\Program Files (x86)\World of Warcraft\<forever folder>\Interface\AddOns\WowProfessionBuddy" -Target "$PWD\WowProfessionBuddy"
```

Then `/reload` in game after changes. The profession data format is documented in `WowProfessionBuddy/Data/Registry.lua`.
