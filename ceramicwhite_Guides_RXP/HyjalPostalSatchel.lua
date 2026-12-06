-- Hyjal Postal Satchel: the Horde route to the 18-slot bag, for RestedXP Guides on WoW Forever.
-- The chain is Mending Communications (93197, Sebelia on the Summit of Eternity to Innkeeper Vizzie in Everlook),
-- Unfrozen Deliveries (93406, Vizzie: 4 Missing Mail from Ice Thistle Yetis) and Top of the Post (93269, Vizzie back to
-- Sebelia). Top of the Post gives BOTH the Hyjal Postal Satchel and the Hyjal Postal Clasp (no choice).
-- Quest givers, enders, the chain order, the Missing Mail objective and the NPC ids (name::id) were checked against
-- Forever's quest and NPC data (Polestar's data/forever); the level (56), the provided Parcels of Mail, the rewards and the
-- yeti hunting grounds against Wowhead Forever and its comments; the ride into Mount Hyjal and the flight paths against
-- Polestar's Mount Hyjal guide and RestedXP's own Forever flight data. The flight-path routing (version 3) was checked
-- offline against RestedXP's source code; it has not been confirmed in the game client yet.
-- Mount Hyjal has no zone name in RestedXP's Forever map table, so its coordinates use the map id 2482.
--
-- How the route follows the flight paths you know:
--  * RestedXP records every flight path in the flight map you open, and ".fp" steps complete by themselves once the
--    path is known. The ride into Mount Hyjal is a "completewith" step tied to the Tainted Foothills ".fp" step, so it
--    vanishes as soon as that path is known. The first fly step asks for the Summit of Eternity (it picks that node by
--    itself when you know it); the Everlook fly line has no node name on purpose, so two ".fly" lines never fight over
--    the same flight map.
--  * Notes are "+" steps (tick them off once read) with "*" bullets, as in RestedXP's own guides.
--  * ".macro" puts a clickable /way button in RestedXP's item bar for the spots named in the notes.
-- Inside the guide text, never write two dashes or two "<" in a row: RestedXP reads them as a comment and a filter.
if not RXPGuides or not RXPGuides.RegisterGuide then return end

