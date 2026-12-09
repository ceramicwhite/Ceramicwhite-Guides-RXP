# Ceramicwhite-Guides-RXP

Quest-chain guides for [RestedXP Guides](https://www.restedxp.com/) on **WoW Forever** (client 1.60.1), as a companion
addon. They show up in RestedXP under the group **ceramicwhite's Guides**.

| Guide | Levels | Faction | Route |
|---|---|---|---|
| Horn of Ve'han | 57-60 | Both | The Mount Hyjal chain from The Dying God to Work Well Done |
| Hyjal Postal Satchel | 56-58 | Horde | Mending Communications, Unfrozen Deliveries, Top of the Post: the 18-slot Hyjal Postal Satchel and the Hyjal Postal Clasp |
| Mark of Fordring | 56-60 | Both | The Fordring chain from Tirion Fordring's three hunts (Demon Dogs, Blood Tinged Skies, Carrion Grubbage) through Stratholme's painting and Hearthglen to In Dreams: pick the Mark of Fordring among its five rewards |
| Ring of Protection | 55-60 | Both | The Darrowshire chain from Little Pamela to Hidden Treasures: Ring of Protection, Archlight Talisman, Magebane Scion |
| Thrall's Resolve | 52-60 | Horde | The Blackrock Depths chain from Disharmony of Flame to The Princess Saved? |
| Tier 0.5 (Dungeon Set 2) | 58-60 | Both, all nine classes | Four parts, one per group of slots: the class quests from Mokvar (Horde) or Deliana (Alliance) through Anthion, Falrin and Bodley to Lord Valthalak's Amulet. Each class sees its own set; Executor Asharell replaces the Duke of Cynders |

## Install

1. Install RestedXP Guides (the `RXPGuides` addon) for WoW Forever.
2. Download [`ceramicwhite_Guides_RXP.zip`](https://github.com/ceramicwhite/Ceramicwhite-Guides-RXP/releases/latest/download/ceramicwhite_Guides_RXP.zip)
   from the [latest release](https://github.com/ceramicwhite/Ceramicwhite-Guides-RXP/releases/latest) and unzip it.
3. Drag the `ceramicwhite_Guides_RXP` folder (the folder itself, not what is inside it) into
   `World of Warcraft/_forever_/Interface/AddOns/`, next to `RXPGuides`. Keep its name: the TOC file must match it.
4. Start the game, or type `/reload` if it is already running. Pick a guide in RestedXP's guide list.

## Notes

- The Hyjal Postal Satchel guide follows your flight paths: if you know the Summit of Eternity or Tainted Foothills
  paths it skips the Winterspring detour. RestedXP learns your flight paths when you open a flight map, so open one
  once before you start.
- Mark of Fordring needs a group of five for one step (the painting in Stratholme's Scarlet half) and is done solo for
  the last (the In Dreams escort, which Alliance and Horde players share, so Taelan may be busy for 15 to 30 minutes).
  Read the two warning steps before you ask Myranda the Hag for the Scarlet Illusion: it lasts about 30 minutes and
  breaks if you mine, gather, loot, pick a lock or use a quest object. The guide leaves the last hand-in to you: choose the
  Mark of Fordring, and stop if the reward window offers fewer than five items (some players were given one reward with
  no choice). It was built from Forever's quest data and from every comment on the Wowhead Forever pages of the chain;
  the position of the painting inside Stratholme comes from those comments, as the data has no coordinates in instances.
- Tier 0.5 is the WoW Forever version of the chain, not the Classic one RestedXP ships: new class quests, a reward per
  specialization, Executor Asharell in Burning Steppes, no Silithus summons. Pick your class and the guide shows your
  own set (one `#subgroup` per class). The Horde Druid route was checked quest by quest; the class quest ids of the other
  classes follow the same id pattern and are not all confirmed in the game client.
- Tier 0.5 counts the Tier 0 pieces and materials in your bags and equipped, and in your bank once the game reports it
  (open your bank after logging in). RestedXP cannot remember the bank between sessions, unlike a saved list. Every
  collect line has a tick box: tick it if you own the item and the guide does not see it. Items must be in your bags to
  turn a quest in.
- With [Auctionator](https://www.curseforge.com/wow/addons/auctionator) installed, the Tier 0.5 guides show Auctionator's
  price next to each Tier 0 piece and material, and a total for each shopping list, for example `Mooncloth x3 (tailors): AH 3g 30s each`. It
  uses the price of your last auction house scan and says how old it is once it is two days or more. Without Auctionator
  nothing changes. The price is written when RestedXP draws the line (`Prices.lua`), so it follows your latest scan.
- The guides were checked offline against Forever's quest and NPC data and against RestedXP's own source. They are
  not all confirmed step by step in the game client. If a step is wrong, open an issue with the guide name and step.

## For the author

`.github/workflows/build.yml` checks the addon (the TOC lists every `.lua` file, each file loads as Lua 5.1) and zips
it on every push and pull request. Pushing a tag such as `v1.0.0` also publishes the zip as a release. To run the
same check by hand: `LUA=luajit bash .github/scripts/package.sh` (the zip lands in `dist/`).
