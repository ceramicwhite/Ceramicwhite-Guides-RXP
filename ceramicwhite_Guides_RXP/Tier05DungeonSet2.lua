-- Tier 0.5 (Dungeon Set 2) for RestedXP Guides on WoW Forever: four guides, both factions, all nine classes.
-- Part 1 bracers, part 2 belt and gloves, part 3 legs, shoulders and boots, part 4 helm, chest and Lord Valthalak's
-- amulet. Each player sees the quests, the Tier 0 pieces and the rewards of their own faction and class: a step or line
-- ends in "<< Horde Druid" (or "<< Druid", "<< Horde") when only that player needs it, and each class sees a single
-- "#subgroup" (its set name, for example "Feralheart Set (Tier 0.5)").
-- This is the Forever version, not the Classic one RestedXP ships: new class quests (Mokvar for the Horde, Deliana for the
-- Alliance), a reward per specialization (Feline, Astral, Guardian and Mender for a Druid), Executor Asharell in Burning
-- Steppes instead of the Duke of Cynders, and no Silithus summons and no Cenarion Circle step.
--
-- What was checked, and against what:
--  * The shared chain (Supernatural Device, Ectoplasmic Distiller, Anthion, Falrin, Components of Importance, the Left and
--    Right Pieces, Bodley, Lord Valthalak): quest ids, titles, order, prerequisites, objectives, item ids and the NPC ids
--    (name::id) against Forever's quest, NPC and item data (Polestar's data/forever). Objective numbers for ".complete"
--    and the quantities for ".collect" were compared with that data, and an offline checker went through every faction
--    and class.
--  * Horde Druid: all four class quests (84155, 84171, 84187, 84203), the givers, the reward sets and the gold costs against
--    Wowhead Forever. The class quest ids of the other classes follow the same pattern (Alliance 84147 + 16 per stage + a
--    class offset, Horde the same block + 8) and are anchored at several quests confirmed on Wowhead Forever. Class quest
--    ids that were not opened one by one are the least certain part.
--  * Tier 0 drop sources per class and slot, and the class to component mapping (which two of the four Components of
--    Importance each class receives), come from Forever's item data and the Tier-05-Helper addon.
--  * Farm loops (Silithus, Winterspring, Hive'Regal, Frostmaul, Purgation Isle, Alcaz Island, Burning Steppes) use Forever's
--    spawn data, clustered and converted to RestedXP's map frame the way its own loops are.
--  * Not confirmed in the game client: the class quest ids the client actually offers, the objective numbers of the new
--    class quests, the Forgotten Brazier spot (it comes from Executor Asharell's spawn data), and whether Seal of Ascension
--    is still needed for Upper Blackrock Spire. The steps that depend on them say so.
--
-- Part 4 has branches: Bodley hands out one component quest per class and each branch is gated by ".isOnQuest", so you only
-- see the ones you got. ".turnin" with a negative id hands in a quest only if you have it.
-- ".macro" puts a clickable /way button in RestedXP's item bar for the spots named in the notes.
-- Auctionator prices: item lines carry an invisible marker, |Hcwp:ITEMID:QUANTITY|h|h (one item) or |Hcwt:ID*QUANTITY,...|h|h
-- (a total). Prices.lua turns it into the price when RestedXP draws the line, if Auctionator is installed, and into
-- nothing if it is not. The items with a marker are the ones the step also counts with ".collect".
-- Inside the guide text, never write two dashes or two "<" in a row: RestedXP reads them as a comment and a filter.
if not RXPGuides or not RXPGuides.RegisterGuide then return end

RXPGuides.RegisterGuide([[
#forever
#version 1
#group ceramicwhite's Guides
#subgroup Feralheart Set (Tier 0.5) << Druid
#subgroup Beastmaster's Set (Tier 0.5) << Hunter
#subgroup Sorcerer's Set (Tier 0.5) << Mage
#subgroup Soulforge Set (Tier 0.5) << Paladin
#subgroup Virtuous Set (Tier 0.5) << Priest
#subgroup Darkmantle Set (Tier 0.5) << Rogue
#subgroup The Five Thunders Set (Tier 0.5) << Shaman
#subgroup Deathmist Set (Tier 0.5) << Warlock
#subgroup Heroism Set (Tier 0.5) << Warrior
#name Tier 0.5 Part 1: Bracers
#guideKind gearset
#guideIcon rxp-icon-quest
#next Tier 0.5 Part 2: Belt & Gloves

step
    +|cRXP_WARN_Tier 0.5 (Dungeon Set 2), part 1 of 4: the bracers|r
    *This is the WoW Forever version of the chain: new class quests, a reward per specialization, Executor Asharell
    *You need level 58, 15 samples, 20 gold and your Tier 0 bracers. The whole chain costs about 220 gold
    *20 here, 80 in part 2 (distiller and Fel Elemental Rod) and 120 in part 4 (Hallowed Brazier)
    *Parts 2 to 4 are separate guides: RestedXP offers the next one when this one is done
step
    .xp 58 >>Reach level |cRXP_WARN_58|r
    *The class quests of this chain need level 58
step
    >>Obtain the |cRXP_LOOT_Wildheart Bracers|r|Hcwp:16714:1|h|h << Druid
    >>Obtain the |cRXP_LOOT_Beaststalker's Bindings|r|Hcwp:16681:1|h|h << Hunter
    >>Obtain the |cRXP_LOOT_Magister's Bindings|r|Hcwp:16683:1|h|h << Mage
    >>Obtain the |cRXP_LOOT_Lightforge Bracers|r|Hcwp:16722:1|h|h << Paladin
    >>Obtain the |cRXP_LOOT_Devout Bracers|r|Hcwp:16697:1|h|h << Priest
    >>Obtain the |cRXP_LOOT_Shadowcraft Bracers|r|Hcwp:16710:1|h|h << Rogue
    >>Obtain the |cRXP_LOOT_Bindings of Elements|r|Hcwp:16671:1|h|h << Shaman
    >>Obtain the |cRXP_LOOT_Dreadmist Bracers|r|Hcwp:16703:1|h|h << Warlock
    >>Obtain the |cRXP_LOOT_Bracers of Valor|r|Hcwp:16735:1|h|h << Warrior
    *Drops: Stratholme trash: banshees, Crimson Inquisitors, ghouls << Druid
    *Drops: Stratholme ghouls and Crimson Defenders; Rage Talon Dragonspawn in Blackrock Spire << Hunter
    *Drops: Blackrock Spire casters (Rage Talon Fire Tongue, Firebrand, Bloodaxe) and Zigris << Mage
    *Drops: Scholomance (Lord Alexei Barov, Risen Protectors) and Stratholme gargoyles << Paladin
    *Drops: Stratholme: Crimson Priests, Initiates and Conjurors, Thuzadin casters << Priest
    *Drops: Scholomance (Occultists, Instructor Malicia, Dark Shades), Stratholme Plague Ghouls << Rogue
    *Drops: Stratholme: Crypt Beasts, Crypt Crawlers, Crimson Monks, Splintered Skeletons << Shaman
    *Drops: Blackrock Spire casters (Blackhand Dreadweavers, Smolderthorn Seers, Firebrand) << Warlock
    *Drops: Blackrock Spire fighters (Blackhand Iron Guard, Firebrand, Smolderthorn) and Zigris << Warrior
    >>|cRXP_WARN_You can also buy it on the Auction House. Own it already? Tick the box below, or open your bank first|r
    .collect 16714,1,84155,2,8 << Horde Druid
    .collect 16681,1,84156,2,8 << Horde Hunter
    .collect 16683,1,84157,2,8 << Horde Mage
    .collect 16722,1,97411,2,8 << Horde Paladin
    .collect 16697,1,84158,2,8 << Horde Priest
    .collect 16710,1,84159,2,8 << Horde Rogue
    .collect 16671,1,84160,2,8 << Horde Shaman
    .collect 16703,1,84161,2,8 << Horde Warlock
    .collect 16735,1,84162,2,8 << Horde Warrior
    .collect 16714,1,84147,2,8 << Alliance Druid
    .collect 16681,1,84148,2,8 << Alliance Hunter
    .collect 16683,1,84149,2,8 << Alliance Mage
    .collect 16722,1,84150,2,8 << Alliance Paladin
    .collect 16697,1,84151,2,8 << Alliance Priest
    .collect 16710,1,84152,2,8 << Alliance Rogue
    .collect 16671,1,97447,2,8 << Alliance Shaman
    .collect 16703,1,84153,2,8 << Alliance Warlock
    .collect 16735,1,84154,2,8 << Alliance Warrior
step
    #completewith next
    .zone Orgrimmar >>Travel to |cRXP_WARN_Orgrimmar|r << Horde
    .zone Ironforge >>Travel to |cRXP_WARN_Ironforge|r << Alliance
step
    #label GiverP1
    .goto Orgrimmar,34.93,38.04 << Horde
    .goto Ironforge,43.44,52.17 << Alliance
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Mokvar|r << Horde
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Deliana|r << Alliance
    .accept 84155 >>Accept An Earnest Proposition << Horde Druid
    .accept 84156 >>Accept An Earnest Proposition << Horde Hunter
    .accept 84157 >>Accept An Earnest Proposition << Horde Mage
    .accept 97411 >>Accept An Earnest Proposition << Horde Paladin
    .accept 84158 >>Accept An Earnest Proposition << Horde Priest
    .accept 84159 >>Accept An Earnest Proposition << Horde Rogue
    .accept 84160 >>Accept An Earnest Proposition << Horde Shaman
    .accept 84161 >>Accept An Earnest Proposition << Horde Warlock
    .accept 84162 >>Accept An Earnest Proposition << Horde Warrior
    .accept 84147 >>Accept An Earnest Proposition << Alliance Druid
    .accept 84148 >>Accept An Earnest Proposition << Alliance Hunter
    .accept 84149 >>Accept An Earnest Proposition << Alliance Mage
    .accept 84150 >>Accept An Earnest Proposition << Alliance Paladin
    .accept 84151 >>Accept An Earnest Proposition << Alliance Priest
    .accept 84152 >>Accept An Earnest Proposition << Alliance Rogue
    .accept 97447 >>Accept An Earnest Proposition << Alliance Shaman
    .accept 84153 >>Accept An Earnest Proposition << Alliance Warlock
    .accept 84154 >>Accept An Earnest Proposition << Alliance Warrior
    .target Mokvar << Horde
    .target Deliana << Alliance
step << Horde
    #completewith next
    .zone Silithus >>Travel to |cRXP_WARN_Silithus|r
step << Alliance
    #completewith next
    .zone Winterspring >>Travel to |cRXP_WARN_Winterspring|r
step << Horde
    #loop
    .goto Silithus,61.53,42.66,0
    .goto Silithus,61.53,42.66,70,0
    .goto Silithus,65.97,41.7,70,0
    .goto Silithus,68.26,44.11,70,0
    .goto Silithus,68.38,38.84,70,0
    .goto Silithus,72.15,37.33,70,0
    .goto Silithus,76.45,30.85,70,0
    >>Kill the |cRXP_ENEMY_spiders|r and |cRXP_ENEMY_scorpids|r. Loot them for |cRXP_LOOT_Silithus Venom Samples|r
    >>|cRXP_WARN_All five kinds drop them: Sand Skitterers, Stonelash Pincers, Scorpids and Flayers, Rock Stalkers|r
    .complete 84155,1 << Druid --Silithus Venom Sample (x15)
    .complete 84156,1 << Hunter --Silithus Venom Sample (x15)
    .complete 84157,1 << Mage --Silithus Venom Sample (x15)
    .complete 97411,1 << Paladin --Silithus Venom Sample (x15)
    .complete 84158,1 << Priest --Silithus Venom Sample (x15)
    .complete 84159,1 << Rogue --Silithus Venom Sample (x15)
    .complete 84160,1 << Shaman --Silithus Venom Sample (x15)
    .complete 84161,1 << Warlock --Silithus Venom Sample (x15)
    .complete 84162,1 << Warrior --Silithus Venom Sample (x15)
    .mob Sand Skitterer
    .mob Stonelash Pincer
    .mob Stonelash Scorpid
    .mob Stonelash Flayer
    .mob Rock Stalker
step << Alliance
    #loop
    .goto Winterspring,48.82,12.75,0
    .goto Winterspring,48.82,12.75,50,0
    .goto Winterspring,49.64,7.63,50,0
    .goto Winterspring,52.18,10.74,50,0
    .goto Winterspring,50.97,14.75,50,0
    .goto Winterspring,54.12,16.56,50,0
    .goto Winterspring,55.86,14.26,50,0
    >>Kill the |cRXP_ENEMY_Shardtooth bears|r and |cRXP_ENEMY_Frostsabers|r. Loot them for |cRXP_LOOT_Winterspring Blood Samples|r
    .complete 84147,1 << Druid --Winterspring Blood Sample (x15)
    .complete 84148,1 << Hunter --Winterspring Blood Sample (x15)
    .complete 84149,1 << Mage --Winterspring Blood Sample (x15)
    .complete 84150,1 << Paladin --Winterspring Blood Sample (x15)
    .complete 84151,1 << Priest --Winterspring Blood Sample (x15)
    .complete 84152,1 << Rogue --Winterspring Blood Sample (x15)
    .complete 97447,1 << Shaman --Winterspring Blood Sample (x15)
    .complete 84153,1 << Warlock --Winterspring Blood Sample (x15)
    .complete 84154,1 << Warrior --Winterspring Blood Sample (x15)
    .mob Frostsaber Cub
    .mob Frostsaber
    .mob Frostsaber Stalker
    .mob Frostsaber Huntress
    .mob Frostsaber Pride Watcher
    .mob Shardtooth Mauler
    .mob Shardtooth Bear
    .mob Elder Shardtooth
    .mob Rabid Shardtooth
step
    #completewith next
    .zone Orgrimmar >>Travel to |cRXP_WARN_Orgrimmar|r << Horde
    .zone Ironforge >>Travel to |cRXP_WARN_Ironforge|r << Alliance
step
    #label TurnInP1
    .goto Orgrimmar,34.93,38.04 << Horde
    .goto Ironforge,43.44,52.17 << Alliance
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Mokvar|r << Horde
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Deliana|r << Alliance
    >>|cRXP_WARN_You need 20 gold and your Tier 0 bracers (in your bags, not the bank) to turn this in|r
    .turnin 84155 >>Turn in An Earnest Proposition << Horde Druid
    .turnin 84156 >>Turn in An Earnest Proposition << Horde Hunter
    .turnin 84157 >>Turn in An Earnest Proposition << Horde Mage
    .turnin 97411 >>Turn in An Earnest Proposition << Horde Paladin
    .turnin 84158 >>Turn in An Earnest Proposition << Horde Priest
    .turnin 84159 >>Turn in An Earnest Proposition << Horde Rogue
    .turnin 84160 >>Turn in An Earnest Proposition << Horde Shaman
    .turnin 84161 >>Turn in An Earnest Proposition << Horde Warlock
    .turnin 84162 >>Turn in An Earnest Proposition << Horde Warrior
    .turnin 84147 >>Turn in An Earnest Proposition << Alliance Druid
    .turnin 84148 >>Turn in An Earnest Proposition << Alliance Hunter
    .turnin 84149 >>Turn in An Earnest Proposition << Alliance Mage
    .turnin 84150 >>Turn in An Earnest Proposition << Alliance Paladin
    .turnin 84151 >>Turn in An Earnest Proposition << Alliance Priest
    .turnin 84152 >>Turn in An Earnest Proposition << Alliance Rogue
    .turnin 97447 >>Turn in An Earnest Proposition << Alliance Shaman
    .turnin 84153 >>Turn in An Earnest Proposition << Alliance Warlock
    .turnin 84154 >>Turn in An Earnest Proposition << Alliance Warrior
    .accept 8923 >>Accept A Supernatural Device << Horde
    .accept 8922 >>Accept A Supernatural Device << Alliance
    *|cRXP_WARN_Pick the reward for your specialization|r and keep to the same one for every part of the set
    *Feline (Feral DPS): Bands << Druid
    *Astral (Balance): Wraps << Druid
    *Guardian (Feral tank): Wristguards << Druid
    *Mender (Restoration): Bindings << Druid
    *Your class has one version of these pieces: take the reward << Hunter
    *Your class has one version of these pieces: take the reward << Mage
    *Merciful (Holy): Bindings << Paladin
    *Radiant (Retribution): Bracers << Paladin
    *Divine Will (Protection): Wristguards << Paladin
    *Dawn (Healer): Bracers << Priest
    *Twilight (Shadow): Wraps << Priest
    *Your class has one version of these pieces: take the reward << Rogue
    *Relief's (Restoration): Bracers << Shaman
    *Eruption's (Elemental): Bindings << Shaman
    *Impact's (Enhancement): Bands << Shaman
    *Your class has one version of these pieces: take the reward << Warlock
    *Immoveable (Protection): Wristguards << Warrior
    *Unstoppable (Melee DPS): Bracers << Warrior
    .target Mokvar << Horde
    .target Deliana << Alliance
]])

RXPGuides.RegisterGuide([[
#forever
#version 1
#group ceramicwhite's Guides
#subgroup Feralheart Set (Tier 0.5) << Druid
#subgroup Beastmaster's Set (Tier 0.5) << Hunter
#subgroup Sorcerer's Set (Tier 0.5) << Mage
#subgroup Soulforge Set (Tier 0.5) << Paladin
#subgroup Virtuous Set (Tier 0.5) << Priest
#subgroup Darkmantle Set (Tier 0.5) << Rogue
#subgroup The Five Thunders Set (Tier 0.5) << Shaman
#subgroup Deathmist Set (Tier 0.5) << Warlock
#subgroup Heroism Set (Tier 0.5) << Warrior
#name Tier 0.5 Part 2: Belt & Gloves
#guideKind gearset
#guideIcon rxp-icon-quest
#next Tier 0.5 Part 3: Legs, Shoulders & Boots

step
    #optional
    +|cRXP_WARN_Finish part 1 first: this part starts where it ends|r
    .isQuestAvailable 84155 << Horde Druid
    .isQuestAvailable 84156 << Horde Hunter
    .isQuestAvailable 84157 << Horde Mage
    .isQuestAvailable 97411 << Horde Paladin
    .isQuestAvailable 84158 << Horde Priest
    .isQuestAvailable 84159 << Horde Rogue
    .isQuestAvailable 84160 << Horde Shaman
    .isQuestAvailable 84161 << Horde Warlock
    .isQuestAvailable 84162 << Horde Warrior
    .isQuestAvailable 84147 << Alliance Druid
    .isQuestAvailable 84148 << Alliance Hunter
    .isQuestAvailable 84149 << Alliance Mage
    .isQuestAvailable 84150 << Alliance Paladin
    .isQuestAvailable 84151 << Alliance Priest
    .isQuestAvailable 84152 << Alliance Rogue
    .isQuestAvailable 97447 << Alliance Shaman
    .isQuestAvailable 84153 << Alliance Warlock
    .isQuestAvailable 84154 << Alliance Warrior
step
    >>Obtain the |cRXP_LOOT_Wildheart Belt|r|Hcwp:16716:1|h|h << Druid
    >>Obtain the |cRXP_LOOT_Beaststalker's Belt|r|Hcwp:16680:1|h|h << Hunter
    >>Obtain the |cRXP_LOOT_Magister's Belt|r|Hcwp:16685:1|h|h << Mage
    >>Obtain the |cRXP_LOOT_Lightforge Belt|r|Hcwp:16723:1|h|h << Paladin
    >>Obtain the |cRXP_LOOT_Devout Belt|r|Hcwp:16696:1|h|h << Priest
    >>Obtain the |cRXP_LOOT_Shadowcraft Belt|r|Hcwp:16713:1|h|h << Rogue
    >>Obtain the |cRXP_LOOT_Cord of Elements|r|Hcwp:16673:1|h|h << Shaman
    >>Obtain the |cRXP_LOOT_Dreadmist Belt|r|Hcwp:16702:1|h|h << Warlock
    >>Obtain the |cRXP_LOOT_Belt of Valor|r|Hcwp:16736:1|h|h << Warrior
    *Drops: Scholomance (Handlers, Spectral Teachers, The Ravenian), Blackrock Spire and Stratholme trash << Druid
    *Drops: Blackrock Spire: Smolderthorn Headhunters, Rage Talon Dragon Guards, Firebrand, Bloodaxe << Hunter
    *Drops: Stratholme and Scholomance casters (Crimson Battle Mages, Thuzadin), Smolderthorn Mystics << Mage
    *Drops: Stratholme: Rockwing Gargoyles, Crimson Gallants, Guardsmen and Elites << Paladin
    *Drops: Blackrock Spire: Blackhand Summoners, Smolderthorn Shadow Priests, Firebrand Dreadweavers << Priest
    *Drops: Blackrock Spire: Blackhand Assassins, Smolderthorn Shadow Hunters, Firebrand, Bloodaxe << Rogue
    *Drops: Blackrock Spire: Smolderthorn Witch Doctors, Rage Talon Flamescales, Firebrand, Bloodaxe << Shaman
    *Drops: Stratholme and Scholomance casters (Thuzadin, Crimson Conjurors, Scholomance Necromancers) << Warlock
    *Drops: Stratholme (Patchwork Horrors, Venom Belchers, Bile Spewers), Smolderthorn Berserkers << Warrior
    >>|cRXP_WARN_You can also buy it on the Auction House. Own it already? Tick the box below, or open your bank first|r
    .collect 16716,1,84171,1,8 << Horde Druid
    .collect 16680,1,84172,1,8 << Horde Hunter
    .collect 16685,1,84173,1,8 << Horde Mage
    .collect 16723,1,97412,1,8 << Horde Paladin
    .collect 16696,1,84174,1,8 << Horde Priest
    .collect 16713,1,84175,1,8 << Horde Rogue
    .collect 16673,1,84176,1,8 << Horde Shaman
    .collect 16702,1,84177,1,8 << Horde Warlock
    .collect 16736,1,84178,1,8 << Horde Warrior
    .collect 16716,1,84163,1,8 << Alliance Druid
    .collect 16680,1,84164,1,8 << Alliance Hunter
    .collect 16685,1,84165,1,8 << Alliance Mage
    .collect 16723,1,84166,1,8 << Alliance Paladin
    .collect 16696,1,84167,1,8 << Alliance Priest
    .collect 16713,1,84168,1,8 << Alliance Rogue
    .collect 16673,1,97448,1,8 << Alliance Shaman
    .collect 16702,1,84169,1,8 << Alliance Warlock
    .collect 16736,1,84170,1,8 << Alliance Warrior
step
    >>Obtain the |cRXP_LOOT_Wildheart Gloves|r|Hcwp:16717:1|h|h << Druid
    >>Obtain the |cRXP_LOOT_Beaststalker's Gloves|r|Hcwp:16676:1|h|h << Hunter
    >>Obtain the |cRXP_LOOT_Magister's Gloves|r|Hcwp:16684:1|h|h << Mage
    >>Obtain the |cRXP_LOOT_Lightforge Gauntlets|r|Hcwp:16724:1|h|h << Paladin
    >>Obtain the |cRXP_LOOT_Devout Gloves|r|Hcwp:16692:1|h|h << Priest
    >>Obtain the |cRXP_LOOT_Shadowcraft Gloves|r|Hcwp:16712:1|h|h << Rogue
    >>Obtain the |cRXP_LOOT_Gauntlets of Elements|r|Hcwp:16672:1|h|h << Shaman
    >>Obtain the |cRXP_LOOT_Dreadmist Wraps|r|Hcwp:16705:1|h|h << Warlock
    >>Obtain the |cRXP_LOOT_Gauntlets of Valor|r|Hcwp:16737:1|h|h << Warrior
    *Drops: The Unforgiven in Stratholme; also Blackrock Spire trash (Smolderthorn, Scarshield, Firebrand) << Druid
    *Drops: War Master Voone in Lower Blackrock Spire << Hunter
    *Drops: Doctor Theolen Krastinov or Scholomance Adepts in Scholomance << Mage
    *Drops: Timmy the Cruel in Stratholme << Paladin
    *Drops: Archivist Galford in Stratholme << Priest
    *Drops: Shadow Hunter Vosh'gajin in Lower Blackrock Spire << Rogue
    *Drops: Pyroguard Emberseer in Upper Blackrock Spire << Shaman
    *Drops: Lorekeeper Polkelt or Scholomance Necromancers in Scholomance << Warlock
    *Drops: Ramstein the Gorger in Stratholme << Warrior
    >>|cRXP_WARN_You can also buy it on the Auction House. Own it already? Tick the box below, or open your bank first|r
    .collect 16717,1,84171,2,8 << Horde Druid
    .collect 16676,1,84172,2,8 << Horde Hunter
    .collect 16684,1,84173,2,8 << Horde Mage
    .collect 16724,1,97412,2,8 << Horde Paladin
    .collect 16692,1,84174,2,8 << Horde Priest
    .collect 16712,1,84175,2,8 << Horde Rogue
    .collect 16672,1,84176,2,8 << Horde Shaman
    .collect 16705,1,84177,2,8 << Horde Warlock
    .collect 16737,1,84178,2,8 << Horde Warrior
    .collect 16717,1,84163,2,8 << Alliance Druid
    .collect 16676,1,84164,2,8 << Alliance Hunter
    .collect 16684,1,84165,2,8 << Alliance Mage
    .collect 16724,1,84166,2,8 << Alliance Paladin
    .collect 16692,1,84167,2,8 << Alliance Priest
    .collect 16712,1,84168,2,8 << Alliance Rogue
    .collect 16672,1,97448,2,8 << Alliance Shaman
    .collect 16705,1,84169,2,8 << Alliance Warlock
    .collect 16737,1,84170,2,8 << Alliance Warrior
step
    >>|cRXP_WARN_Collect these for The Ectoplasmic Distiller. Buy them on the Auction House if you can:|r
    >>|T133001:0|t[|cRXP_LOOT_Delicate Arcanite Converter|r] |cRXP_WARN_(engineers make it)|r|Hcwp:16006:1|h|h
    >>|T132864:0|t[|cRXP_LOOT_Greater Eternal Essence|r] x4 |cRXP_WARN_(enchanters)|r|Hcwp:16203:4|h|h
    >>|T134848:0|t[|cRXP_LOOT_Stonescale Oil|r] x10 |cRXP_WARN_(alchemists)|r|Hcwp:13423:10|h|h
    >>|Hcwt:16006*1,16203*4,13423*10|h|h
    .collect 16006,1,8921,1,8 --Delicate Arcanite Converter (x1)
    .collect 16203,4,8921,1,8 --Greater Eternal Essence (x4)
    .collect 13423,10,8921,1,8 --Stonescale Oil (x10)
step
    #completewith next
    .zone Orgrimmar >>Travel to |cRXP_WARN_Orgrimmar|r << Horde
    .zone Ironforge >>Travel to |cRXP_WARN_Ironforge|r << Alliance
step
    .goto Orgrimmar,34.93,38.04 << Horde
    .goto Ironforge,43.44,52.17 << Alliance
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Mokvar|r << Horde
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Deliana|r << Alliance
    .accept 8923 >>Accept A Supernatural Device << Horde
    .accept 8922 >>Accept A Supernatural Device << Alliance
    .target Mokvar << Horde
    .target Deliana << Alliance
step
    #completewith next
    .subzone 976 >>Travel to Gadgetzan in |cRXP_WARN_Tanaris|r
step
    .goto Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Mux Manascrambler::16014|r
    .turnin 8923 >>Turn in A Supernatural Device << Horde
    .turnin 8922 >>Turn in A Supernatural Device << Alliance
    .accept 8921 >>Accept The Ectoplasmic Distiller
    .target Mux Manascrambler::16014
step
    #completewith next
    .zone Burning Steppes >>Travel to |cRXP_WARN_Burning Steppes|r
step
    #loop
    .goto Burning Steppes,21.3,43.2,0
    .goto Burning Steppes,21.3,43.2,40,0
    .goto Burning Steppes,28.2,43.2,40,0
    .goto Burning Steppes,33.7,48.1,40,0
    .goto Burning Steppes,29,61.8,40,0
    .goto Burning Steppes,36.6,60.8,40,0
    .goto Burning Steppes,40.7,43.7,40,0
    .goto Burning Steppes,45.7,50.1,40,0
    .goto Burning Steppes,49.7,61.7,40,0
    .goto Burning Steppes,52.3,50.6,40,0
    .goto Burning Steppes,48.8,43.2,40,0
    .goto Burning Steppes,50.3,35.2,40,0
    .goto Burning Steppes,60.1,40.4,40,0
    .goto Burning Steppes,59.3,56.8,40,0
    .goto Burning Steppes,66,52.2,40,0
    .goto Burning Steppes,70.7,62.8,40,0
    .goto Burning Steppes,80.1,50.8,40,0
    .goto Burning Steppes,91.6,57,40,0
    .goto Burning Steppes,85.3,43.5,40,0
    .goto Burning Steppes,76.1,41.9,40,0
    .goto Burning Steppes,81.3,33,40,0
    .goto Burning Steppes,68.3,33.8,40,0
    .goto Burning Steppes,62.1,31,40,0
    .goto Burning Steppes,64.8,25,40,0
    .goto Burning Steppes,71.1,26.2,40,0
    >>Loot |cRXP_LOOT_Volcanic Ash|r from the |cRXP_PICK_piles of grey dirt|r on the ground
    >>|cRXP_WARN_They lie beside the lava pools and rivers across the whole zone: follow the arrow from pile to pile|r
    .collect 22338,25,8921,1,8 --Volcanic Ash (x25)
step
    >>|cRXP_WARN_Bring 40 gold and the four items to Mux:|r |T133001:0|t[Converter], |T132864:0|t[Essences], |T134848:0|t[Oil], |T135826:0|t[Ash]
    .collect 16006,1,8921,1,8 --Delicate Arcanite Converter (x1)
    .collect 16203,4,8921,1,8 --Greater Eternal Essence (x4)
    .collect 13423,10,8921,1,8 --Stonescale Oil (x10)
    .collect 22338,25,8921,1,8 --Volcanic Ash (x25)
step
    #completewith next
    .subzone 976 >>Travel to Gadgetzan in |cRXP_WARN_Tanaris|r
step
    .goto Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Mux Manascrambler::16014|r
    >>|cRXP_WARN_You need 40 gold to turn this in|r
    .turnin 8921 >>Turn in The Ectoplasmic Distiller
    .accept 8924 >>Accept Hunting for Ectoplasm
    .target Mux Manascrambler::16014
step
    +|cRXP_WARN_Open Mux's Quality Goods|r
    *It holds the Ectoplasmic Distiller and the Goblin Rocket Fuel it burns: one fuel for every time you place it
    *Place the distiller next to the ghosts, kill them in its range and loot the ectoplasm. It runs for 5 minutes
    *Buy more |T132621:0|t[Goblin Rocket Fuel] on the Auction House if you run out (engineers make it)
step
    #completewith next
    .subzone 2738 >>Travel to Southwind Village in |cRXP_WARN_Silithus|r
step
    #completewith next
    .use 21946 >>|cRXP_WARN_Place the|r |T133882:0|t[Ectoplasmic Distiller] |cRXP_WARN_on the ground near the ghosts|r
step
    #loop
    .goto Silithus,62.92,52.8,0
    .goto Silithus,62.92,52.8,60,0
    .goto Silithus,64.55,54.21,60,0
    .goto Silithus,62.91,57.96,60,0
    .goto Silithus,59.93,54.72,60,0
    .goto Silithus,60.95,49.49,60,0
    .goto Silithus,64.11,48.18,60,0
    .goto Silithus,65.91,49.4,60,0
    >>Kill |cRXP_ENEMY_Tortured Druids|r and |cRXP_ENEMY_Tortured Sentinels|r. Loot them for |cRXP_LOOT_Scorched Ectoplasms|r
    >>|cRXP_WARN_Fight them within reach of the distiller|r
    .complete 8924,1 --Scorched Ectoplasm (x12)
    .mob Tortured Druid
    .mob Tortured Sentinel
step
    #completewith next
    .zone Winterspring >>Travel to |cRXP_WARN_Winterspring|r
step
    #completewith next
    .use 21946 >>|cRXP_WARN_Place the|r |T133882:0|t[Ectoplasmic Distiller] |cRXP_WARN_on the ground near the ghosts|r
step
    #loop
    .goto Winterspring,51.29,45.77,0
    .goto Winterspring,51.29,45.77,60,0
    .goto Winterspring,52.12,44.35,60,0
    .goto Winterspring,53.63,43.35,60,0
    .goto Winterspring,52.34,40.85,60,0
    .goto Winterspring,50.44,42.13,60,0
    .goto Winterspring,56.15,43.79,60,0
    >>Kill |cRXP_ENEMY_Suffering Highborne|r and |cRXP_ENEMY_Anguished Highborne|r. Loot them for |cRXP_LOOT_Frozen Ectoplasms|r
    .complete 8924,2 --Frozen Ectoplasm (x12)
    .mob Suffering Highborne
    .mob Anguished Highborne
step
    #completewith FelRod
    .subzone 2256 >>Travel to Darkwhisper Gorge in |cRXP_WARN_Winterspring|r
step
    #completewith next
    +|cRXP_WARN_Level 60 elites roam the way to Vi'el: keep to the road and avoid them|r
step
    #label FelRod
    .goto Winterspring,58.87,78.39
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Vi'el::16015|r
    >>|cRXP_LOOT_Buy a Fel Elemental Rod|r from him. |cRXP_WARN_It costs 40 gold|r
    .collect 21939,1,8928,1,8 --Fel Elemental Rod (x1)
    .target Vi'el::16015
step
    #completewith next
    .subzone 2264 >>Travel to Corin's Crossing in |cRXP_WARN_Eastern Plaguelands|r
step
    #completewith next
    .use 21946 >>|cRXP_WARN_Place the|r |T133882:0|t[Ectoplasmic Distiller] |cRXP_WARN_on the ground near the ghosts|r
step
    #loop
    .goto Eastern Kingdoms,59.43,18.94,0
    .goto Eastern Kingdoms,59.43,18.94,60,0
    .goto Eastern Kingdoms,60.18,21.35,60,0
    .goto Eastern Kingdoms,58.31,22.86,60,0
    .goto Eastern Kingdoms,58.26,23.36,60,0
    .goto Eastern Kingdoms,55.86,21.57,60,0
    .goto Eastern Kingdoms,54.42,18.38,60,0
    .goto Eastern Kingdoms,53.66,19.1,60,0
    >>Kill |cRXP_ENEMY_Unseen Servants|r and |cRXP_ENEMY_Hate Shriekers|r. Loot them for |cRXP_LOOT_Stable Ectoplasms|r
    >>|cRXP_WARN_Eyeless Watchers, Torn Screamers and Death Singers drop them too|r
    .complete 8924,3 --Stable Ectoplasm (x12)
    .mob Unseen Servant
    .mob Hate Shrieker
    .mob Eyeless Watcher
    .mob Torn Screamer
    .mob Death Singer
step
    #completewith next
    .subzone 976 >>Travel to Gadgetzan in |cRXP_WARN_Tanaris|r
step
    .goto Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Mux Manascrambler::16014|r
    .turnin 8924 >>Turn in Hunting for Ectoplasm
    .accept 8925 >>Accept A Portable Power Source
    .target Mux Manascrambler::16014
step
    #completewith next
    .zone Burning Steppes >>Travel to |cRXP_WARN_Burning Steppes|r
step
    .goto Burning Steppes,35.40,57.77
    >>Kill |cRXP_ENEMY_Magma Lord Bokk|r. Loot him for the |cRXP_LOOT_Magma Core|r
    .complete 8925,1 --Magma Core (x1)
    .mob Magma Lord Bokk
step
    #completewith next
    .subzone 976 >>Travel to Gadgetzan in |cRXP_WARN_Tanaris|r
step
    .goto Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Mux Manascrambler::16014|r
    .turnin 8925 >>Turn in A Portable Power Source
    .accept 8928 >>Accept A Shifty Merchant
    .target Mux Manascrambler::16014
step
    #optional
    #label FelRod2
    .goto Winterspring,58.87,78.39
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Vi'el::16015|r
    >>|cRXP_LOOT_Buy a Fel Elemental Rod|r from him if you have not yet. |cRXP_WARN_It costs 40 gold|r
    .collect 21939,1,8928,1,8 --Fel Elemental Rod (x1)
    .target Vi'el::16015
step
    #optional
    #completewith next
    .subzone 976 >>Travel to Gadgetzan in |cRXP_WARN_Tanaris|r
    .zoneskip Winterspring,1
step
    .goto Tanaris,52.47,27.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Mux Manascrambler::16014|r
    .turnin 8928 >>Turn in A Shifty Merchant
    .accept 8978 >>Accept Return to Mokvar << Horde
    .accept 8977 >>Accept Return to Deliana << Alliance
    >>|cRXP_WARN_Mux gives you the Extra-Dimensional Ghost Revealer: keep it, you need it to see Anthion and Bodley|r
    .target Mux Manascrambler::16014
step
    #completewith next
    .zone Orgrimmar >>Travel to |cRXP_WARN_Orgrimmar|r << Horde
    .zone Ironforge >>Travel to |cRXP_WARN_Ironforge|r << Alliance
step
    .goto Orgrimmar,34.93,38.04 << Horde
    .goto Ironforge,43.44,52.17 << Alliance
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Mokvar|r << Horde
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Deliana|r << Alliance
    .turnin 8978 >>Turn in Return to Mokvar << Horde
    .turnin 8977 >>Turn in Return to Deliana << Alliance
    .accept 84171 >>Accept Just Compensation << Horde Druid
    .accept 84172 >>Accept Just Compensation << Horde Hunter
    .accept 84173 >>Accept Just Compensation << Horde Mage
    .accept 97412 >>Accept Just Compensation << Horde Paladin
    .accept 84174 >>Accept Just Compensation << Horde Priest
    .accept 84175 >>Accept Just Compensation << Horde Rogue
    .accept 84176 >>Accept Just Compensation << Horde Shaman
    .accept 84177 >>Accept Just Compensation << Horde Warlock
    .accept 84178 >>Accept Just Compensation << Horde Warrior
    .accept 84163 >>Accept Just Compensation << Alliance Druid
    .accept 84164 >>Accept Just Compensation << Alliance Hunter
    .accept 84165 >>Accept Just Compensation << Alliance Mage
    .accept 84166 >>Accept Just Compensation << Alliance Paladin
    .accept 84167 >>Accept Just Compensation << Alliance Priest
    .accept 84168 >>Accept Just Compensation << Alliance Rogue
    .accept 97448 >>Accept Just Compensation << Alliance Shaman
    .accept 84169 >>Accept Just Compensation << Alliance Warlock
    .accept 84170 >>Accept Just Compensation << Alliance Warrior
    .target Mokvar << Horde
    .target Deliana << Alliance
step
    .goto Orgrimmar,34.93,38.04 << Horde
    .goto Ironforge,43.44,52.17 << Alliance
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Mokvar|r << Horde
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Deliana|r << Alliance
    >>|cRXP_WARN_Bring your Tier 0 belt and gloves (in your bags, not the bank)|r
    .turnin 84171 >>Turn in Just Compensation << Horde Druid
    .turnin 84172 >>Turn in Just Compensation << Horde Hunter
    .turnin 84173 >>Turn in Just Compensation << Horde Mage
    .turnin 97412 >>Turn in Just Compensation << Horde Paladin
    .turnin 84174 >>Turn in Just Compensation << Horde Priest
    .turnin 84175 >>Turn in Just Compensation << Horde Rogue
    .turnin 84176 >>Turn in Just Compensation << Horde Shaman
    .turnin 84177 >>Turn in Just Compensation << Horde Warlock
    .turnin 84178 >>Turn in Just Compensation << Horde Warrior
    .turnin 84163 >>Turn in Just Compensation << Alliance Druid
    .turnin 84164 >>Turn in Just Compensation << Alliance Hunter
    .turnin 84165 >>Turn in Just Compensation << Alliance Mage
    .turnin 84166 >>Turn in Just Compensation << Alliance Paladin
    .turnin 84167 >>Turn in Just Compensation << Alliance Priest
    .turnin 84168 >>Turn in Just Compensation << Alliance Rogue
    .turnin 97448 >>Turn in Just Compensation << Alliance Shaman
    .turnin 84169 >>Turn in Just Compensation << Alliance Warlock
    .turnin 84170 >>Turn in Just Compensation << Alliance Warrior
    .accept 8930 >>Accept In Search of Anthion << Horde
    .accept 8929 >>Accept In Search of Anthion << Alliance
    *|cRXP_WARN_Pick the reward for your specialization|r: the same one as in part 1
    *Feline (Feral DPS): Girdle, Fists << Druid
    *Astral (Balance): Sash, Hands << Druid
    *Guardian (Feral tank): Waistguard, Grips << Druid
    *Mender (Restoration): Cord, Gauntlets << Druid
    *Your class has one version of these pieces: take the reward << Hunter
    *Your class has one version of these pieces: take the reward << Mage
    *Merciful (Holy): Cord, Fists << Paladin
    *Radiant (Retribution): Belt, Gauntlets << Paladin
    *Divine Will (Protection): Waistguard, Handguards << Paladin
    *Dawn (Healer): Belt, Mitts << Priest
    *Twilight (Shadow): Cord, Hands << Priest
    *Your class has one version of these pieces: take the reward << Rogue
    *Relief's (Restoration): Sash, Grasp << Shaman
    *Eruption's (Elemental): Cord, Gauntlets << Shaman
    *Impact's (Enhancement): Girdle, Fists << Shaman
    *Your class has one version of these pieces: take the reward << Warlock
    *Immoveable (Protection): Waistguard, Handguards << Warrior
    *Unstoppable (Melee DPS): Belt, Gauntlets << Warrior
    .target Mokvar << Horde
    .target Deliana << Alliance
]])

RXPGuides.RegisterGuide([[
#forever
#version 1
#group ceramicwhite's Guides
#subgroup Feralheart Set (Tier 0.5) << Druid
#subgroup Beastmaster's Set (Tier 0.5) << Hunter
#subgroup Sorcerer's Set (Tier 0.5) << Mage
#subgroup Soulforge Set (Tier 0.5) << Paladin
#subgroup Virtuous Set (Tier 0.5) << Priest
#subgroup Darkmantle Set (Tier 0.5) << Rogue
#subgroup The Five Thunders Set (Tier 0.5) << Shaman
#subgroup Deathmist Set (Tier 0.5) << Warlock
#subgroup Heroism Set (Tier 0.5) << Warrior
#name Tier 0.5 Part 3: Legs, Shoulders & Boots
#guideKind gearset
#guideIcon rxp-icon-quest
#next Tier 0.5 Part 4: Helm & Chest

step
    #optional
    +|cRXP_WARN_Finish part 2 first: this part starts where it ends|r
    .isQuestAvailable 84171 << Horde Druid
    .isQuestAvailable 84172 << Horde Hunter
    .isQuestAvailable 84173 << Horde Mage
    .isQuestAvailable 97412 << Horde Paladin
    .isQuestAvailable 84174 << Horde Priest
    .isQuestAvailable 84175 << Horde Rogue
    .isQuestAvailable 84176 << Horde Shaman
    .isQuestAvailable 84177 << Horde Warlock
    .isQuestAvailable 84178 << Horde Warrior
    .isQuestAvailable 84163 << Alliance Druid
    .isQuestAvailable 84164 << Alliance Hunter
    .isQuestAvailable 84165 << Alliance Mage
    .isQuestAvailable 84166 << Alliance Paladin
    .isQuestAvailable 84167 << Alliance Priest
    .isQuestAvailable 84168 << Alliance Rogue
    .isQuestAvailable 97448 << Alliance Shaman
    .isQuestAvailable 84169 << Alliance Warlock
    .isQuestAvailable 84170 << Alliance Warrior
step
    >>Obtain the |cRXP_LOOT_Wildheart Boots|r|Hcwp:16715:1|h|h << Druid
    >>Obtain the |cRXP_LOOT_Beaststalker's Boots|r|Hcwp:16675:1|h|h << Hunter
    >>Obtain the |cRXP_LOOT_Magister's Boots|r|Hcwp:16682:1|h|h << Mage
    >>Obtain the |cRXP_LOOT_Lightforge Boots|r|Hcwp:16725:1|h|h << Paladin
    >>Obtain the |cRXP_LOOT_Devout Sandals|r|Hcwp:16691:1|h|h << Priest
    >>Obtain the |cRXP_LOOT_Shadowcraft Boots|r|Hcwp:16711:1|h|h << Rogue
    >>Obtain the |cRXP_LOOT_Boots of Elements|r|Hcwp:16670:1|h|h << Shaman
    >>Obtain the |cRXP_LOOT_Dreadmist Sandals|r|Hcwp:16704:1|h|h << Warlock
    >>Obtain the |cRXP_LOOT_Boots of Valor|r|Hcwp:16734:1|h|h << Warrior
    *Drops: Mother Smolderweb in Lower Blackrock Spire << Druid
    *Drops: Nerub'enkan in Stratholme << Hunter
    *Drops: Hearthsinger Forresten or Postmaster Malown in Stratholme << Mage
    *Drops: Balnazzar in Stratholme << Paladin
    *Drops: Maleki the Pallid in Stratholme << Priest
    *Drops: Rattlegore in Scholomance << Rogue
    *Drops: Highlord Omokk or Urok Doomhowl in Lower Blackrock Spire << Shaman
    *Drops: Baroness Anastari in Stratholme << Warlock
    *Drops: Kirtonos the Herald in Scholomance << Warrior
    >>|cRXP_WARN_You can also buy it on the Auction House. Own it already? Tick the box below, or open your bank first|r
    .collect 16715,1,84187,1,8 << Horde Druid
    .collect 16675,1,84188,1,8 << Horde Hunter
    .collect 16682,1,84189,1,8 << Horde Mage
    .collect 16725,1,97413,1,8 << Horde Paladin
    .collect 16691,1,84190,1,8 << Horde Priest
    .collect 16711,1,84191,1,8 << Horde Rogue
    .collect 16670,1,84192,1,8 << Horde Shaman
    .collect 16704,1,84193,1,8 << Horde Warlock
    .collect 16734,1,84194,1,8 << Horde Warrior
    .collect 16715,1,84179,1,8 << Alliance Druid
    .collect 16675,1,84180,1,8 << Alliance Hunter
    .collect 16682,1,84181,1,8 << Alliance Mage
    .collect 16725,1,84182,1,8 << Alliance Paladin
    .collect 16691,1,84183,1,8 << Alliance Priest
    .collect 16711,1,84184,1,8 << Alliance Rogue
    .collect 16670,1,97449,1,8 << Alliance Shaman
    .collect 16704,1,84185,1,8 << Alliance Warlock
    .collect 16734,1,84186,1,8 << Alliance Warrior
step
    >>Obtain the |cRXP_LOOT_Wildheart Kilt|r|Hcwp:16719:1|h|h << Druid
    >>Obtain the |cRXP_LOOT_Beaststalker's Pants|r|Hcwp:16678:1|h|h << Hunter
    >>Obtain the |cRXP_LOOT_Magister's Leggings|r|Hcwp:16687:1|h|h << Mage
    >>Obtain the |cRXP_LOOT_Lightforge Legplates|r|Hcwp:16728:1|h|h << Paladin
    >>Obtain the |cRXP_LOOT_Devout Skirt|r|Hcwp:16694:1|h|h << Priest
    >>Obtain the |cRXP_LOOT_Shadowcraft Pants|r|Hcwp:16709:1|h|h << Rogue
    >>Obtain the |cRXP_LOOT_Kilt of Elements|r|Hcwp:16668:1|h|h << Shaman
    >>Obtain the |cRXP_LOOT_Dreadmist Leggings|r|Hcwp:16699:1|h|h << Warlock
    >>Obtain the |cRXP_LOOT_Legplates of Valor|r|Hcwp:16732:1|h|h << Warrior
    *Drops: Baron Rivendare in Stratholme (undead side) << Druid
    *Drops: Baron Rivendare in Stratholme (undead side) << Hunter
    *Drops: Baron Rivendare in Stratholme (undead side) << Mage
    *Drops: Baron Rivendare in Stratholme (undead side) << Paladin
    *Drops: Baron Rivendare in Stratholme (undead side) << Priest
    *Drops: Baron Rivendare in Stratholme (undead side) << Rogue
    *Drops: Baron Rivendare in Stratholme (undead side) << Shaman
    *Drops: Baron Rivendare in Stratholme (undead side) << Warlock
    *Drops: Baron Rivendare in Stratholme (undead side) << Warrior
    >>|cRXP_WARN_You can also buy it on the Auction House. Own it already? Tick the box below, or open your bank first|r
    .collect 16719,1,84187,2,8 << Horde Druid
    .collect 16678,1,84188,2,8 << Horde Hunter
    .collect 16687,1,84189,2,8 << Horde Mage
    .collect 16728,1,97413,2,8 << Horde Paladin
    .collect 16694,1,84190,2,8 << Horde Priest
    .collect 16709,1,84191,2,8 << Horde Rogue
    .collect 16668,1,84192,2,8 << Horde Shaman
    .collect 16699,1,84193,2,8 << Horde Warlock
    .collect 16732,1,84194,2,8 << Horde Warrior
    .collect 16719,1,84179,2,8 << Alliance Druid
    .collect 16678,1,84180,2,8 << Alliance Hunter
    .collect 16687,1,84181,2,8 << Alliance Mage
    .collect 16728,1,84182,2,8 << Alliance Paladin
    .collect 16694,1,84183,2,8 << Alliance Priest
    .collect 16709,1,84184,2,8 << Alliance Rogue
    .collect 16668,1,97449,2,8 << Alliance Shaman
    .collect 16699,1,84185,2,8 << Alliance Warlock
    .collect 16732,1,84186,2,8 << Alliance Warrior
step
    >>Obtain the |cRXP_LOOT_Wildheart Spaulders|r|Hcwp:16718:1|h|h << Druid
    >>Obtain the |cRXP_LOOT_Beaststalker's Mantle|r|Hcwp:16679:1|h|h << Hunter
    >>Obtain the |cRXP_LOOT_Magister's Mantle|r|Hcwp:16689:1|h|h << Mage
    >>Obtain the |cRXP_LOOT_Lightforge Spaulders|r|Hcwp:16729:1|h|h << Paladin
    >>Obtain the |cRXP_LOOT_Devout Mantle|r|Hcwp:16695:1|h|h << Priest
    >>Obtain the |cRXP_LOOT_Shadowcraft Spaulders|r|Hcwp:16708:1|h|h << Rogue
    >>Obtain the |cRXP_LOOT_Pauldrons of Elements|r|Hcwp:16669:1|h|h << Shaman
    >>Obtain the |cRXP_LOOT_Dreadmist Mantle|r|Hcwp:16701:1|h|h << Warlock
    >>Obtain the |cRXP_LOOT_Spaulders of Valor|r|Hcwp:16733:1|h|h << Warrior
    *Drops: Gizrul the Slavener in Lower Blackrock Spire << Druid
    *Drops: Overlord Wyrmthalak in Lower Blackrock Spire << Hunter
    *Drops: Ras Frostwhisper in Scholomance << Mage
    *Drops: The Beast in Upper Blackrock Spire << Paladin
    *Drops: Solakar Flamewreath in Upper Blackrock Spire << Priest
    *Drops: Cannon Master Willey in Stratholme << Rogue
    *Drops: Gyth in Upper Blackrock Spire << Shaman
    *Drops: Jandice Barov in Scholomance << Warlock
    *Drops: Warchief Rend Blackhand in Upper Blackrock Spire << Warrior
    >>|cRXP_WARN_You can also buy it on the Auction House. Own it already? Tick the box below, or open your bank first|r
    .collect 16718,1,84187,4,8 << Horde Druid
    .collect 16679,1,84188,4,8 << Horde Hunter
    .collect 16689,1,84189,4,8 << Horde Mage
    .collect 16729,1,97413,4,8 << Horde Paladin
    .collect 16695,1,84190,4,8 << Horde Priest
    .collect 16708,1,84191,4,8 << Horde Rogue
    .collect 16669,1,84192,4,8 << Horde Shaman
    .collect 16701,1,84193,4,8 << Horde Warlock
    .collect 16733,1,84194,4,8 << Horde Warrior
    .collect 16718,1,84179,4,8 << Alliance Druid
    .collect 16679,1,84180,4,8 << Alliance Hunter
    .collect 16689,1,84181,4,8 << Alliance Mage
    .collect 16729,1,84182,4,8 << Alliance Paladin
    .collect 16695,1,84183,4,8 << Alliance Priest
    .collect 16708,1,84184,4,8 << Alliance Rogue
    .collect 16669,1,97449,4,8 << Alliance Shaman
    .collect 16701,1,84185,4,8 << Alliance Warlock
    .collect 16733,1,84186,4,8 << Alliance Warrior
step
    >>|cRXP_WARN_Collect these for Anthion. Buy them on the Auction House if you can:|r
    >>|T133233:0|t[|cRXP_LOOT_Dark Iron Bar|r] x3 |cRXP_WARN_(miners)|r|Hcwp:11371:3|h|h
    >>|T132895:0|t[|cRXP_LOOT_Mooncloth|r] x3 |cRXP_WARN_(tailors)|r|Hcwp:14342:3|h|h
    >>|T134418:0|t[|cRXP_LOOT_Enchanted Leather|r] x20 |cRXP_WARN_(enchanters)|r|Hcwp:12810:20|h|h
    >>|T134355:0|t[|cRXP_LOOT_Cured Rugged Hide|r] x4 |cRXP_WARN_(leatherworkers)|r|Hcwp:15407:4|h|h
    >>|Hcwt:11371*3,14342*3,12810*20,15407*4|h|h
    >>|cRXP_WARN_And for Falrin later:|r
    >>|T136192:0|t[|cRXP_LOOT_Dark Rune|r] x4 |cRXP_WARN_(Scholomance)|r|Hcwp:20520:4|h|h
    >>|T132873:0|t[|cRXP_LOOT_Large Brilliant Shard|r] x8 |cRXP_WARN_(enchanters)|r|Hcwp:14344:8|h|h
    >>|Hcwt:20520*4,14344*8|h|h
    .collect 11371,3,8947,1,8 --Dark Iron Bar (x3)
    .collect 12810,20,8947,1,8 --Enchanted Leather (x20)
    .collect 14342,3,8947,1,8 --Mooncloth (x3)
    .collect 15407,4,8947,1,8 --Cured Rugged Hide (x4)
    .collect 20520,4,8950,1,8 --Dark Rune (x4)
    .collect 14344,8,8950,1,8 --Large Brilliant Shard (x8)
step
    #completewith next
    .zone Orgrimmar >>Travel to |cRXP_WARN_Orgrimmar|r << Horde
    .zone Ironforge >>Travel to |cRXP_WARN_Ironforge|r << Alliance
step
    .goto Orgrimmar,34.93,38.04 << Horde
    .goto Ironforge,43.44,52.17 << Alliance
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Mokvar|r << Horde
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Deliana|r << Alliance
    .accept 8930 >>Accept In Search of Anthion << Horde
    .accept 8929 >>Accept In Search of Anthion << Alliance
    .target Mokvar << Horde
    .target Deliana << Alliance
step
    #completewith FindAnthion
    +|cRXP_WARN_Line up a group that can clear the undead side of Stratholme in 45 minutes|r
step
    #completewith next
    .zone Eastern Plaguelands >>Travel to |cRXP_WARN_Eastern Plaguelands|r
step
    #label FindAnthion
    .goto Eastern Kingdoms,55.06,17.47
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Anthion Harmon::16016|r, outside Stratholme
    .use 22115 >>|cRXP_WARN_Use the|r |T133878:0|t[Extra-Dimensional Ghost Revealer] |cRXP_WARN_to reveal|r |cRXP_FRIENDLY_Anthion|r
    .turnin 8930 >>Turn in In Search of Anthion << Horde
    .turnin 8929 >>Turn in In Search of Anthion << Alliance
    .accept 8945 >>Accept Dead Man's Plea
    .target Anthion Harmon::16016
step
    #completewith next
    .subzone 2017 >>Enter |cRXP_WARN_Stratholme|r
    >>|cRXP_WARN_Enter the undead side with your group|r
step
    >>Kill |cRXP_ENEMY_Baron Rivendare|r within 45 minutes to save |cRXP_FRIENDLY_Ysida Harmon::16031|r
    >>|cRXP_WARN_The timer starts when you get the|r |T136129:0|t[The Baron's Ultimatum] |cRXP_WARN_debuff on entering the undead side|r
    .complete 8945,1 --Ysida Harmon slain (x1)
    .mob Baron Rivendare
    .target Ysida Harmon::16031
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Ysida Harmon::16031|r
    .turnin 8945 >>Turn in Dead Man's Plea
    .accept 8946 >>Accept Proof of Life
    >>|cRXP_WARN_The quest also gives Argent Dawn reputation: you need Honored in part 4|r
    .target Ysida Harmon::16031
step
    .goto Eastern Kingdoms,55.06,17.47
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Anthion Harmon::16016|r outside Stratholme
    .use 22115 >>|cRXP_WARN_Use the|r |T133878:0|t[Extra-Dimensional Ghost Revealer] |cRXP_WARN_to reveal|r |cRXP_FRIENDLY_Anthion|r
    .turnin 8946 >>Turn in Proof of Life
    .accept 8947 >>Accept Anthion's Strange Request
    .target Anthion Harmon::16016
step
    >>|cRXP_WARN_Collect these for Anthion. Buy them on the Auction House if you can:|r
    >>|T133233:0|t[|cRXP_LOOT_Dark Iron Bar|r] x3 |cRXP_WARN_(miners)|r|Hcwp:11371:3|h|h
    >>|T132895:0|t[|cRXP_LOOT_Mooncloth|r] x3 |cRXP_WARN_(tailors)|r|Hcwp:14342:3|h|h
    >>|T134418:0|t[|cRXP_LOOT_Enchanted Leather|r] x20 |cRXP_WARN_(enchanters)|r|Hcwp:12810:20|h|h
    >>|T134355:0|t[|cRXP_LOOT_Cured Rugged Hide|r] x4 |cRXP_WARN_(leatherworkers)|r|Hcwp:15407:4|h|h
    >>|Hcwt:11371*3,14342*3,12810*20,15407*4|h|h
    .collect 11371,3,8947,1,8 --Dark Iron Bar (x3)
    .collect 12810,20,8947,1,8 --Enchanted Leather (x20)
    .collect 14342,3,8947,1,8 --Mooncloth (x3)
    .collect 15407,4,8947,1,8 --Cured Rugged Hide (x4)
step
    .goto Eastern Kingdoms,55.06,17.47
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Anthion Harmon::16016|r outside Stratholme
    .use 22115 >>|cRXP_WARN_Use the|r |T133878:0|t[Extra-Dimensional Ghost Revealer] |cRXP_WARN_to reveal|r |cRXP_FRIENDLY_Anthion|r
    .turnin 8947 >>Turn in Anthion's Strange Request
    .accept 8948 >>Accept Anthion's Old Friend
    .target Anthion Harmon::16016
step
    #completewith FalrinA
    .zone Feralas >>Travel to |cRXP_WARN_Feralas|r
    .subzoneskip 2557
    >>|cRXP_WARN_Dire Maul is a 5-player dungeon: a group is strongly recommended|r
step
    #completewith FalrinA
    .goto Kalimdor,43.39,66.52,20 >>Enter the |cRXP_WARN_northern entrance of Dire Maul|r
    >>|cRXP_WARN_The |T134244:0|t[Crescent Key] opens the door into Dire Maul North and the library|r
    >>|cRXP_WARN_Or ask another player to open it for you|r
    .itemcount 18249,<1
step
    #optional
    #completewith FalrinA
    .goto Kalimdor,43.39,66.52,20 >>Enter the |cRXP_WARN_northern entrance of Dire Maul|r
    .itemcount 18249,1
step
    #label FalrinA
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Falrin Treeshaper::16032|r in the Dire Maul library
    .turnin 8948 >>Turn in Anthion's Old Friend
    .accept 8949 >>Accept Falrin's Vendetta
    .target Falrin Treeshaper::16032
    .macro Way to the Dire Maul entrance >>/way Kalimdor 43.39 66.52 Dire Maul North entrance
step
    >>Kill |cRXP_ENEMY_Gordok ogres|r in |cRXP_WARN_Dire Maul North|r. Loot them for |cRXP_LOOT_Ogre Warbeads|r
    >>|cRXP_WARN_Spirestone ogres in Lower Blackrock Spire drop them too|r
    .complete 8949,1 --Ogre Warbeads (x25)
    .mob Gordok Brute
    .mob Gordok Mauler
    .mob Gordok Enforcer
    .mob Gordok Ogre-Mage
    .mob Gordok Warlock
    .mob Gordok Captain
    .mob Gordok Reaver
    .mob Spirestone Battle Mage
    .mob Spirestone Reaver
    .mob Spirestone Enforcer
    .mob Spirestone Ogre Magus
    .mob Spirestone Mystic
    .mob Spirestone Warlord
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Falrin Treeshaper::16032|r in the Dire Maul library
    .turnin 8949 >>Turn in Falrin's Vendetta
    .accept 8950 >>Accept The Instigator's Enchantment
    >>|cRXP_WARN_Choose either pair of Beads: they are vendor items|r
    .target Falrin Treeshaper::16032
step
    #completewith SpectreEssence
    .goto Kalimdor,42.98,67.73,20 >>Enter the |cRXP_WARN_western entrance of Dire Maul|r
    >>|cRXP_WARN_The |T134244:0|t[Crescent Key] opens the door into Dire Maul West. Or ask another player to open it|r
    .itemcount 18249,<1
step
    #optional
    #completewith SpectreEssence
    .goto Kalimdor,42.98,67.73,20 >>Enter the |cRXP_WARN_western entrance of Dire Maul|r
    .itemcount 18249,1
step
    #label SpectreEssence
    >>Kill the |cRXP_ENEMY_Eldreth ghosts|r in |cRXP_WARN_Dire Maul West|r. Loot them for |cRXP_LOOT_Jeering Spectre's Essence|r
    .complete 8950,1 --Jeering Spectre's Essence (x1)
    .mob Eldreth Spectre
    .mob Eldreth Spirit
    .mob Eldreth Phantasm
    .mob Eldreth Apparition
    .mob Eldreth Sorcerer
    .mob Eldreth Seether
    .mob Eldreth Wraith
step
    >>|cRXP_WARN_Bring|r |T136192:0|t[Dark Runes] x4|Hcwp:20520:4|h|h |cRXP_WARN_and|r |T132873:0|t[Large Brilliant Shards] x8|Hcwp:14344:8|h|h |cRXP_WARN_to Falrin|r
    .collect 14344,8,8950,1,8 --Large Brilliant Shard (x8)
    .collect 20520,4,8950,1,8 --Dark Rune (x4)
step
    #completewith FalrinB
    .goto Kalimdor,43.39,66.52,20 >>Enter the |cRXP_WARN_northern entrance of Dire Maul|r
    .itemcount 18249,<1
step
    #optional
    #completewith FalrinB
    .goto Kalimdor,43.39,66.52,20 >>Enter the |cRXP_WARN_northern entrance of Dire Maul|r
    .itemcount 18249,1
step
    #label FalrinB
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Falrin Treeshaper::16032|r in the Dire Maul library
    .turnin 8950 >>Turn in The Instigator's Enchantment
    .accept 9015 >>Accept The Challenge
    .target Falrin Treeshaper::16032
step
    #completewith next
    .subzone 254 >>Travel to |cRXP_WARN_Blackrock Mountain|r
step
    #completewith RingOfLaw
    .goto Eastern Kingdoms,48.07,62.42
    .subzone 1584,2 >>Enter |cRXP_WARN_Blackrock Depths|r
    >>|cRXP_WARN_Make sure you have a group ready|r
step
    #label RingOfLaw
    .use 21986 >>Go into the |cRXP_WARN_Ring of Law|r arena and use the |T132619:0|t[Banner of Provocation]
    >>That calls |cRXP_ENEMY_Theldren|r and his team. Kill them and loot the |cRXP_LOOT_Top Piece of Lord Valthalak's Amulet|r
    >>|cRXP_WARN_Hard fight: Theldren comes with several level 60 elite adds, so bring crowd control|r
    .complete 9015,1 --Theldren slain (x1)
    .complete 9015,2 --Top Piece of Lord Valthalak's Amulet (x1)
    .mob Theldren
step
    #completewith next
    .zone Eastern Plaguelands >>Travel to |cRXP_WARN_Eastern Plaguelands|r
step
    .goto Eastern Kingdoms,55.06,17.47
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Anthion Harmon::16016|r outside Stratholme
    .use 22115 >>|cRXP_WARN_Use the|r |T133878:0|t[Extra-Dimensional Ghost Revealer] |cRXP_WARN_to reveal|r |cRXP_FRIENDLY_Anthion|r
    .turnin 9015 >>Turn in The Challenge
    .accept 84187 >>Accept Anthion's Parting Words << Horde Druid
    .accept 84188 >>Accept Anthion's Parting Words << Horde Hunter
    .accept 84189 >>Accept Anthion's Parting Words << Horde Mage
    .accept 97413 >>Accept Anthion's Parting Words << Horde Paladin
    .accept 84190 >>Accept Anthion's Parting Words << Horde Priest
    .accept 84191 >>Accept Anthion's Parting Words << Horde Rogue
    .accept 84192 >>Accept Anthion's Parting Words << Horde Shaman
    .accept 84193 >>Accept Anthion's Parting Words << Horde Warlock
    .accept 84194 >>Accept Anthion's Parting Words << Horde Warrior
    .accept 84179 >>Accept Anthion's Parting Words << Alliance Druid
    .accept 84180 >>Accept Anthion's Parting Words << Alliance Hunter
    .accept 84181 >>Accept Anthion's Parting Words << Alliance Mage
    .accept 84182 >>Accept Anthion's Parting Words << Alliance Paladin
    .accept 84183 >>Accept Anthion's Parting Words << Alliance Priest
    .accept 84184 >>Accept Anthion's Parting Words << Alliance Rogue
    .accept 97449 >>Accept Anthion's Parting Words << Alliance Shaman
    .accept 84185 >>Accept Anthion's Parting Words << Alliance Warlock
    .accept 84186 >>Accept Anthion's Parting Words << Alliance Warrior
    .target Anthion Harmon::16016
step
    #completewith next
    .zone Orgrimmar >>Travel to |cRXP_WARN_Orgrimmar|r << Horde
    .zone Ironforge >>Travel to |cRXP_WARN_Ironforge|r << Alliance
step
    .goto Orgrimmar,34.93,38.04 << Horde
    .goto Ironforge,43.44,52.17 << Alliance
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Mokvar|r << Horde
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Deliana|r << Alliance
    >>|cRXP_WARN_Bring your Tier 0 boots, legs and shoulders (in your bags, not the bank)|r
    .turnin 84187 >>Turn in Anthion's Parting Words << Horde Druid
    .turnin 84188 >>Turn in Anthion's Parting Words << Horde Hunter
    .turnin 84189 >>Turn in Anthion's Parting Words << Horde Mage
    .turnin 97413 >>Turn in Anthion's Parting Words << Horde Paladin
    .turnin 84190 >>Turn in Anthion's Parting Words << Horde Priest
    .turnin 84191 >>Turn in Anthion's Parting Words << Horde Rogue
    .turnin 84192 >>Turn in Anthion's Parting Words << Horde Shaman
    .turnin 84193 >>Turn in Anthion's Parting Words << Horde Warlock
    .turnin 84194 >>Turn in Anthion's Parting Words << Horde Warrior
    .turnin 84179 >>Turn in Anthion's Parting Words << Alliance Druid
    .turnin 84180 >>Turn in Anthion's Parting Words << Alliance Hunter
    .turnin 84181 >>Turn in Anthion's Parting Words << Alliance Mage
    .turnin 84182 >>Turn in Anthion's Parting Words << Alliance Paladin
    .turnin 84183 >>Turn in Anthion's Parting Words << Alliance Priest
    .turnin 84184 >>Turn in Anthion's Parting Words << Alliance Rogue
    .turnin 97449 >>Turn in Anthion's Parting Words << Alliance Shaman
    .turnin 84185 >>Turn in Anthion's Parting Words << Alliance Warlock
    .turnin 84186 >>Turn in Anthion's Parting Words << Alliance Warrior
    .accept 9032 >>Accept Bodley's Unfortunate Fate << Horde
    .accept 8960 >>Accept Bodley's Unfortunate Fate << Alliance
    *|cRXP_WARN_Pick the reward for your specialization|r: the same one as before
    *Feline (Feral DPS): Walkers, Trousers, Epaulets << Druid
    *Astral (Balance): Galoshes, Kilt, Spaulders << Druid
    *Guardian (Feral tank): Treads, Legguards, Pauldrons << Druid
    *Mender (Restoration): Sandals, Pants, Mantle << Druid
    *Your class has one version of these pieces: take the reward << Hunter
    *Your class has one version of these pieces: take the reward << Mage
    *Merciful (Holy): Treads, Leggings, Epaulets << Paladin
    *Radiant (Retribution): Warboots, Legplates, Spaulders << Paladin
    *Divine Will (Protection): Sabatons, Legguards, Pauldrons << Paladin
    *Dawn (Healer): Sandals, Skirt, Mantle << Priest
    *Twilight (Shadow): Slippers, Leggings, Epaulets << Priest
    *Your class has one version of these pieces: take the reward << Rogue
    *Relief's (Restoration): Greaves, Leggings, Mantle << Shaman
    *Eruption's (Elemental): Slippers, Kilt, Pauldrons << Shaman
    *Impact's (Enhancement): Treads, Legplates, Spaulders << Shaman
    *Your class has one version of these pieces: take the reward << Warlock
    *Immoveable (Protection): Sabatons, Legguards, Pauldrons << Warrior
    *Unstoppable (Melee DPS): Battleboots, Legplates, Spaulders << Warrior
    .target Mokvar << Horde
    .target Deliana << Alliance
]])

RXPGuides.RegisterGuide([[
#forever
#version 1
#group ceramicwhite's Guides
#subgroup Feralheart Set (Tier 0.5) << Druid
#subgroup Beastmaster's Set (Tier 0.5) << Hunter
#subgroup Sorcerer's Set (Tier 0.5) << Mage
#subgroup Soulforge Set (Tier 0.5) << Paladin
#subgroup Virtuous Set (Tier 0.5) << Priest
#subgroup Darkmantle Set (Tier 0.5) << Rogue
#subgroup The Five Thunders Set (Tier 0.5) << Shaman
#subgroup Deathmist Set (Tier 0.5) << Warlock
#subgroup Heroism Set (Tier 0.5) << Warrior
#name Tier 0.5 Part 4: Helm & Chest
#guideKind gearset
#guideIcon rxp-icon-quest

step
    #optional
    +|cRXP_WARN_Finish part 3 first: this part starts where it ends|r
    .isQuestAvailable 84187 << Horde Druid
    .isQuestAvailable 84188 << Horde Hunter
    .isQuestAvailable 84189 << Horde Mage
    .isQuestAvailable 97413 << Horde Paladin
    .isQuestAvailable 84190 << Horde Priest
    .isQuestAvailable 84191 << Horde Rogue
    .isQuestAvailable 84192 << Horde Shaman
    .isQuestAvailable 84193 << Horde Warlock
    .isQuestAvailable 84194 << Horde Warrior
    .isQuestAvailable 84179 << Alliance Druid
    .isQuestAvailable 84180 << Alliance Hunter
    .isQuestAvailable 84181 << Alliance Mage
    .isQuestAvailable 84182 << Alliance Paladin
    .isQuestAvailable 84183 << Alliance Priest
    .isQuestAvailable 84184 << Alliance Rogue
    .isQuestAvailable 97449 << Alliance Shaman
    .isQuestAvailable 84185 << Alliance Warlock
    .isQuestAvailable 84186 << Alliance Warrior
step
    >>Obtain the |cRXP_LOOT_Wildheart Cowl|r|Hcwp:16720:1|h|h << Druid
    >>Obtain the |cRXP_LOOT_Beaststalker's Cap|r|Hcwp:16677:1|h|h << Hunter
    >>Obtain the |cRXP_LOOT_Magister's Crown|r|Hcwp:16686:1|h|h << Mage
    >>Obtain the |cRXP_LOOT_Lightforge Helm|r|Hcwp:16727:1|h|h << Paladin
    >>Obtain the |cRXP_LOOT_Devout Crown|r|Hcwp:16693:1|h|h << Priest
    >>Obtain the |cRXP_LOOT_Shadowcraft Cap|r|Hcwp:16707:1|h|h << Rogue
    >>Obtain the |cRXP_LOOT_Coif of Elements|r|Hcwp:16667:1|h|h << Shaman
    >>Obtain the |cRXP_LOOT_Dreadmist Mask|r|Hcwp:16698:1|h|h << Warlock
    >>Obtain the |cRXP_LOOT_Helm of Valor|r|Hcwp:16731:1|h|h << Warrior
    *Drops: Darkmaster Gandling in Scholomance << Druid
    *Drops: Darkmaster Gandling in Scholomance << Hunter
    *Drops: Darkmaster Gandling in Scholomance << Mage
    *Drops: Darkmaster Gandling in Scholomance << Paladin
    *Drops: Darkmaster Gandling in Scholomance << Priest
    *Drops: Darkmaster Gandling in Scholomance << Rogue
    *Drops: Darkmaster Gandling in Scholomance << Shaman
    *Drops: Darkmaster Gandling in Scholomance << Warlock
    *Drops: Darkmaster Gandling in Scholomance << Warrior
    >>|cRXP_WARN_You can also buy it on the Auction House. Own it already? Tick the box below, or open your bank first|r
    .collect 16720,1,84203,1,8 << Horde Druid
    .collect 16677,1,84204,1,8 << Horde Hunter
    .collect 16686,1,84205,1,8 << Horde Mage
    .collect 16727,1,97414,1,8 << Horde Paladin
    .collect 16693,1,84206,1,8 << Horde Priest
    .collect 16707,1,84207,1,8 << Horde Rogue
    .collect 16667,1,84208,1,8 << Horde Shaman
    .collect 16698,1,84209,1,8 << Horde Warlock
    .collect 16731,1,84210,1,8 << Horde Warrior
    .collect 16720,1,84195,1,8 << Alliance Druid
    .collect 16677,1,84196,1,8 << Alliance Hunter
    .collect 16686,1,84197,1,8 << Alliance Mage
    .collect 16727,1,84198,1,8 << Alliance Paladin
    .collect 16693,1,84199,1,8 << Alliance Priest
    .collect 16707,1,84200,1,8 << Alliance Rogue
    .collect 16667,1,97450,1,8 << Alliance Shaman
    .collect 16698,1,84201,1,8 << Alliance Warlock
    .collect 16731,1,84202,1,8 << Alliance Warrior
step
    >>Obtain the |cRXP_LOOT_Wildheart Vest|r|Hcwp:16706:1|h|h << Druid
    >>Obtain the |cRXP_LOOT_Beaststalker's Tunic|r|Hcwp:16674:1|h|h << Hunter
    >>Obtain the |cRXP_LOOT_Magister's Robes|r|Hcwp:16688:1|h|h << Mage
    >>Obtain the |cRXP_LOOT_Lightforge Breastplate|r|Hcwp:16726:1|h|h << Paladin
    >>Obtain the |cRXP_LOOT_Devout Robe|r|Hcwp:16690:1|h|h << Priest
    >>Obtain the |cRXP_LOOT_Shadowcraft Tunic|r|Hcwp:16721:1|h|h << Rogue
    >>Obtain the |cRXP_LOOT_Vest of Elements|r|Hcwp:16666:1|h|h << Shaman
    >>Obtain the |cRXP_LOOT_Dreadmist Robe|r|Hcwp:16700:1|h|h << Warlock
    >>Obtain the |cRXP_LOOT_Breastplate of Valor|r|Hcwp:16730:1|h|h << Warrior
    *Drops: General Drakkisath in Upper Blackrock Spire << Druid
    *Drops: General Drakkisath in Upper Blackrock Spire << Hunter
    *Drops: General Drakkisath in Upper Blackrock Spire << Mage
    *Drops: General Drakkisath in Upper Blackrock Spire << Paladin
    *Drops: General Drakkisath in Upper Blackrock Spire << Priest
    *Drops: General Drakkisath in Upper Blackrock Spire << Rogue
    *Drops: General Drakkisath in Upper Blackrock Spire << Shaman
    *Drops: General Drakkisath in Upper Blackrock Spire << Warlock
    *Drops: General Drakkisath in Upper Blackrock Spire << Warrior
    >>|cRXP_WARN_You can also buy it on the Auction House. Own it already? Tick the box below, or open your bank first|r
    .collect 16706,1,84203,2,8 << Horde Druid
    .collect 16674,1,84204,2,8 << Horde Hunter
    .collect 16688,1,84205,2,8 << Horde Mage
    .collect 16726,1,97414,2,8 << Horde Paladin
    .collect 16690,1,84206,2,8 << Horde Priest
    .collect 16721,1,84207,2,8 << Horde Rogue
    .collect 16666,1,84208,2,8 << Horde Shaman
    .collect 16700,1,84209,2,8 << Horde Warlock
    .collect 16730,1,84210,2,8 << Horde Warrior
    .collect 16706,1,84195,2,8 << Alliance Druid
    .collect 16674,1,84196,2,8 << Alliance Hunter
    .collect 16688,1,84197,2,8 << Alliance Mage
    .collect 16726,1,84198,2,8 << Alliance Paladin
    .collect 16690,1,84199,2,8 << Alliance Priest
    .collect 16721,1,84200,2,8 << Alliance Rogue
    .collect 16666,1,97450,2,8 << Alliance Shaman
    .collect 16700,1,84201,2,8 << Alliance Warlock
    .collect 16730,1,84202,2,8 << Alliance Warrior
step
    +|cRXP_WARN_Tier 0.5, part 4 of 4: helm, chest and Lord Valthalak|r
    *This is the long part. It has five dungeon bosses, an elite you summon, and four rare drops: plan a few evenings
    *Bring |cRXP_WARN_120 gold|r for the |T133879:0|t[Hallowed Brazier], a |T134821:0|t[Flask of Supreme Power] and |cRXP_WARN_Honored|r with the Argent Dawn
    *On Forever, Executor Asharell replaces the Duke of Cynders: there is no Silithus summoning and no Cenarion Circle step
    *Bodley hands out one of four component quests by class. The guide shows every branch and hides the ones you do not get
step
    #completewith next
    .zone Orgrimmar >>Travel to |cRXP_WARN_Orgrimmar|r << Horde
    .zone Ironforge >>Travel to |cRXP_WARN_Ironforge|r << Alliance
step
    #label BodleyStart
    .goto Orgrimmar,34.93,38.04 << Horde
    .goto Ironforge,43.44,52.17 << Alliance
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Mokvar|r << Horde
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Deliana|r << Alliance
    .accept 9032 >>Accept Bodley's Unfortunate Fate << Horde
    .accept 8960 >>Accept Bodley's Unfortunate Fate << Alliance
    .target Mokvar << Horde
    .target Deliana << Alliance
step
    >>|cRXP_WARN_Collect a|r |T134821:0|t[|cRXP_LOOT_Flask of Supreme Power|r] |cRXP_WARN_for later. Buy it on the Auction House if you can|r|Hcwp:13512:1|h|h
    >>|cRXP_WARN_Crafting it needs 30 Dreamfoil, 10 Mountain Silversage, a Black Lotus and a Crystal Vial|r
    .collect 13512,1,8994,1,8 --Flask of Supreme Power (x1)
step
    .reputation 529,honored >>Reach |cRXP_WARN_Honored|r with the Argent Dawn
    >>The Hallowed Brazier will not be sold to you before that
    *Kill undead in the Plaguelands, Stratholme and Scholomance. Dead Man's Plea in part 3 gave you a start
step
    #completewith next
    .subzone 2268 >>Travel to Light's Hope Chapel in |cRXP_WARN_Eastern Plaguelands|r
step
    .goto Eastern Kingdoms,60.64,22.23
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Quartermaster Miranda Breechlock::11536|r
    >>|cRXP_LOOT_Buy a Hallowed Brazier|r from her. |cRXP_WARN_It costs about 120 gold at Honored|r
    .collect 22014,1,8961,1,8 --Hallowed Brazier (x1)
    .target Quartermaster Miranda Breechlock::11536
step
    #completewith next
    .subzone 254 >>Travel to |cRXP_WARN_Blackrock Mountain|r
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Bodley::16033|r
    .use 22115 >>|cRXP_WARN_Use the|r |T133878:0|t[Extra-Dimensional Ghost Revealer] |cRXP_WARN_to reveal|r |cRXP_FRIENDLY_Bodley|r
    .turnin 9032 >>Turn in Bodley's Unfortunate Fate << Horde
    .turnin 8960 >>Turn in Bodley's Unfortunate Fate << Alliance
    .accept 8961 >>Accept Three Kings of Flame
    >>|cRXP_WARN_He asks for the Ember of Emberseer, the Incendicite of Incendius, the Ash of Asharell and the Hallowed Brazier|r
    .target Bodley::16033
step
    #completewith next
    .goto Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Enter |cRXP_WARN_Upper Blackrock Spire|r
    >>|cRXP_WARN_This is a 10-player dungeon. You or someone in your party needs the|r |T133343:0|t[Seal of Ascension] |cRXP_WARN_to open the door|r
step
    >>Kill |cRXP_ENEMY_Pyroguard Emberseer|r. Loot him for the |cRXP_LOOT_Ember of Emberseer|r
    >>|cRXP_WARN_He is the first boss of Upper Blackrock Spire|r
    .collect 21988,1,8961,1,8 --Ember of Emberseer (x1)
    .mob Pyroguard Emberseer
step
    #completewith next
    .goto Eastern Kingdoms,48.07,62.42
    .subzone 1584,2 >>Enter |cRXP_WARN_Blackrock Depths|r
    >>|cRXP_WARN_Make sure you have a group ready|r
step
    >>Kill |cRXP_ENEMY_Lord Incendius|r. Loot him for the |cRXP_LOOT_Incendicite of Incendius|r
    .collect 21987,1,8961,1,8 --Incendicite of Incendius (x1)
    .mob Lord Incendius
step
    #completewith AsharellKill
    .zone Burning Steppes >>Travel to |cRXP_WARN_Burning Steppes|r
step
    #label AsharellKill
    .goto Burning Steppes,73.19,67.62,30
    >>Find the |cRXP_PICK_Forgotten Brazier|r in the |cRXP_WARN_cave in the south-east of Burning Steppes|r and light it to summon |cRXP_ENEMY_Executor Asharell|r
    >>|cRXP_WARN_He is a level 62 elite. The Ash of Asharell is loot for the whole group, so bring a group|r
    >>Kill him and loot the |cRXP_LOOT_Ash of Asharell|r
    .collect 279415,1,8961,1,8 --Ash of Asharell (x1)
    .mob Executor Asharell
    .macro Way to the Forgotten Brazier >>/way Burning Steppes 73.2 67.6 Forgotten Brazier
    *|cRXP_WARN_Not confirmed in game:|r the spot comes from Forever's spawn data for Executor Asharell. Ask the group if you cannot find it
step
    #completewith next
    .subzone 254 >>Travel to |cRXP_WARN_Blackrock Mountain|r
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Bodley::16033|r
    .use 22115 >>|cRXP_WARN_Use the|r |T133878:0|t[Extra-Dimensional Ghost Revealer] |cRXP_WARN_to reveal|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8961 >>Turn in Three Kings of Flame
    .acceptmultiple 8962,8963,8964,8965 >>Accept Components of Importance
    >>|cRXP_WARN_Bodley gives you one of the four, by class. These are the ones Forever gives each class:|r
    *Druid: Starbreeze Relic (Frostmaul giants, Winterspring) and Druidical Remains (Hive'Regal, Silithus) << Druid
    *Hunter: Sword of Zealotry (Scarlet Praetorians, Plaguelands) and Soul Ashes (Purgation Isle, Hillsbrad) << Hunter
    *Mage: Druidical Remains (Hive'Regal, Silithus) and Sword of Zealotry (Scarlet Praetorians, Plaguelands) << Mage
    *Paladin: Soul Ashes (Purgation Isle, Hillsbrad) and Druidical Remains (Hive'Regal, Silithus) << Paladin
    *Priest: Soul Ashes (Purgation Isle, Hillsbrad) and Sword of Zealotry (Scarlet Praetorians, Plaguelands) << Priest
    *Rogue: Sword of Zealotry (Scarlet Praetorians, Plaguelands) and Starbreeze Relic (Frostmaul giants, Winterspring) << Rogue
    *Shaman: Soul Ashes (Purgation Isle, Hillsbrad) and Druidical Remains (Hive'Regal, Silithus) << Shaman
    *Warlock: Starbreeze Relic (Frostmaul giants, Winterspring) and Soul Ashes (Purgation Isle, Hillsbrad) << Warlock
    *Warrior: Druidical Remains (Hive'Regal, Silithus) and Starbreeze Relic (Frostmaul giants, Winterspring) << Warrior
    .target Bodley::16033
step
    #completewith next
    .subzone 2744 >>Travel to Hive'Regal in |cRXP_WARN_Silithus|r
    .isOnQuest 8962
step
    #loop
    .goto Silithus,52.43,79.27,0
    .goto Silithus,52.43,79.27,70,0
    .goto Silithus,54.16,86.27,70,0
    .goto Silithus,61.65,92.96,70,0
    .goto Silithus,62.36,80.71,70,0
    .goto Silithus,65.09,76.11,70,0
    >>Kill the elite |cRXP_ENEMY_Hive'Regal|r mobs. Loot them for the |cRXP_LOOT_Druidical Remains|r
    >>|cRXP_WARN_It has a very low drop rate and can take a long time: a 5-player group helps|r
    .complete 8962,1 --Druidical Remains (x1)
    .mob Hive'Regal Spitfire
    .mob Hive'Regal Hive Lord
    .mob Hive'Regal Slavemaker
    .mob Hive'Regal Ambusher
    .mob Hive'Regal Burrower
    .isOnQuest 8962
step
    #completewith next
    .subzone 2249 >>Travel to Frostwhisper Gorge in |cRXP_WARN_Winterspring|r
    .isOnQuest 8963
step
    #loop
    .goto Winterspring,62.82,69.22,0
    .goto Winterspring,62.82,69.22,50,0
    .goto Winterspring,63.81,71.99,50,0
    .goto Winterspring,65.56,70.03,50,0
    .goto Winterspring,60.76,67.62,50,0
    .goto Winterspring,58.32,68.2,50,0
    >>Kill the elite |cRXP_ENEMY_Frostmaul Giants|r and |cRXP_ENEMY_Frostmaul Preservers|r. Loot them for the |cRXP_LOOT_Starbreeze Village Relic|r
    >>|cRXP_WARN_It has a very low drop rate and can take a long time: a 5-player group helps|r
    .complete 8963,1 --Starbreeze Village Relic (x1)
    .mob Frostmaul Giant
    .mob Frostmaul Preserver
    .isOnQuest 8963
step
    #completewith next
    .subzone 2266 >>Travel to Tyr's Hand in |cRXP_WARN_Eastern Plaguelands|r
    .isOnQuest 8964
step
    #loop
    .goto Eastern Kingdoms,61.16,24.98,0
    .goto Eastern Kingdoms,61.16,24.98,60,0
    >>Kill the elite |cRXP_ENEMY_Scarlet Praetorians|r. Loot them for the |cRXP_LOOT_Brilliant Sword of Zealotry|r
    >>|cRXP_WARN_It has a very low drop rate and can take a long time: a 5-player group helps|r
    .complete 8964,1 --Brilliant Sword of Zealotry (x1)
    .mob Scarlet Praetorian
    .isOnQuest 8964
step
    #completewith next
    .goto Hillsbrad Foothills,19.67,76.92
    .subzone 896 >>Travel to Purgation Isle in |cRXP_WARN_Hillsbrad Foothills|r
    .isOnQuest 8965
step
    #loop
    .goto Hillsbrad Foothills,14.36,82.2,0
    .goto Hillsbrad Foothills,14.36,82.2,50,0
    .goto Hillsbrad Foothills,17.1,80.7,50,0
    .goto Hillsbrad Foothills,19.11,77.47,50,0
    .goto Hillsbrad Foothills,16.05,77.08,50,0
    >>Kill the elite undead ghosts on the island. Loot them for |cRXP_LOOT_Soul Ashes of the Banished|r
    >>|cRXP_WARN_It has a very low drop rate and can take a long time: a 5-player group helps|r
    .complete 8965,1 --Soul Ashes of the Banished (x1)
    .mob Cursed Paladin
    .mob Writhing Mage
    .mob Condemned Acolyte
    .mob Condemned Monk
    .mob Cursed Justicar
    .isOnQuest 8965
step
    #completewith next
    .subzone 254 >>Travel to |cRXP_WARN_Blackrock Mountain|r
step
    #label LeftPiece
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Bodley::16033|r
    .use 22115 >>|cRXP_WARN_Use the|r |T133878:0|t[Extra-Dimensional Ghost Revealer] |cRXP_WARN_to reveal|r |cRXP_FRIENDLY_Bodley|r
    .turnin -8962 >>Turn in Components of Importance
    .turnin -8963 >>Turn in Components of Importance
    .turnin -8964 >>Turn in Components of Importance
    .turnin -8965 >>Turn in Components of Importance
    .acceptmultiple 8966,8967,8968,8969 >>Accept The Left Piece of Lord Valthalak's Amulet
    .target Bodley::16033
step
    #completewith next
    .goto Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Enter |cRXP_WARN_Blackrock Spire|r
    >>|cRXP_WARN_Make sure you have a group ready|r
    .isOnQuest 8966
step
    >>Kill |cRXP_ENEMY_Mor Grayhoof|r. Loot him for the |cRXP_LOOT_Left Piece of Lord Valthalak's Amulet|r
    .use 22049 >>|cRXP_WARN_Use the|r |T133881:0|t[Brazier of Beckoning] |cRXP_WARN_in|r |cRXP_ENEMY_War Master Voone's|r |cRXP_WARN_room to summon|r |cRXP_ENEMY_Mor Grayhoof|r
    .complete 8966,1 --Mor Grayhoof slain (x1)
    .complete 8966,2 --Left Piece of Lord Valthalak's Amulet (x1)
    .mob Mor Grayhoof
    .isOnQuest 8966
step
    #completewith next
    .zone Feralas >>Travel to |cRXP_WARN_Feralas|r
    .subzoneskip 2557
    .isOnQuest 8967
step
    #completewith next
    .goto Kalimdor,43.84,67.41,20 >>Enter the |cRXP_WARN_eastern entrance of Dire Maul|r
    >>|cRXP_WARN_Make sure you have a group ready|r
    .isOnQuest 8967
step
    >>Kill |cRXP_ENEMY_Isalien|r. Loot her for the |cRXP_LOOT_Left Piece of Lord Valthalak's Amulet|r
    .use 22050 >>|cRXP_WARN_Use the|r |T133881:0|t[Brazier of Beckoning] |cRXP_WARN_in|r |cRXP_ENEMY_Alzzin the Wildshaper's|r |cRXP_WARN_room to summon|r |cRXP_ENEMY_Isalien|r
    .complete 8967,1 --Isalien slain (x1)
    .complete 8967,2 --Left Piece of Lord Valthalak's Amulet (x1)
    .mob Isalien
    .isOnQuest 8967
step
    #completewith next
    .zone Eastern Plaguelands >>Travel to |cRXP_WARN_Eastern Plaguelands|r
    .subzoneskip 2017
    .isOnQuest 8968
step
    #completewith next
    .goto Eastern Kingdoms,55.06,17.47
    .subzone 2017 >>Enter |cRXP_WARN_Stratholme|r
    >>|cRXP_WARN_Make sure you have a group ready|r
    .isOnQuest 8968
step
    >>Kill |cRXP_ENEMY_Jarien|r and |cRXP_ENEMY_Sothos|r. Loot them for the |cRXP_LOOT_Left Piece of Lord Valthalak's Amulet|r
    .use 22051 >>|cRXP_WARN_Use the|r |T133881:0|t[Brazier of Beckoning] |cRXP_WARN_in|r |cRXP_ENEMY_Balnazzar's|r |cRXP_WARN_room to summon|r |cRXP_ENEMY_Jarien|r |cRXP_WARN_and|r |cRXP_ENEMY_Sothos|r
    .complete 8968,1 --Jarien slain (x1)
    .complete 8968,2 --Sothos slain (x1)
    .complete 8968,3 --Left Piece of Lord Valthalak's Amulet (x1)
    .mob Balnazzar
    .mob Jarien
    .mob Sothos
    .isOnQuest 8968
step
    #completewith next
    .zone Western Plaguelands >>Travel to |cRXP_WARN_Western Plaguelands|r
    .subzoneskip 2057
    .isOnQuest 8969
step
    #completewith next
    .goto Eastern Kingdoms,52.75,26.41
    .subzone 2057 >>Enter |cRXP_WARN_Scholomance|r
    >>|cRXP_WARN_Make sure you have a group ready|r
    .isOnQuest 8969
step
    >>Kill |cRXP_ENEMY_Kormok|r. Loot him for the |cRXP_LOOT_Left Piece of Lord Valthalak's Amulet|r
    .use 22052 >>|cRXP_WARN_Use the|r |T133881:0|t[Brazier of Beckoning] |cRXP_WARN_in|r |cRXP_ENEMY_Ras Frostwhisper's|r |cRXP_WARN_room to summon|r |cRXP_ENEMY_Kormok|r
    .complete 8969,1 --Kormok slain (x1)
    .complete 8969,2 --Left Piece of Lord Valthalak's Amulet (x1)
    .mob Kormok
    .isOnQuest 8969
step
    #completewith next
    .subzone 254 >>Travel to |cRXP_WARN_Blackrock Mountain|r
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Bodley::16033|r
    .use 22115 >>|cRXP_WARN_Use the|r |T133878:0|t[Extra-Dimensional Ghost Revealer] |cRXP_WARN_to reveal|r |cRXP_FRIENDLY_Bodley|r
    .turnin -8966 >>Turn in The Left Piece of Lord Valthalak's Amulet
    .turnin -8967 >>Turn in The Left Piece of Lord Valthalak's Amulet
    .turnin -8968 >>Turn in The Left Piece of Lord Valthalak's Amulet
    .turnin -8969 >>Turn in The Left Piece of Lord Valthalak's Amulet
    *The Left Piece stays with you: you need it again to build the amulet
    .accept 8970 >>Accept I See Alcaz Island In Your Future...
    .target Bodley::16033
step
    #completewith next
    .goto Dustwallow Marsh,72.26,18.28
    .subzone 2079 >>Travel to Alcaz Island in |cRXP_WARN_Dustwallow Marsh|r
step
    #loop
    .goto Dustwallow Marsh,76.7,19.36,0
    .goto Dustwallow Marsh,76.7,19.36,50,0
    .goto Dustwallow Marsh,75.74,21.88,50,0
    .goto Dustwallow Marsh,74.23,17.85,50,0
    .goto Dustwallow Marsh,75.13,14.63,50,0
    >>Kill the elite |cRXP_ENEMY_Strashaz naga|r. Loot them for |cRXP_LOOT_Bloodkelp|r
    >>|cRXP_WARN_It has a very low drop rate and can take a long time: a 5-player group helps|r
    .complete 8970,1 --Bloodkelp (x20)
    .mob Strashaz Warrior
    .mob Strashaz Serpent Guard
    .mob Strashaz Sorceress
    .mob Strashaz Siren
step
    #completewith next
    .subzone 254 >>Travel to |cRXP_WARN_Blackrock Mountain|r
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Bodley::16033|r
    .use 22115 >>|cRXP_WARN_Use the|r |T133878:0|t[Extra-Dimensional Ghost Revealer] |cRXP_WARN_to reveal|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8970 >>Turn in I See Alcaz Island In Your Future...
    .acceptmultiple 8985,8986,8987,8988 >>Accept More Components of Importance
    >>|cRXP_WARN_Bodley asks for your class second component. The rewards are potions: take either|r
    .target Bodley::16033
step
    #completewith next
    .subzone 2744 >>Travel to Hive'Regal in |cRXP_WARN_Silithus|r
    .isOnQuest 8986
step
    #loop
    .goto Silithus,52.43,79.27,0
    .goto Silithus,52.43,79.27,70,0
    .goto Silithus,54.16,86.27,70,0
    .goto Silithus,61.65,92.96,70,0
    .goto Silithus,62.36,80.71,70,0
    .goto Silithus,65.09,76.11,70,0
    >>Kill the elite |cRXP_ENEMY_Hive'Regal|r mobs. Loot them for the |cRXP_LOOT_Druidical Remains|r
    >>|cRXP_WARN_It has a very low drop rate and can take a long time: a 5-player group helps|r
    .complete 8986,1 --Druidical Remains (x1)
    .mob Hive'Regal Spitfire
    .mob Hive'Regal Hive Lord
    .mob Hive'Regal Slavemaker
    .mob Hive'Regal Ambusher
    .mob Hive'Regal Burrower
    .isOnQuest 8986
step
    #completewith next
    .subzone 2249 >>Travel to Frostwhisper Gorge in |cRXP_WARN_Winterspring|r
    .isOnQuest 8985
step
    #loop
    .goto Winterspring,62.82,69.22,0
    .goto Winterspring,62.82,69.22,50,0
    .goto Winterspring,63.81,71.99,50,0
    .goto Winterspring,65.56,70.03,50,0
    .goto Winterspring,60.76,67.62,50,0
    .goto Winterspring,58.32,68.2,50,0
    >>Kill the elite |cRXP_ENEMY_Frostmaul Giants|r and |cRXP_ENEMY_Frostmaul Preservers|r. Loot them for the |cRXP_LOOT_Starbreeze Village Relic|r
    >>|cRXP_WARN_It has a very low drop rate and can take a long time: a 5-player group helps|r
    .complete 8985,1 --Starbreeze Village Relic (x1)
    .mob Frostmaul Giant
    .mob Frostmaul Preserver
    .isOnQuest 8985
step
    #completewith next
    .subzone 2266 >>Travel to Tyr's Hand in |cRXP_WARN_Eastern Plaguelands|r
    .isOnQuest 8987
step
    #loop
    .goto Eastern Kingdoms,61.16,24.98,0
    .goto Eastern Kingdoms,61.16,24.98,60,0
    >>Kill the elite |cRXP_ENEMY_Scarlet Praetorians|r. Loot them for the |cRXP_LOOT_Brilliant Sword of Zealotry|r
    >>|cRXP_WARN_It has a very low drop rate and can take a long time: a 5-player group helps|r
    .complete 8987,1 --Brilliant Sword of Zealotry (x1)
    .mob Scarlet Praetorian
    .isOnQuest 8987
step
    #completewith next
    .goto Hillsbrad Foothills,19.67,76.92
    .subzone 896 >>Travel to Purgation Isle in |cRXP_WARN_Hillsbrad Foothills|r
    .isOnQuest 8988
step
    #loop
    .goto Hillsbrad Foothills,14.36,82.2,0
    .goto Hillsbrad Foothills,14.36,82.2,50,0
    .goto Hillsbrad Foothills,17.1,80.7,50,0
    .goto Hillsbrad Foothills,19.11,77.47,50,0
    .goto Hillsbrad Foothills,16.05,77.08,50,0
    >>Kill the elite undead ghosts on the island. Loot them for |cRXP_LOOT_Soul Ashes of the Banished|r
    >>|cRXP_WARN_It has a very low drop rate and can take a long time: a 5-player group helps|r
    .complete 8988,1 --Soul Ashes of the Banished (x1)
    .mob Cursed Paladin
    .mob Writhing Mage
    .mob Condemned Acolyte
    .mob Condemned Monk
    .mob Cursed Justicar
    .isOnQuest 8988
step
    #completewith next
    .subzone 254 >>Travel to |cRXP_WARN_Blackrock Mountain|r
step
    #label RightPiece
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Bodley::16033|r
    .use 22115 >>|cRXP_WARN_Use the|r |T133878:0|t[Extra-Dimensional Ghost Revealer] |cRXP_WARN_to reveal|r |cRXP_FRIENDLY_Bodley|r
    .turnin -8985 >>Turn in More Components of Importance
    .turnin -8986 >>Turn in More Components of Importance
    .turnin -8987 >>Turn in More Components of Importance
    .turnin -8988 >>Turn in More Components of Importance
    .acceptmultiple 8989,8990,8991,8992 >>Accept The Right Piece of Lord Valthalak's Amulet
    .target Bodley::16033
step
    #completewith next
    .goto Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Enter |cRXP_WARN_Blackrock Spire|r
    >>|cRXP_WARN_Make sure you have a group ready|r
    .isOnQuest 8989
step
    >>Kill |cRXP_ENEMY_Mor Grayhoof|r. Loot him for the |cRXP_LOOT_Right Piece of Lord Valthalak's Amulet|r
    .use 22049 >>|cRXP_WARN_Use the|r |T133881:0|t[Brazier of Beckoning] |cRXP_WARN_in|r |cRXP_ENEMY_War Master Voone's|r |cRXP_WARN_room to summon|r |cRXP_ENEMY_Mor Grayhoof|r
    .complete 8989,1 --Mor Grayhoof slain (x1)
    .collect 22046,1,8989,1,8 --Right Piece of Lord Valthalak's Amulet (x1)
    .mob Mor Grayhoof
    .isOnQuest 8989
step
    .use 22046 >>|cRXP_WARN_Use the|r |T133320:0|t[|cRXP_LOOT_Left Piece|r]|cRXP_WARN_,|r |T133318:0|t[|cRXP_LOOT_Right Piece|r] |cRXP_WARN_and|r |T133316:0|t[|cRXP_LOOT_Top Piece|r] |cRXP_WARN_to make|r |T133314:0|t[|cRXP_LOOT_Lord Valthalak's Amulet|r]
    >>|cRXP_WARN_Lost the Top Piece? Ask|r |cRXP_FRIENDLY_Bodley|r |cRXP_WARN_for another|r
    .complete 8989,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .isOnQuest 8989
step
    #completewith next
    .zone Feralas >>Travel to |cRXP_WARN_Feralas|r
    .subzoneskip 2557
    .isOnQuest 8990
step
    #completewith next
    .goto Kalimdor,43.84,67.41,20 >>Enter the |cRXP_WARN_eastern entrance of Dire Maul|r
    >>|cRXP_WARN_Make sure you have a group ready|r
    .isOnQuest 8990
step
    >>Kill |cRXP_ENEMY_Isalien|r. Loot her for the |cRXP_LOOT_Right Piece of Lord Valthalak's Amulet|r
    .use 22050 >>|cRXP_WARN_Use the|r |T133881:0|t[Brazier of Beckoning] |cRXP_WARN_in|r |cRXP_ENEMY_Alzzin the Wildshaper's|r |cRXP_WARN_room to summon|r |cRXP_ENEMY_Isalien|r
    .complete 8990,1 --Isalien slain (x1)
    .collect 22046,1,8990,1,8 --Right Piece of Lord Valthalak's Amulet (x1)
    .mob Isalien
    .isOnQuest 8990
step
    .use 22046 >>|cRXP_WARN_Use the|r |T133320:0|t[|cRXP_LOOT_Left Piece|r]|cRXP_WARN_,|r |T133318:0|t[|cRXP_LOOT_Right Piece|r] |cRXP_WARN_and|r |T133316:0|t[|cRXP_LOOT_Top Piece|r] |cRXP_WARN_to make|r |T133314:0|t[|cRXP_LOOT_Lord Valthalak's Amulet|r]
    >>|cRXP_WARN_Lost the Top Piece? Ask|r |cRXP_FRIENDLY_Bodley|r |cRXP_WARN_for another|r
    .complete 8990,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .isOnQuest 8990
step
    #completewith next
    .zone Eastern Plaguelands >>Travel to |cRXP_WARN_Eastern Plaguelands|r
    .subzoneskip 2017
    .isOnQuest 8991
step
    #completewith next
    .goto Eastern Kingdoms,55.06,17.47
    .subzone 2017 >>Enter |cRXP_WARN_Stratholme|r
    >>|cRXP_WARN_Make sure you have a group ready|r
    .isOnQuest 8991
step
    >>Kill |cRXP_ENEMY_Jarien|r and |cRXP_ENEMY_Sothos|r. Loot them for the |cRXP_LOOT_Right Piece of Lord Valthalak's Amulet|r
    .use 22051 >>|cRXP_WARN_Use the|r |T133881:0|t[Brazier of Beckoning] |cRXP_WARN_in|r |cRXP_ENEMY_Balnazzar's|r |cRXP_WARN_room to summon|r |cRXP_ENEMY_Jarien|r |cRXP_WARN_and|r |cRXP_ENEMY_Sothos|r
    .complete 8991,1 --Jarien slain (x1)
    .complete 8991,2 --Sothos slain (x1)
    .collect 22046,1,8991,1,8 --Right Piece of Lord Valthalak's Amulet (x1)
    .mob Balnazzar
    .mob Jarien
    .mob Sothos
    .isOnQuest 8991
step
    .use 22046 >>|cRXP_WARN_Use the|r |T133320:0|t[|cRXP_LOOT_Left Piece|r]|cRXP_WARN_,|r |T133318:0|t[|cRXP_LOOT_Right Piece|r] |cRXP_WARN_and|r |T133316:0|t[|cRXP_LOOT_Top Piece|r] |cRXP_WARN_to make|r |T133314:0|t[|cRXP_LOOT_Lord Valthalak's Amulet|r]
    >>|cRXP_WARN_Lost the Top Piece? Ask|r |cRXP_FRIENDLY_Bodley|r |cRXP_WARN_for another|r
    .complete 8991,3 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .isOnQuest 8991
step
    #completewith next
    .zone Western Plaguelands >>Travel to |cRXP_WARN_Western Plaguelands|r
    .subzoneskip 2057
    .isOnQuest 8992
step
    #completewith next
    .goto Eastern Kingdoms,52.75,26.41
    .subzone 2057 >>Enter |cRXP_WARN_Scholomance|r
    >>|cRXP_WARN_Make sure you have a group ready|r
    .isOnQuest 8992
step
    >>Kill |cRXP_ENEMY_Kormok|r. Loot him for the |cRXP_LOOT_Right Piece of Lord Valthalak's Amulet|r
    .use 22052 >>|cRXP_WARN_Use the|r |T133881:0|t[Brazier of Beckoning] |cRXP_WARN_in|r |cRXP_ENEMY_Ras Frostwhisper's|r |cRXP_WARN_room to summon|r |cRXP_ENEMY_Kormok|r
    .complete 8992,1 --Kormok slain (x1)
    .collect 22046,1,8992,1,8 --Right Piece of Lord Valthalak's Amulet (x1)
    .mob Kormok
    .isOnQuest 8992
step
    .use 22046 >>|cRXP_WARN_Use the|r |T133320:0|t[|cRXP_LOOT_Left Piece|r]|cRXP_WARN_,|r |T133318:0|t[|cRXP_LOOT_Right Piece|r] |cRXP_WARN_and|r |T133316:0|t[|cRXP_LOOT_Top Piece|r] |cRXP_WARN_to make|r |T133314:0|t[|cRXP_LOOT_Lord Valthalak's Amulet|r]
    >>|cRXP_WARN_Lost the Top Piece? Ask|r |cRXP_FRIENDLY_Bodley|r |cRXP_WARN_for another|r
    .complete 8992,2 --Lord Valthalak's Amulet (x1)
    .use 22047 --Top Piece of Lord Valthalak's Amulet
    .use 21984 --Left Piece of Lord Valthalak's Amulet
    .isOnQuest 8992
step
    #completewith next
    .subzone 254 >>Travel to |cRXP_WARN_Blackrock Mountain|r
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Bodley::16033|r
    .use 22115 >>|cRXP_WARN_Use the|r |T133878:0|t[Extra-Dimensional Ghost Revealer] |cRXP_WARN_to reveal|r |cRXP_FRIENDLY_Bodley|r
    .turnin -8989 >>Turn in The Right Piece of Lord Valthalak's Amulet
    .turnin -8990 >>Turn in The Right Piece of Lord Valthalak's Amulet
    .turnin -8991 >>Turn in The Right Piece of Lord Valthalak's Amulet
    .turnin -8992 >>Turn in The Right Piece of Lord Valthalak's Amulet
    .accept 8994 >>Accept Final Preparations
    >>|cRXP_WARN_He wants 40 Blackrock Bracers and a Flask of Supreme Power|r
    .target Bodley::16033
step
    #completewith next
    .goto Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Enter |cRXP_WARN_Blackrock Spire|r
    >>|cRXP_WARN_Lower or Upper: both have the orcs|r
step
    >>Kill the |cRXP_ENEMY_orcs|r in Blackrock Spire. Loot them for |cRXP_LOOT_Blackrock Bracers|r|Hcwp:22138:40|h|h
    >>|cRXP_WARN_Scarshield, Firebrand, Smolderthorn and Bloodaxe orcs all drop them: they are common|r
    .collect 22138,40,8994,1,8 --Blackrock Bracer (x40)
step
    >>|cRXP_WARN_Have your|r |T134821:0|t[|cRXP_LOOT_Flask of Supreme Power|r] |cRXP_WARN_ready|r|Hcwp:13512:1|h|h
    .collect 13512,1,8994,1,8 --Flask of Supreme Power (x1)
step
    #completewith next
    .subzone 254 >>Travel to |cRXP_WARN_Blackrock Mountain|r
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Bodley::16033|r
    .use 22115 >>|cRXP_WARN_Use the|r |T133878:0|t[Extra-Dimensional Ghost Revealer] |cRXP_WARN_to reveal|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8994 >>Turn in Final Preparations
    .accept 8995 >>Accept Mea Culpa, Lord Valthalak
    .target Bodley::16033
step
    #completewith next
    .goto Eastern Kingdoms,48.95,63.89
    .subzone 1583 >>Enter |cRXP_WARN_Upper Blackrock Spire|r
    >>|cRXP_WARN_Make sure you have a group ready|r
step
    .use 22056 >>|cRXP_WARN_Use the|r |T133881:0|t[Brazier of Beckoning] |cRXP_WARN_in|r |cRXP_ENEMY_The Beast's|r |cRXP_WARN_room to summon|r |cRXP_ENEMY_Lord Valthalak|r
    >>Kill |cRXP_ENEMY_Lord Valthalak|r. |cRXP_WARN_Then use|r |T133314:0|t[Lord Valthalak's Amulet] |cRXP_WARN_on his corpse|r
    .use 22048 --Lord Valthalak's Amulet
    .complete 8995,1 --Lord Valthalak slain (x1)
    .complete 8995,2 --Lord Valthalak's Amulet (x1)
    .mob The Beast
    .mob Lord Valthalak
step
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to the |cRXP_FRIENDLY_Spirit of Lord Valthalak::16073|r that appears
    .turnin 8995 >>Turn in Mea Culpa, Lord Valthalak
    .accept 8996 >>Accept Return to Bodley
    .target Spirit of Lord Valthalak::16073
step
    #completewith next
    .subzone 254 >>Travel to |cRXP_WARN_Blackrock Mountain|r
step
    .goto Eastern Kingdoms,48.90,63.93
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Bodley::16033|r
    .use 22115 >>|cRXP_WARN_Use the|r |T133878:0|t[Extra-Dimensional Ghost Revealer] |cRXP_WARN_to reveal|r |cRXP_FRIENDLY_Bodley|r
    .turnin 8996 >>Turn in Return to Bodley
    .accept 8998 >>Accept Back to the Beginning << Horde
    .accept 8997 >>Accept Back to the Beginning << Alliance
    >>|cRXP_WARN_The Brazier of Invocation is yours to keep|r
    .target Bodley::16033
step
    #completewith next
    .zone Orgrimmar >>Travel to |cRXP_WARN_Orgrimmar|r << Horde
    .zone Ironforge >>Travel to |cRXP_WARN_Ironforge|r << Alliance
step
    .goto Orgrimmar,34.93,38.04 << Horde
    .goto Ironforge,43.44,52.17 << Alliance
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Mokvar|r << Horde
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Deliana|r << Alliance
    .turnin 8998 >>Turn in Back to the Beginning << Horde
    .turnin 8997 >>Turn in Back to the Beginning << Alliance
    .accept 84203 >>Accept Saving the Best for Last << Horde Druid
    .accept 84204 >>Accept Saving the Best for Last << Horde Hunter
    .accept 84205 >>Accept Saving the Best for Last << Horde Mage
    .accept 97414 >>Accept Saving the Best for Last << Horde Paladin
    .accept 84206 >>Accept Saving the Best for Last << Horde Priest
    .accept 84207 >>Accept Saving the Best for Last << Horde Rogue
    .accept 84208 >>Accept Saving the Best for Last << Horde Shaman
    .accept 84209 >>Accept Saving the Best for Last << Horde Warlock
    .accept 84210 >>Accept Saving the Best for Last << Horde Warrior
    .accept 84195 >>Accept Saving the Best for Last << Alliance Druid
    .accept 84196 >>Accept Saving the Best for Last << Alliance Hunter
    .accept 84197 >>Accept Saving the Best for Last << Alliance Mage
    .accept 84198 >>Accept Saving the Best for Last << Alliance Paladin
    .accept 84199 >>Accept Saving the Best for Last << Alliance Priest
    .accept 84200 >>Accept Saving the Best for Last << Alliance Rogue
    .accept 97450 >>Accept Saving the Best for Last << Alliance Shaman
    .accept 84201 >>Accept Saving the Best for Last << Alliance Warlock
    .accept 84202 >>Accept Saving the Best for Last << Alliance Warrior
    .target Mokvar << Horde
    .target Deliana << Alliance
step
    .goto Orgrimmar,34.93,38.04 << Horde
    .goto Ironforge,43.44,52.17 << Alliance
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Mokvar|r << Horde
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Deliana|r << Alliance
    >>|cRXP_WARN_Bring your Tier 0 helm and chest (in your bags, not the bank)|r
    .turnin 84203 >>Turn in Saving the Best for Last << Horde Druid
    .turnin 84204 >>Turn in Saving the Best for Last << Horde Hunter
    .turnin 84205 >>Turn in Saving the Best for Last << Horde Mage
    .turnin 97414 >>Turn in Saving the Best for Last << Horde Paladin
    .turnin 84206 >>Turn in Saving the Best for Last << Horde Priest
    .turnin 84207 >>Turn in Saving the Best for Last << Horde Rogue
    .turnin 84208 >>Turn in Saving the Best for Last << Horde Shaman
    .turnin 84209 >>Turn in Saving the Best for Last << Horde Warlock
    .turnin 84210 >>Turn in Saving the Best for Last << Horde Warrior
    .turnin 84195 >>Turn in Saving the Best for Last << Alliance Druid
    .turnin 84196 >>Turn in Saving the Best for Last << Alliance Hunter
    .turnin 84197 >>Turn in Saving the Best for Last << Alliance Mage
    .turnin 84198 >>Turn in Saving the Best for Last << Alliance Paladin
    .turnin 84199 >>Turn in Saving the Best for Last << Alliance Priest
    .turnin 84200 >>Turn in Saving the Best for Last << Alliance Rogue
    .turnin 97450 >>Turn in Saving the Best for Last << Alliance Shaman
    .turnin 84201 >>Turn in Saving the Best for Last << Alliance Warlock
    .turnin 84202 >>Turn in Saving the Best for Last << Alliance Warrior
    *|cRXP_WARN_Pick the reward for your specialization|r: the same one as before
    *Feline (Feral DPS): Cap, Tunic << Druid
    *Astral (Balance): Cowl, Vest << Druid
    *Guardian (Feral tank): Faceguard, Armor << Druid
    *Mender (Restoration): Headdress, Embrace << Druid
    *Your class has one version of these pieces: take the reward << Hunter
    *Your class has one version of these pieces: take the reward << Mage
    *Merciful (Holy): Crown, Embrace << Paladin
    *Radiant (Retribution): Greathelm, Breastplate << Paladin
    *Divine Will (Protection): Faceguard, Chestguards << Paladin
    *Dawn (Healer): Crown, Robe << Priest
    *Twilight (Shadow): Cowl, Gown << Priest
    *Your class has one version of these pieces: take the reward << Rogue
    *Relief's (Restoration): Crown, Tunic << Shaman
    *Eruption's (Elemental): Coif, Vest << Shaman
    *Impact's (Enhancement): Face, Chain << Shaman
    *Your class has one version of these pieces: take the reward << Warlock
    *Immoveable (Protection): Faceguard, Chestguard << Warrior
    *Unstoppable (Melee DPS): Crown, Breastplate << Warrior
    .target Mokvar << Horde
    .target Deliana << Alliance
step
    +|cRXP_WARN_Tier 0.5 is complete|r
    *The set is done. Turning in the last quest also completes the Legacy challenge "Lord Valthalak Laid to Rest"
]])