RXPGuides.RegisterGuide([[
#forever
<< Horde
#version 3
#group ceramicwhite's Guides
#subgroup Mount Hyjal
#name 56-58 Hyjal Postal Satchel

step
    .isQuestAvailable 93197
    .isNotOnQuest 93197,93406,93269
    .xp 56 >>Reach level |cRXP_WARN_56|r
    *|cRXP_WARN_All three quests of this chain need level 56|r
    *The road into Mount Hyjal runs through elite demons: do not go earlier
step
    #completewith SebeliaAccept
    .isQuestAvailable 93197
    .isNotOnQuest 93197,93406,93269
    .zoneskip 2482
    .fly Summit of Eternity >>Fly to |cRXP_FRIENDLY_Summit of Eternity|r in Mount Hyjal
    *|cRXP_WARN_Only if you know this flight path|r: it takes you straight to |cRXP_FRIENDLY_Sebelia::243815|r
    *Know only Tainted Foothills? Fly there instead, then climb to the Summit of Eternity
    *Open a flight map once, so the guide learns which flight paths you know
step
    #completewith FoothillsFP
    .isQuestAvailable 93197
    .isNotOnQuest 93197,93406,93269
    .zoneskip Winterspring
    .zoneskip 2482
    .fly >>Fly to |cRXP_FRIENDLY_Everlook|r in |cRXP_WARN_Winterspring|r
    *|cRXP_WARN_Only if you know the Everlook flight path|r
step
    #optional
    #completewith EverlookFP
    .isQuestAvailable 93197
    .isNotOnQuest 93197,93406,93269
    .zoneskip Winterspring
    .zoneskip 2482
    +|cRXP_WARN_Never been to Everlook? You cannot fly there yet|r
    *Fly to |cRXP_FRIENDLY_Bloodvenom Post|r in Felwood and ride north to Timbermaw Hold
    *Take the tunnel into Winterspring, then ride east along the road to Everlook
    *The furbolgs inside can be hostile at low reputation: keep moving
step
    #label EverlookFP
    .isQuestAvailable 93197
    .isNotOnQuest 93197,93406,93269
    .zoneskip 2482
    .goto Winterspring,60.49,36.34
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Yugrek::11139|r, the Horde flight master in Everlook
    .fp Everlook >>Get the Everlook flight path
    .target Yugrek::11139
    *You fly back here after the first quest of the chain
step
    #optional
    #completewith Ride
    .isQuestAvailable 93197
    .isNotOnQuest 93197,93406,93269
    .zoneskip 2482
    +|cRXP_WARN_Optional:|r a potion for the ride, from |cRXP_FRIENDLY_Evie Whirlbrew::11188|r in Everlook
    *|cRXP_WARN_Shroud of the Winter Wilds|r, from level 55: bring 5 Chillwind Chimaera Fur and 5 Winterspring Owl Feathers
    *It pays three |cRXP_LOOT_Potions of Winterspring Shrouding|r: creatures in Winterspring notice you less for 10 minutes
    *The gorge is in Winterspring. The potion does not cover a pet. This guide does not route the farming
    .macro Way to Evie Whirlbrew >>/way Winterspring 60.8 37.8 Evie Whirlbrew
step
    #optional
    #completewith Ride
    .isQuestAvailable 93197
    .isNotOnQuest 93197,93406,93269
    .zoneskip 2482
    +|cRXP_WARN_Elite demons stand along the whole road into Mount Hyjal|r
    *Frostmaul Giants and Preservers (59 to 60) in Frostwhisper Gorge
    *Hederine Slayers, Initiates and Manastalkers (57 to 60) in Darkwhisper Gorge
    *Lady Hederine (61) on the east side of Darkwhisper Gorge
    *|cRXP_WARN_Players have died here at level 58. Never stop or fight: follow the arrows at full speed|r
step
    #label Ride
    #completewith FoothillsFP
    .isQuestAvailable 93197
    .isNotOnQuest 93197,93406,93269
    .zoneskip 2482
    .goto Winterspring,62.30,67.00,30,0
    .goto Winterspring,60.30,73.00,15,0
    .goto Winterspring,59.20,76.50,15,0
    .goto Winterspring,61.20,79.50,15,0
    .goto Winterspring,61.10,81.50,15,0
    .goto Winterspring,58.30,82.20,15,0
    .goto Winterspring,56.60,80.70,15,0
    .goto Winterspring,55.60,83.00,15,0
    .goto Winterspring,53.50,84.60,15,0
    .goto Winterspring,50.50,83.20
    >>Ride south from Everlook through |cRXP_WARN_Frostwhisper Gorge|r and |cRXP_WARN_Darkwhisper Gorge|r
    .zone 2482 >>Enter |cRXP_WARN_Mount Hyjal|r
    *The second gorge turns west and leads up into Mount Hyjal
step
    #label FoothillsFP
    .isQuestAvailable 93197
    .isNotOnQuest 93197,93406,93269
    .goto 2482,55.10,82.55
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Bluebell::260626|r, the flight mistress at the ancients' outpost
    .fp Tainted Foothills >>Get the Tainted Foothills flight path
    .target Bluebell::260626
    *Her flight path is your way back to Everlook
step
    #optional
    #completewith SummitFP
    .isQuestAvailable 93197
    .isNotOnQuest 93197,93406,93269
    +|cRXP_WARN_The ruins of Dae'gun hold elite demons|r
    *Doomguards (58 to 59) and Mazzogore (60)
    *The rare elite Jezerelle the Swaying (61) wanders here too
    *Keep to your line
step
    #label SummitFP
    .isQuestAvailable 93197
    .isNotOnQuest 93197,93406,93269
    .goto 2482,54.31,63.95,40,0
    .goto 2482,60.04,49.35,40,0
    .goto 2482,68.64,44.11
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Fayran Elthas::41861|r, the flight master at the north end of the |cRXP_WARN_Summit of Eternity|r
    .fp Summit of Eternity >>Get the Summit of Eternity flight path
    .target Fayran Elthas::41861
    *Climb north past the Shrine of Aviana, then the ruins of Dae'gun, then east up the mountain
    *Without this flight path you cannot fly back to Everlook
step
    #label SebeliaAccept
    .goto 2482,70.87,51.55
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Sebelia::243815|r, the innkeeper at the south-east end of the camp
    .accept 93197 >>Accept Mending Communications
    .target Sebelia::243815
    *|cRXP_WARN_Keep the Parcel of Mail she gives you|r: it is for Innkeeper Vizzie in Everlook
    *If she has nothing for you, you already did this quest: go to Vizzie
step
    #completewith next
    .isOnQuest 93197
    .zoneskip Winterspring
    .goto 2482,68.64,44.11
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Fayran Elthas::41861|r
    .fly Everlook >>Fly to |cRXP_FRIENDLY_Everlook|r
    .target Fayran Elthas::41861
    *The flight goes by way of Tainted Foothills: if you are set down there, talk to |cRXP_FRIENDLY_Bluebell::260626|r for the second flight
    *|cRXP_WARN_No Everlook flight path? Ride back north through the gorges and take it from Yugrek|r
step
    .goto Winterspring,61.36,38.83
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Innkeeper Vizzie::11118|r in the inn
    .turnin 93197 >>Turn in Mending Communications
    .accept 93406 >>Accept Unfrozen Deliveries
    .target Innkeeper Vizzie::11118
    *|cRXP_WARN_Hand in the Parcel of Mail from Sebelia: do not delete it|r
step
    .isOnQuest 93406
    .goto Winterspring,65.30,39.60
    .goto Winterspring,66.20,41.10
    .goto Winterspring,65.20,42.40
    .goto Winterspring,66.60,43.30
    .goto Winterspring,67.70,44.10
    >>Kill any |cRXP_ENEMY_Ice Thistle Yeti::7458|r (55 to 56) in the hills east and south-east of Everlook, by the yeti cave
    .complete 93406,1 --Missing Mail (4)
    .mob Ice Thistle Yeti::7458
    *|cRXP_WARN_Only the plain Ice Thistle Yetis carry the|r |cRXP_LOOT_Missing Mail|r
    *Wowhead records the drop on the plain yetis only: not on Rogue Ice Thistles, Matriarchs or Patriarchs
    *Players report anything from 4 to about 30 kills for all four
    *The hills north of Everlook have them too
    .macro Way to the north yeti hills >>/way Winterspring 57.8 33.3 Ice Thistle Yeti
step
    .goto Winterspring,61.36,38.83
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Innkeeper Vizzie::11118|r in the inn
    .turnin 93406 >>Turn in Unfrozen Deliveries
    .accept 93269 >>Accept Top of the Post
    .target Innkeeper Vizzie::11118
    *|cRXP_WARN_Have 2 free bag slots for the final hand-in|r: it gives both a bag and a trinket
step
    #completewith next
    .isOnQuest 93269
    .zoneskip 2482
    .goto Winterspring,60.49,36.34
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Yugrek::11139|r
    .fly Summit of Eternity >>Fly to |cRXP_FRIENDLY_Summit of Eternity|r
    .target Yugrek::11139
    *The flight goes by way of Tainted Foothills: if you are set down there, talk to |cRXP_FRIENDLY_Bluebell::260626|r for the second flight
    *|cRXP_WARN_You need both the Tainted Foothills and the Summit of Eternity flight paths|r
    *Without them, ride south through the gorges and climb up on foot
step
    .goto 2482,70.87,51.55
    >>|Tinterface/worldmap/chatbubble_64grey.blp:20|tTalk to |cRXP_FRIENDLY_Sebelia::243815|r and hand in the second Parcel of Mail
    .turnin 93269 >>Turn in Top of the Post
    .target Sebelia::243815
    *|cRXP_WARN_Both rewards are given, there is no choice|r
    *The |cRXP_LOOT_Hyjal Postal Satchel|r is an 18 slot bag
    *The |cRXP_LOOT_Hyjal Postal Clasp|r is a trinket: +5% run and swim speed, +10 Frost and Nature resistance
    *Both bind when picked up
]])
