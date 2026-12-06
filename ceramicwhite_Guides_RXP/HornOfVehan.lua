-- Horn of Ve'han: the Mount Hyjal chain from The Dying God to Work Well Done (93848), for RestedXP Guides.
-- The same quests, order and spots as the author's Polestar guide (ceramicwhite-guides/horn-of-vehan).
-- Mount Hyjal has no zone name in RestedXP's Forever map table, so its coordinates use the map id 2482.
-- Inside the guide text, never write two dashes or two "<" in a row: RestedXP reads them as a comment and a filter.
if not RXPGuides or not RXPGuides.RegisterGuide then return end

RXPGuides.RegisterGuide([[
#forever
#version 1
#group ceramicwhite's Guides
#subgroup Mount Hyjal
#name 57-60 Horn of Ve'han

step
    #completewith next
    .zoneskip 2482
    .zone 2482 >>Travel to |cRXP_WARN_Mount Hyjal|r, south of Winterspring. Fly to Tainted Foothills if you know it; the first time, ride south from Everlook through Frostwhisper and Darkwhisper Gorge, where elites stand along the road: keep moving
step
    .goto 2482,36.67,78.25
    >>Talk to |cRXP_FRIENDLY_Velician|r, the dying owl god, west of the Curious Crow. Every quest of this chain needs level 54
    .accept 96321 >>Accept The Dying God
    .target Velician
step
    .goto 2482,48.26,85.72
    >>Talk to the |cRXP_FRIENDLY_Curious Crow|r at Felblood Scar
    .turnin 96321 >>Turn in The Dying God
    .accept 96131 >>Accept An Oldstone But An Old Friend
    .target Curious Crow
step
    .goto 2482,55.10,82.55
    >>Talk to |cRXP_FRIENDLY_Bluebell|r on your way east: her flight path saves long rides later in this chain
    .fp Tainted Foothills >>Get the Tainted Foothills flight path
    .target Bluebell
step
    .goto 2482,73.26,81.71
    >>Talk to |cRXP_FRIENDLY_Ketharas|r, the hermit druid, in the south-east of the zone
    .turnin 96131 >>Turn in An Oldstone But An Old Friend
    .accept 92612 >>Accept Aid from Moonglade
    .target Ketharas
step << Druid
    #completewith next
    .zoneskip Moonglade
    .cast 18960 >>Cast Teleport: Moonglade
step
    #completewith next
    .zoneskip Moonglade
    .zone Moonglade >>Travel to |cRXP_WARN_Moonglade|r. With Moonglade's flight path, fly there from Bluebell by way of Everlook; without it, fly to Everlook and ride west to Timbermaw Hold's tunnel in Winterspring, which comes out in southern Moonglade
step
    .goto Moonglade,56.21,30.64
    >>Talk to |cRXP_FRIENDLY_Dendrite Starblaze|r, upstairs in his building in north-east Nighthaven
    .turnin 92612 >>Turn in Aid from Moonglade
    .accept 96209 >>Accept The Ancient, Orokai
    .target Dendrite Starblaze
step
    .goto Moonglade,41.45,43.63
    >>Talk to |cRXP_FRIENDLY_Orokai|r, the ancient south-west of Nighthaven
    .turnin 96209 >>Turn in The Ancient, Orokai
    .accept 95006 >>Accept Stolen Power
    .target Orokai
step
    .goto Moonglade,41.45,43.63
    >>Talk to |cRXP_FRIENDLY_Orokai|r again and watch his vision to the end: it shows who drained Velician
    .complete 95006,1
    .target Orokai
step
    .goto Moonglade,56.21,30.64
    >>Back to |cRXP_FRIENDLY_Dendrite Starblaze|r, upstairs in his building
    .turnin 95006 >>Turn in Stolen Power
    .accept 93773 >>Accept The Pact
    .target Dendrite Starblaze
step
    #completewith next
    .goto Moonglade,47.91,67.11 << Alliance
    .goto Moonglade,32.15,66.33 << Horde
    .fp Moonglade >>Get the Moonglade flight path
    .target Sindrayl << Alliance
    .target Faustron << Horde
step
    #completewith next
    .zoneskip Moonglade,1
    .goto Moonglade,47.91,67.11 << Alliance
    .goto Moonglade,32.15,66.33 << Horde
    .fly Tainted Foothills >>Fly to Tainted Foothills, by way of Everlook
step
    .goto 2482,73.26,81.71
    >>East from Bluebell to |cRXP_FRIENDLY_Ketharas|r
    .turnin 93773 >>Turn in The Pact
    .accept 96930 >>Accept The Capricious Corvid
    .accept 92171 >>Accept Taking to New Heights
    .target Ketharas
step
    .goto 2482,48.26,85.72
    >>Back west to the |cRXP_FRIENDLY_Curious Crow|r
    .turnin 96930 >>Turn in The Capricious Corvid
    .accept 96931 >>Accept Heading Up the Mountain
    .target Curious Crow
step
    .goto 2482,41.27,45.33
    >>Travel to the old bridge over the |cRXP_WARN_Cradle of Tranquility|r: west along the southern slopes, north up through Mourning's Rest, then east. Touch the |cRXP_PICK_Crow Effigy|r, a small black bird statue on the bridge's left rail as you head up the mountain (zoom in to see it), to call |cRXP_FRIENDLY_Jereman|r
    .turnin 96931 >>Turn in Heading Up the Mountain
    .accept 96939 >>Accept The Balance of Life and Death
    .accept 96964 >>Accept A Clever Creature
    .target Jereman
step
    .goto 2482,41.27,45.33
    >>|cRXP_WARN_Optional, not needed for the Horn of Ve'han|r: skip this step to leave Kala'th's two quests out
    .accept 96978 >>Accept Violent Venison
    .target Jereman
step
    .isOnQuest 96978
    .goto 2482,28.68,43.04
    >>Talk to |cRXP_FRIENDLY_Kala'th|r, the deer demigod, west of the Cradle
    .turnin 96978 >>Turn in Violent Venison
    .accept 93617 >>Accept Prey and Predator
    .target Kala'th
step
    .isOnQuest 93617
    .goto 2482,33.20,44.80
    >>Kill |cRXP_ENEMY_Predatory Hyjal Stags|r between Kala'th and the Cradle
    .complete 93617,1
    .mob Predatory Hyjal Stag
step
    .isOnQuest 93617
    .goto 2482,28.68,43.04
    >>Talk to |cRXP_FRIENDLY_Kala'th|r
    .turnin 93617 >>Turn in Prey and Predator
    .target Kala'th
step
    .goto 2482,27.10,49.99
    >>South to Mourning's Rest, the ruins full of undead: talk to |cRXP_FRIENDLY_Marrosis|r
    .turnin 96939 >>Turn in The Balance of Life and Death
    .accept 92317 >>Accept Stolen Life
    .target Marrosis
step
    .goto 2482,23.64,52.91
    >>Kill the undead of Mourning's Rest and loot a |cRXP_LOOT_Drop of Stolen Life|r. It is rare: it can take ten kills or more. Some of them leave |cRXP_WARN_Ghoul Plague|r, a 30-minute disease that slows you and weakens your hits: without a cure for disease, fight the |cRXP_ENEMY_Forgotten Soldiers|r. |cRXP_WARN_Death Wailers are rare elites (61): leave them be|r
    .complete 92317,1
    .mob Forgotten Soldier
    .mob Fleshflay Ravener
    .mob Fleshflayer Ravener
step
    .goto 2482,54.31,63.95
    >>East to the Shrine of Aviana: talk to |cRXP_FRIENDLY_Skylord Omnuron|r, who leads the Druids of the Talon
    .turnin 92171 >>Turn in Taking to New Heights
    .accept 92500 >>Accept A Bit of the Sky
    .target Skylord Omnuron
step
    .goto 2482,47.75,59.44
    >>Loot |cRXP_PICK_The Jewel of the Horizon|r: the Wormwing harpies hid it in a nest west of the shrine
    .complete 92500,1
step
    .goto 2482,60.04,49.35
    >>North-east into Dae'gun, the demon ruins: talk to |cRXP_FRIENDLY_Renalard|r, the fox god
    .turnin 96964 >>Turn in A Clever Creature
    .accept 92335 >>Accept Ashes of the Legion Ascent
    .target Renalard
step
    .goto 2482,49.39,34.48
    >>Take a pinch of |cRXP_LOOT_Azgalor's Ashes|r from Azgalor's Remains in Dae'gun's ruins, north-west of Renalard. |cRXP_WARN_Elites stand close by: Doomguards (58), Mazzogore (60) and Jezerelle the Swaying, a rare elite (61) who wanders the ruins: slip in and out|r
    .complete 92335,1
step
    .goto 2482,68.64,44.11
    >>East to the Summit of Eternity: its flight path takes you to Ketharas's side of the mountain and back
    .fp Summit of Eternity >>Get the Summit of Eternity flight path
step
    #completewith next
    .goto 2482,70.87,51.55
    >>Talk to |cRXP_FRIENDLY_Sebelia|r at the Summit's inn: binding here brings you back from Ketharas in one go
    .home >>Set your Hearthstone to the Summit of Eternity
    .target Sebelia
step
    #completewith next
    .fly Tainted Foothills >>Fly to Tainted Foothills
step
    .goto 2482,73.26,81.71
    >>Ride east to |cRXP_FRIENDLY_Ketharas|r. He offers The Staff of the Mountain once all three are handed in
    .turnin 92317 >>Turn in Stolen Life
    .turnin 92335 >>Turn in Ashes of the Legion Ascent
    .turnin 92500 >>Turn in A Bit of the Sky
    .accept 90647 >>Accept The Staff of the Mountain
    .target Ketharas
step
    #completewith next
    .hs >>Hearth to the Summit of Eternity, or fly there
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r at the Summit of Eternity
    .turnin 90647 >>Turn in The Staff of the Mountain
    .accept 92169 >>Accept Paying Back the Pact
    .target Tiala Whitemane
step
    .goto 2482,73.10,40.20
    >>The Blackthorne Pact camps on the slopes north-east of the Summit. Use the |cRXP_LOOT_Staff of the Mountain|r on a Pact member to strip its ward, then kill it. Stripped, they hit much harder: bring them low first. |cRXP_WARN_Protection warriors: no Shield Slam, it removes the ward the staff must strip. Outrunners, Priests and Couriers are elites (60): pull around them|r
    .use 267079
    .complete 92169,1
    .complete 92169,2
    .mob Blackthorne Cultist
    .mob Blackthorne Adept
step
    .goto 2482,68.85,50.60
    >>Back to |cRXP_FRIENDLY_Tiala Whitemane|r
    .turnin 92169 >>Turn in Paying Back the Pact
    .accept 92833 >>Accept Ve'han's Fall
    .target Tiala Whitemane
step
    .goto 2482,75.00,35.00
    >>Ve'han holds the Nordrassil Lodge, under the boughs of the great tree. |cRXP_WARN_Use the Staff of the Mountain on him BEFORE you attack|r: stripped of his stolen power he fights as a normal level 60. Attacked with it intact, he stays elite and can't be brought below 1% health
    .use 267079
    .complete 92833,1
    .mob Ve'han Talongrasp
step
    .goto 2482,68.85,50.60
    >>Back to |cRXP_FRIENDLY_Tiala Whitemane|r
    .turnin 92833 >>Turn in Ve'han's Fall
    .accept 93848 >>Accept Work Well Done
    .target Tiala Whitemane
step
    #completewith next
    .fly Tainted Foothills >>Fly to Tainted Foothills
step
    .goto 2482,73.26,81.71
    >>Ride east to |cRXP_FRIENDLY_Ketharas|r one last time. The hand-in is left to you so the guide can't pick another reward: choose the |cRXP_LOOT_Horn of Ve'han|r
    .turnin 93848,0,1 >>Turn in Work Well Done
    .target Ketharas
]])
