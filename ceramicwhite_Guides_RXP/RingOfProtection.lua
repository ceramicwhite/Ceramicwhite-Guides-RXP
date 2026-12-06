-- Ring of Protection: the Darrowshire chain, from Little Pamela (5142) to Hidden Treasures (5942), for RestedXP Guides
-- on WoW Forever. Hidden Treasures gives all three of its items: Ring of Protection, Archlight Talisman, Magebane Scion.
-- Quests, givers, enders, objectives and places checked against the Forever reference data (Polestar's data/forever).
-- Eastern Plaguelands coordinates are in the Forever client's own map frame, which differs from Classic's: Classic
-- coordinates (RestedXP's own Boosted guides, Wowhead's older comments) point to the wrong spots there on Forever.
-- Western Plaguelands and Hillsbrad use the same frame in both.
-- Inside the guide text, never write two dashes or two "<" in a row: RestedXP reads them as a comment and a filter.
if not RXPGuides or not RXPGuides.RegisterGuide then return end

RXPGuides.RegisterGuide([[
#forever
#version 1
#group ceramicwhite's Guides
#subgroup Plaguelands
#name 55-60 Ring of Protection

step << Alliance
    #completewith next
    .goto Western Plaguelands,42.92,85.06,30,0
    .fly Chillwind Camp >>Fly to Chillwind Camp in the Western Plaguelands, then ride north-east up the road to Sorrow Hill
step << Horde
    #completewith next
    .goto Hillsbrad Foothills,60.14,18.62,30,0
    .fly Tarren Mill >>Fly to Tarren Mill, then ride north up the road into the Western Plaguelands to Sorrow Hill
step
    .isNotOnQuest 5601,5149
    .isQuestAvailable 5149
    .goto Western Plaguelands,49.17,78.57
    >>Talk to |cRXP_FRIENDLY_Marlene Redpath|r, upstairs in her farmhouse on Sorrow Hill. Every quest of this chain needs level 50, and The Battle of Darrowshire needs 55
    .accept 5142 >>Accept Little Pamela
    .target Marlene Redpath
step
    #completewith next
    .zoneskip Eastern Plaguelands
    .zone Eastern Plaguelands >>Ride east along the road into the |cRXP_WARN_Eastern Plaguelands|r
step
    .goto Eastern Plaguelands,31.15,77.98
    >>The ruins of Darrowshire lie south of the road, in the zone's south-west. Talk to |cRXP_FRIENDLY_Pamela Redpath|r, the little ghost girl playing by a ruined house on the west side of town
    .turnin -5142 >>Turn in Little Pamela
    .turnin -5601 >>Turn in Sister Pamela
    .accept 5149 >>Accept Pamela's Doll
    .target Pamela Redpath
step
    #completewith next
    .goto Eastern Plaguelands,32.80,79.45,15,0
    .goto Eastern Plaguelands,33.95,79.75,15,0
    .goto Eastern Plaguelands,34.00,77.27
    >>Pick up the |cRXP_LOOT_head|r and the |cRXP_LOOT_left and right sides|r of Pamela's doll in the ruined houses around her: each piece lies at one of two spots. A |cRXP_ENEMY_Ghost of the Past|r (55) rises as you near each piece, and it sees through stealth
    .collect 12886,1
    .collect 12887,1
    .collect 12888,1
    .mob Ghost of the Past
step
    >>Use any piece of the doll to put it together: the quest only counts the whole doll
    .use 12886
    .complete 5149,1
step
    .goto Eastern Plaguelands,31.15,77.98
    >>Back to |cRXP_FRIENDLY_Pamela Redpath|r
    .turnin 5149 >>Turn in Pamela's Doll
    .accept 5152 >>Accept Auntie Marlene
    .accept 5241 >>Accept Uncle Carlin
    .target Pamela Redpath
step
    .goto Western Plaguelands,49.17,78.57
    >>Ride back west along the road to |cRXP_FRIENDLY_Marlene Redpath|r, upstairs in her farmhouse on Sorrow Hill
    .turnin 5152 >>Turn in Auntie Marlene
    .accept 5153 >>Accept A Strange Historian
    .target Marlene Redpath
step
    .goto Western Plaguelands,49.70,76.76
    >>Loot |cRXP_LOOT_Joseph's Wedding Ring|r from |cRXP_PICK_Joseph Redpath's Monument|r, in the graveyard just north of the farmhouse: a white headstone, lighter than the others, and not one of the fresh graves beside the house
    .complete 5153,1
step
    .goto Western Plaguelands,39.46,66.76
    >>Ride north-west into Andorhal: |cRXP_FRIENDLY_Chromie|r waits upstairs in the ruined inn on the west side of town. |cRXP_WARN_Skeletal Warlords and Flesh Golems (56-57) are elites that walk the streets: let them pass|r
    .turnin 5153 >>Turn in A Strange Historian
    .accept 5154 >>Accept The Annals of Darrowshire
    .target Chromie
step
    .goto Western Plaguelands,43.37,69.51
    >>Open the |cRXP_PICK_Musty Tomes|r in Andorhal's town hall until you find the |cRXP_LOOT_Annals of Darrowshire|r. The real book's pages are one even shade; trapped ones, light below and dark above, call out guards. If every book in the room is trapped, open them and loot their Ruined Tome so new ones appear: the real one can take many tries to show up
    .complete 5154,1
step
    .goto Western Plaguelands,39.46,66.76
    >>Back to |cRXP_FRIENDLY_Chromie|r, upstairs in the inn
    .turnin 5154 >>Turn in The Annals of Darrowshire
    .accept 5210 >>Accept Brother Carlin
    .target Chromie
step << Alliance
    #completewith next
    .goto Western Plaguelands,42.92,85.06,30,0
    .fly Light's Hope Chapel >>Ride south to Chillwind Camp and fly to Light's Hope Chapel. Without that flight path, ride east along the road across the whole Eastern Plaguelands, to the Argent Dawn's chapel in the far east
step << Horde
    #completewith next
    .goto Hillsbrad Foothills,60.14,18.62,30,0
    .fly Light's Hope Chapel >>Ride south to Tarren Mill and fly to Light's Hope Chapel. Without that flight path, ride east along the road across the whole Eastern Plaguelands, to the Argent Dawn's chapel in the far east
step
    #completewith next
    .goto Eastern Plaguelands,71.81,49.60 << Alliance
    .goto Eastern Plaguelands,70.53,47.55 << Horde
    .fp Light's Hope Chapel >>Get the Light's Hope Chapel flight path: this chain comes back here twice
    .target Khaelyn Steelwing << Alliance
    .target Georgia << Horde
step
    .goto Eastern Plaguelands,71.70,50.04
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r, in front of a small tent near the flight master
    .turnin -5241 >>Turn in Uncle Carlin
    .turnin 5210 >>Turn in Brother Carlin
    .accept 5181 >>Accept Villains of Darrowshire
    .accept 5168 >>Accept Heroes of Darrowshire
    .target Carlin Redpath
step
    .goto Eastern Plaguelands,46.86,55.43
    >>Ride west to the Infectis Scar, the long canyon in the middle of the zone. The |cRXP_LOOT_Shattered Sword of Marduk|r lies on its floor among ghosts that fight each other and leave you be: you can drop in onto it from the rim
    .complete 5181,2
step
    .goto Eastern Plaguelands,44.34,41.18
    >>North to Blackwood Lake: |cRXP_LOOT_Horgus' Skull|r lies on the lake bed in the middle, among more fighting ghosts. Swim down and look straight down on the ghosts to click it, or you keep selecting them instead
    .complete 5181,1
step
    .goto Western Plaguelands,63.79,57.19
    >>West into the Western Plaguelands, to Gahrron's Withering: |cRXP_LOOT_Redpath's Shield|r glows outside the barn, by its east side, among |cRXP_ENEMY_Haunting Visions|r (57-58)
    .complete 5168,2
    .mob Haunting Vision
step
    .goto Western Plaguelands,42.52,18.99
    >>North-west to Hearthglen with a group: |cRXP_LOOT_Davil's Libram|r glows in the town hall, in its largest room at the back. |cRXP_WARN_Scarlet Paladins and Scarlet Priests (55-57) guard it, all elite, and a Scarlet High Clerist (63, elite) stands right by the book|r
    .complete 5168,1
    .mob Scarlet Paladin
    .mob Scarlet Priest
step << Alliance
    #completewith next
    .goto Western Plaguelands,42.92,85.06,30,0
    .fly Light's Hope Chapel >>Ride south to Chillwind Camp and fly to Light's Hope Chapel, or ride east across the Eastern Plaguelands
step << Horde
    #completewith next
    .fly Light's Hope Chapel >>Fly to Light's Hope Chapel from Tarren Mill or the Undercity, or ride east across the Eastern Plaguelands
step
    .goto Eastern Plaguelands,71.70,50.04
    >>Back to |cRXP_FRIENDLY_Carlin Redpath|r. He offers Marauders of Darrowshire once both Villains and Heroes are handed in
    .turnin 5181 >>Turn in Villains of Darrowshire
    .turnin 5168 >>Turn in Heroes of Darrowshire
    .accept 5206 >>Accept Marauders of Darrowshire
    .target Carlin Redpath
step
    .goto Eastern Plaguelands,67.20,41.96,30,0
    .goto Eastern Plaguelands,71.04,35.34,30,0
    .goto Eastern Plaguelands,72.82,30.34,30,0
    .goto Eastern Plaguelands,76.68,35.95
    >>North and north-west of the chapel, in the Noxious Glade, kill |cRXP_ENEMY_Scourge Champions|r (59-60): each one drops a |cRXP_LOOT_Fetid Skull|r. Use the |cRXP_LOOT_Mystic Crystal|r Carlin gave you on each skull: it becomes a |cRXP_LOOT_Resonating Skull|r or Bone Dust, so plan on more than five Champions. They share their spawn spots with Dread Weavers, Death Singers and Diseased Flayers: kill those too so more Champions appear. |cRXP_WARN_Keep the crystal: Carlin takes it back with the skulls|r
    .use 13156
    .complete 5206,1
    .mob Scourge Champion
step
    .goto Eastern Plaguelands,71.70,50.04
    >>Back to |cRXP_FRIENDLY_Carlin Redpath|r. He hands you the Bundle of Relics for Chromie
    .turnin 5206 >>Turn in Marauders of Darrowshire
    .accept 5941 >>Accept Return to Chromie
    .target Carlin Redpath
step << Alliance
    #completewith next
    .fly Chillwind Camp >>Fly to Chillwind Camp, then ride north up the road to Andorhal
step << Horde
    #completewith next
    .fly Tarren Mill >>Fly to Tarren Mill, then ride north up the road through Sorrow Hill to Andorhal
step
    .goto Western Plaguelands,39.46,66.76
    >>Talk to |cRXP_FRIENDLY_Chromie|r, upstairs in Andorhal's inn. She gives you the |cRXP_LOOT_Relic Bundle|r for the battle
    .turnin 5941 >>Turn in Return to Chromie
    .accept 5721 >>Accept The Battle of Darrowshire
    .target Chromie
step
    #completewith next
    .goto Eastern Plaguelands,33.62,78.46
    >>|cRXP_WARN_Form a raid before you go: about ten level 60s is comfortable, with healers and area damage|r. Then ride to Darrowshire's town square, east of Pamela's house
step
    #completewith next
    .goto Eastern Plaguelands,33.62,78.46
    >>Use the |cRXP_LOOT_Relic Bundle|r in Darrowshire's town square to start the battle. |cRXP_WARN_Whoever places it should stay by it to the end: groups whose placer wandered off saw the event stall|r. First keep |cRXP_FRIENDLY_Davil Lightfire|r alive until |cRXP_ENEMY_Horgus the Ravager|r is dead. Then keep |cRXP_FRIENDLY_Captain Redpath|r alive until |cRXP_ENEMY_Redpath the Corrupted|r appears, and kill him. You can't heal either ghost: take their attackers off them, and mark Captain Redpath, as he charges about and is hard to spot. |cRXP_WARN_Bloodletters (57-58, elite) stack bleeds|r. The graveyard is right at the square: if you die, release and run back. If the event fails, abandon the quest and take it again from Chromie
    .use 15209
    .mob Horgus the Ravager
    .mob Redpath the Corrupted
    .target Captain Redpath
    .target Davil Lightfire
step
    .goto Eastern Plaguelands,33.62,78.46
    >>Talk to the spirit of |cRXP_FRIENDLY_Joseph Redpath|r when he appears in the town square. If his talk doesn't count for you in a raid, leave the raid and talk to him again
    .complete 5721,1
    .target Joseph Redpath
step
    .goto Eastern Plaguelands,31.15,77.98
    >>Talk to |cRXP_FRIENDLY_Pamela Redpath|r at her home. She gives you |cRXP_LOOT_Joseph's Key|r
    .turnin 5721 >>Turn in The Battle of Darrowshire
    .accept 5942 >>Accept Hidden Treasures
    .target Pamela Redpath
step
    .goto Eastern Plaguelands,30.92,77.78
    >>Open |cRXP_PICK_Joseph's Chest|r, a small chest against the outside back wall of Pamela's house, by the old fireplace. You get all three: |cRXP_LOOT_Ring of Protection|r, Archlight Talisman and Magebane Scion. Stay a minute afterwards: Joseph walks home to Pamela
    .turnin 5942 >>Turn in Hidden Treasures
]])
