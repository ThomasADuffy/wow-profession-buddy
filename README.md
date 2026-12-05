# Profession Buddy (WoW Forever)

In-game profession leveling companion for **WoW Forever**.

- **Leveling** tab: a single 1-300 route per profession, including when to train each rank and which recipes to buy, with your current step highlighted, crafts left, and materials (have / need, counting bags + bank).
- **Training** tab: rank-ups with requirements and trainers for your faction, recipes to buy and where, and profession quests.
- **Recipes** tab: search every recipe by name, reagent, vendor or zone; see its sources and the recipe + crafted item tooltips side by side.
- The window is movable, resizable (bottom-right grip) and can be minimized to its title bar.

Commands: `/pb` (toggle), `/pb reset` (reset window), `/pb scan` (rescan professions). Also available from the addon compartment (minimap addon menu).

## Credits & data sources

The leveling routes, shopping lists, trainer lists and recipe vendors in this addon are based on the **WoW Forever profession guides by [WoW-Professions.com](https://www.wow-professions.com/forever)**. All credit for the routes goes to them; please visit the site for the full guides and explanations. Guide content © WoW-Professions.com. If you are the site owner and want anything changed or removed, please open an issue.

Item, spell, NPC and quest IDs come from the [Wowhead Forever](https://www.wowhead.com/forever) links in those guides. Tooltips, skill levels and item counts are read from the game client at runtime.

## Status

Early development. Professions with data: Alchemy.

## Development

The addon lives in `WowProfessionBuddy/`. Link it into the game's AddOns folder (PowerShell, adjust the game path):

```powershell
New-Item -ItemType Junction -Path "C:\Program Files (x86)\World of Warcraft\<forever folder>\Interface\AddOns\WowProfessionBuddy" -Target "$PWD\WowProfessionBuddy"
```

Then `/reload` in game after changes. The profession data format is documented in `WowProfessionBuddy/Data/Registry.lua`.
