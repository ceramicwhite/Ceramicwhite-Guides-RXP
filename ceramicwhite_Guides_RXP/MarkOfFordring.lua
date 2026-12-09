-- Mark of Fordring: the Fordring chain, from Tirion Fordring's three hunts (Demon Dogs, Blood Tinged Skies, Carrion
-- Grubbage) to In Dreams (5944), for RestedXP Guides on WoW Forever. In Dreams offers five rewards: Mark of Fordring,
-- Ornate Adamantium Breastplate, Shimmering Platinum Warhammer, Shroud of the Exile and Fordring's Seal. The guide leaves
-- that hand-in to you (".turnin 5944,0,1" turns auto turn-in off) and tells you to pick the Mark of Fordring (item 15411).
-- Quests, givers, enders, objectives, item ids and places checked against the Forever reference data (Polestar's
-- data/forever) and against Wowhead Forever's pages for the item, the quests of the chain, Tirion and Taelan, and the
-- Scarlet Illusion spell (17961), with every comment on them read. What the comments changed:
--  * Redemption (5742) needs all three hunts handed in. The reference data lists only Demon Dogs; Wowhead Forever's
--    "Requires" box and the top comments name all three.
--  * Carrion Devourers in the north drop the Slabs of Carrion Worm Meat much faster than the grubs next to Tirion
--    (Wowhead comments, 2019 and 2026), so the meat is hunted with the Frenzied Plaguehounds.
--  * Only plain Plaguebats count for Blood Tinged Skies; the Taelan's Hammer mound is the one beside the gravestone
--    (a 2026 comment gives 23.8, 74.5, which matches Mercutio Filthgorger's spawn); everyone who wants the hammer needs the
--    quest; the Symbol of Lost Honor can't be picked up in a raid group.
--  * The Scarlet Illusion breaks when you mine, gather, loot, lockpick, use a quest object, feign death or are dispelled,
--    and keeps through fighting, mounting and stealth. Taelan takes 15 to 30 minutes to come back after someone else's
--    escort, both factions compete for him, and the layer system can pull you out mid-escort (2026 comments).
--  * The gate patrol of four elites outside Hearthglen kills Taelan unless you drop the illusion and help; at the tower
--    he is meant to die, and you must not release if you die there. Players also report In Dreams giving one reward
--    without a choice; Blizzard has said the quest can fail in several ways (Wowhead, 7 December 2026).
-- Eastern Plaguelands coordinates are in the Forever client's own map frame, which differs from Classic's: Classic
-- coordinates (RestedXP's own Boosted guides, Wowhead's older comments such as "7, 43" for Tirion) point to the wrong
-- spots there on Forever. Western Plaguelands uses the same frame in both.
-- Not confirmed in the game client: the exact words of Tirion's dialogue, and where in Stratholme's Scarlet half the
-- painting hangs (the reference data has no coordinates inside instances; the position comes from the comments: Archivist
-- Galford's room, across from Balnazzar's, on the right-hand wall).
-- Inside the guide text, never write two dashes or two "<" in a row: RestedXP reads them as a comment and a filter.
if not RXPGuides or not RXPGuides.RegisterGuide then return end

RXPGuides.RegisterGuide([[
#forever
#version 1
#group ceramicwhite's Guides
#subgroup Plaguelands
#name 56-60 Mark of Fordring

step << Alliance
    #completewith next
    .goto Western Plaguelands,42.92,85.06,30,0
    .fly Chillwind Camp >>Fly to Chillwind Camp in the Western Plaguelands, then ride east along the road into the Eastern Plaguelands
step << Horde
    #completewith next
    .goto Hillsbrad Foothills,60.14,18.62,30,0
    .fly Tarren Mill >>Fly to Tarren Mill, ride north up the road into the Western Plaguelands, then east along the road into the Eastern Plaguelands
step
    #completewith next
    .zoneskip Eastern Plaguelands
    .zone Eastern Plaguelands >>Ride east along the road into the |cRXP_WARN_Eastern Plaguelands|r
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Ride north along the west edge of the zone, on the river bank between the two Plaguelands, to |cRXP_FRIENDLY_Tirion Fordring|r's small farmhouse. |cRXP_WARN_Don't take the Terrorweb Tunnel: it is full of spiders (53-58) and an elite|r. Every quest of this chain needs level 52, and the hunts are for levels 56 and up
    .accept 5542 >>Accept Demon Dogs
    .accept 5543 >>Accept Blood Tinged Skies
    .accept 5544 >>Accept Carrion Grubbage
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,26.39,33.96,20,0
    .goto Eastern Plaguelands,26.34,29.41,20,0
    .goto Eastern Plaguelands,18.91,28.03,20,0
    .goto Eastern Plaguelands,16.72,20.39,20,0
    .goto Eastern Plaguelands,16.32,16.68
    >>Ride east and north-east into the hills north of Tirion's farmhouse. Kill |cRXP_ENEMY_Frenzied Plaguehounds|r (57) for Demon Dogs: they hit hard, so pull one at a time. |cRXP_ENEMY_Carrion Devourers|r (56) in the same hills drop the |cRXP_LOOT_Slabs of Carrion Worm Meat|r far faster than the grubs by Tirion, sometimes two at a time: hunt them until you have 15. |cRXP_WARN_Slabs in your bank don't count|r. |cRXP_WARN_A Nerubian Overseer (60, elite) walks Terrordale to the north-west, and an old comment warns of an elite Carrion Grub (61) among the devourers: leave both alone|r
    .complete 5542,3
    .complete 5544,1
    .mob Frenzied Plaguehound
    .mob Carrion Devourer
step
    .goto Eastern Plaguelands,40.07,52.69,20,0
    .goto Eastern Plaguelands,42.74,46.68,20,0
    .goto Eastern Plaguelands,45.43,52.19,20,0
    .goto Eastern Plaguelands,47.25,48.12
    >>Ride east to the middle of the zone, onto the plain north of the Infectis Scar, and kill |cRXP_ENEMY_Plaguehounds|r (55): five for Demon Dogs. They are the full-grown hounds, bigger than the runts
    .complete 5542,2
    .mob Plaguehound
step
    .goto Eastern Plaguelands,19.38,68.21,20,0
    .goto Eastern Plaguelands,13.48,67.43,20,0
    .goto Eastern Plaguelands,11.27,63.90,20,0
    .goto Eastern Plaguelands,15.23,59.75,20,0
    .goto Eastern Plaguelands,20.13,56.23,20,0
    .goto Eastern Plaguelands,17.98,52.10,20,0
    .goto Eastern Plaguelands,12.67,53.54,20,0
    .goto Eastern Plaguelands,8.05,48.79,20,0
    .goto Eastern Plaguelands,6.33,41.90
    >>Ride back west and work north along the river toward Tirion's farmhouse. Kill |cRXP_ENEMY_Plaguehound Runts|r (53), twenty for Demon Dogs, and |cRXP_ENEMY_Plaguebats|r (53), thirty for Blood Tinged Skies. |cRXP_WARN_Only plain Plaguebats count: Noxious and Gargantuan Plaguebats don't, and the Gargantuan ones (60) are dangerous|r. Bats fear you with a screech: pull one at a time, so a fear doesn't run you into more of them
    .complete 5542,1
    .complete 5543,1
    .mob Plaguehound Runt
    .mob Plaguebat
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Back to |cRXP_FRIENDLY_Tirion Fordring|r. |cRXP_WARN_Redemption starts only once all three hunts are handed in: Demon Dogs alone isn't enough|r
    .turnin 5542 >>Turn in Demon Dogs
    .turnin 5543 >>Turn in Blood Tinged Skies
    .turnin 5544 >>Turn in Carrion Grubbage
    .accept 5742 >>Accept Redemption
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r again and listen to his story: choose the line that says you are ready to hear his tale. He no longer asks you to sit
    .complete 5742,1
    .turnin 5742 >>Turn in Redemption
    .accept 5781 >>Accept Of Forgotten Memories
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,23.85,74.22
    >>Ride south along the river to the |cRXP_WARN_Undercroft|r, the fenced graveyard in the south-west of the zone. |cRXP_WARN_Group up if you can: everyone who wants the hammer needs this quest in the log|r. Click the |cRXP_PICK_dirt mound|r beside the gravestone, south-east of the crypt building: not the mound behind the cart. |cRXP_ENEMY_Mercutio Filthgorger|r (57) and three grave robbers (about 5000 health each) walk in from about 30 yards away. Kill Mercutio first and loot |cRXP_LOOT_Taelan's Hammer|r at once: his body can vanish if you wander off, so stay by the mound until the hammer is in your bags. There is a gap in the fence by the grave: jump through it so the robbers have to run round, and kite Mercutio from there
    .complete 5781,1
    .mob Mercutio Filthgorger
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Ride back north to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5781 >>Turn in Of Forgotten Memories
    .accept 5845 >>Accept Of Lost Honor
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,62.60,26.80
    >>Ride east across the north of the zone to |cRXP_WARN_Northdale|r, the ruined hamlet in the north-east. The |cRXP_LOOT_Symbol of Lost Honor|r is a banner lying flat on the mud at the bottom of the small lake there, beside a crate. A |cRXP_ENEMY_Plague Monstrosity|r (57) guards the lake: kill it first. |cRXP_WARN_Leave any raid group (a party is fine): you can't pick the banner up in a raid|r. If the cursor doesn't change over it, look straight down at the lake bed
    .complete 5845,1
    .mob Plague Monstrosity
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Ride back west to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5845 >>Turn in Of Lost Honor
    .accept 5846 >>Accept Of Love and Family
    .target Tirion Fordring
step
    #completewith next
    .goto Western Plaguelands,69.70,73.20,40,0
    >>Ride south to |cRXP_WARN_Caer Darrow|r, the ruined island in the south of the Western Plaguelands where Scholomance stands, and cross the bridge onto it
step
    .goto Western Plaguelands,65.77,75.37
    >>Take the road to the left (west) after the bridge, to the houses by the pier. |cRXP_FRIENDLY_Artist Renfray|r, a ghost, waits in the first house with a roof. Players report no mobs on the way, and you don't need the Spectral Essence
    .turnin 5846 >>Turn in Of Love and Family
    .accept 5848 >>Accept Of Love and Family
    .target Artist Renfray
step
    #completewith next
    .goto Eastern Plaguelands,26.50,10.40,30,0
    >>|cRXP_WARN_Gather a group of five|r (a party, not a raid: you can't loot the painting in a raid) and ride to |cRXP_WARN_Stratholme|r, at the north end of the Eastern Plaguelands. Its main gate leads to the Scarlet half and needs no key. The dungeon is for levels 58 to 60
step
    >>Fight through the Scarlet half to the Scarlet Bastion and |cRXP_ENEMY_Archivist Galford|r's room, directly across from Balnazzar's. Kill Galford and his guards, then click the |cRXP_PICK_painting of the twin moons|r on the room's right-hand wall to chip away to |cRXP_LOOT_Of Love and Family|r. Players report that each group member with the quest can take one
    .complete 5848,1
    .mob Archivist Galford
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Leave Stratholme and ride back west to |cRXP_FRIENDLY_Tirion Fordring|r. He gives you |cRXP_LOOT_Tirion's Gift|r for Myranda
    .turnin 5848 >>Turn in Of Love and Family
    .accept 5861 >>Accept Find Myranda
    .target Tirion Fordring
step
    #completewith next
    .goto Western Plaguelands,50.79,77.85,40,0
    >>Ride south along the river into the Western Plaguelands, to |cRXP_WARN_Sorrow Hill|r
step
    .goto Western Plaguelands,50.79,77.85
    >>Talk to |cRXP_FRIENDLY_Myranda the Hag|r, a gnome standing on a stump where the four paths cross in the middle of Sorrow Hill, at the start of the path to Uther's Tomb
    .turnin 5861 >>Turn in Find Myranda
    .accept 5862 >>Accept Scarlet Subterfuge
    .target Myranda the Hag
step
    >>|cRXP_WARN_Read this before you take the illusion. The escort is a solo job:|r only the first player of a group to accept it can run it, and joining a party mid-escort fails the quest. Players of both factions compete for Taelan. If he is gone from his room, someone else is mid-escort and he takes 15 to 30 minutes to come back: players report that logging out pauses the illusion's timer, and that switching layers helped them find him free. The game also pulls you out of the escort when the layer system refreshes: if it warns that the world refreshes within ten minutes, wait for that first
step
    >>|cRXP_WARN_The Scarlet Illusion is a Magic buff that lasts about 30 minutes|r (Wowhead lists one hour; plan for 30). It survives fighting, mounting, stealth and druid forms. It |cRXP_WARN_breaks|r when you mine, pick herbs, skin, loot a chest, pick a lock or open a gate, click a quest object, use Feign Death, or get dispelled. Hearthglen's rich veins and the chest in Taelan's room are traps: don't touch them
step
    .goto Western Plaguelands,50.79,77.85
    >>Talk to |cRXP_FRIENDLY_Myranda the Hag|r again and ask her for the |cRXP_LOOT_Scarlet Illusion|r
    .aura 17961
    .target Myranda the Hag
step
    .goto Western Plaguelands,42.02,14.79
    >>Ride north to |cRXP_WARN_Hearthglen|r (about three minutes). Go upstairs in |cRXP_WARN_Mardenholde Keep|r, the big building at the back of the town. The Scarlet guards leave you alone while you keep the illusion. |cRXP_FRIENDLY_Highlord Taelan Fordring|r (63, elite) stands upstairs among four elite guards
    .turnin 5862 >>Turn in Scarlet Subterfuge
    .target Highlord Taelan Fordring
step
    .goto Western Plaguelands,42.02,14.79
    >>|cRXP_WARN_Accepting starts the escort at once|r: Taelan kills the four guards in his room first, which takes about two minutes
    .accept 5944 >>Accept In Dreams
    .target Highlord Taelan Fordring
step
    #completewith next
    .goto Western Plaguelands,42.02,14.79,30,0
    >>Follow Taelan out of the keep and through Hearthglen, a little behind him, and let him fight. |cRXP_WARN_Keep the illusion on when he tells you to drop it|r. Kill the mini-boss in the courtyard fast if you can: its knockback throws Taelan into other packs. |cRXP_WARN_At the gates a patrol of four Crimson elites (60) kills him unless you help|r: then drop the illusion and attack whatever he is fighting, with single-target abilities only, lowest health first. You can mount when he does, and stay close
step
    .goto Western Plaguelands,53.86,24.32
    >>At the |cRXP_WARN_tower east of Hearthglen|r, |cRXP_ENEMY_Grand Inquisitor Isillien|r (63, elite) and his elites kill Taelan: that is meant to happen. Stand off to the side, near the tower. |cRXP_WARN_If you die, don't release your spirit|r: wait for |cRXP_FRIENDLY_Lord Tirion Fordring|r to ride in and kill them all, and the quest completes even while you are dead. Isillien mind controls and Tirion cleaves, so keep clear of both
    .complete 5944,1
    .mob Grand Inquisitor Isillien
step
    .goto Western Plaguelands,53.95,24.45
    >>Talk to |cRXP_FRIENDLY_Lord Tirion Fordring|r once the fight is over; he stays a good while. Choose the |cRXP_LOOT_Mark of Fordring|r: the neck piece with 26 attack power and 1 percent critical strike. |cRXP_WARN_The hand-in is left to you. Look at the reward window before you click Complete Quest: it must offer five items. Players report being given one reward with no choice (Shroud of the Exile or Fordring's Seal): if you see fewer than five, stop and send a ticket first|r
    .turnin 5944,0,1 >>Turn in In Dreams
    .target Lord Tirion Fordring
]])
