-- Thrall's Resolve: the Horde's Blackrock Depths chain, from Disharmony of Flame (3906, the gate on Commander
-- Gor'shak) to The Princess Saved? (4004), for RestedXP Guides on WoW Forever.
-- Quests, givers, enders, objectives and places checked against the Forever reference data (Polestar's data/forever).
-- Inside the guide text, never write two dashes or two "<" in a row: RestedXP reads them as a comment and a filter.
if not RXPGuides or not RXPGuides.RegisterGuide then return end

RXPGuides.RegisterGuide([[
#forever
<< Horde
#version 1
#group ceramicwhite's Guides
#subgroup Blackrock Depths
#name 52-60 Thrall's Resolve

step
    .goto Badlands,3.33,48.26
    >>Talk to |cRXP_FRIENDLY_Thunderheart|r in Kargath. He only talks to you while he stands still by the inn: if he is out patrolling with his group, wait for him to come back
    .accept 3906 >>Accept Disharmony of Flame
    .target Thunderheart
step
    #completewith next
    .goto Searing Gorge,34.8,85.3
    >>Travel to |cRXP_WARN_Blackrock Mountain|r: fly to Thorium Point (Searing Gorge) or Flame Crest (Burning Steppes), the mountain has a door on each side
step
    .goto Searing Gorge,25.4,80.1
    >>Kill |cRXP_ENEMY_Overmaster Pyron|r, an elite fire elemental (52) in the quarry at the bottom of Blackrock Mountain, by Blackrock Depths' door. |cRXP_WARN_He is elite: grouping up is advised. Fire spells and fear don't work on him|r
    .complete 3906,1
    .mob Overmaster Pyron
step
    .goto Badlands,3.33,48.26
    >>Back to |cRXP_FRIENDLY_Thunderheart|r in Kargath, by the inn
    .turnin 3906 >>Turn in Disharmony of Flame
    .target Thunderheart
step
    .goto Badlands,5.96,47.73
    >>Talk to |cRXP_FRIENDLY_Galamav the Marksman|r in Kargath: he offers this only once Disharmony of Flame is handed in
    .accept 3981 >>Accept Commander Gor'shak
    .target Galamav the Marksman
step
    #completewith next
    .goto Searing Gorge,34.8,85.3
    >>Gather a group and enter |cRXP_WARN_Blackrock Depths|r: its door is at the bottom of Blackrock Mountain, past the quarry
step
    #completewith next
    >>In the prison, kill |cRXP_ENEMY_High Interrogator Gerstahn|r for the |cRXP_LOOT_Prison Cell Key|r: her room opens off the back of the ring of cells. A rogue can pick the cell's lock instead
    .collect 11140,1
    .mob High Interrogator Gerstahn
step
    >>Walk into the first big room and take the paths on your right: they loop around the prison's ring of cells. Open |cRXP_FRIENDLY_Commander Gor'shak|r's cell, on the ring's left side
    .turnin 3981 >>Turn in Commander Gor'shak
    .target Commander Gor'shak
step
    >>|cRXP_WARN_Wait until everyone in the group has handed in Commander Gor'shak|r. Accepting this sends a wave of elites to kill Gor'shak: step out of his cell and fight them in the hallway so they never reach him. If he dies, reset the instance to try again
    .accept 3982,1 >>Accept What Is Going On?
    .complete 3982,1
    .target Commander Gor'shak
step
    >>Talk to |cRXP_FRIENDLY_Commander Gor'shak|r
    .turnin 3982 >>Turn in What Is Going On?
    .accept 4001 >>Accept What Is Going On?
    .target Commander Gor'shak
step
    >>Talk to |cRXP_FRIENDLY_Kharan Mighthammer|r in the cell across the hall from Gor'shak's and listen to his story
    .complete 4001,1
    .target Kharan Mighthammer
step
    #completewith next
    .zone Orgrimmar >>Travel to |cRXP_WARN_Orgrimmar|r: your Hearthstone, if it is set there
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r in Grommash Hold, in the Valley of Wisdom
    .turnin 4001 >>Turn in What Is Going On?
    .accept 4002
    .turnin 4002
    .accept 4003 >>Accept The Royal Rescue
    .target Thrall
step
    #completewith next
    .goto Searing Gorge,34.8,85.3
    >>Back to |cRXP_WARN_Blackrock Depths|r with a full group, for a run to its far end
step
    >>Fight through Blackrock Depths to the Emperor's throne room at its far end and kill |cRXP_ENEMY_Emperor Dagran Thaurissan|r. |cRXP_WARN_Never kill Princess Moira Bronzebeard|r: she heals the Emperor, so have one player hold her away from him and interrupt her heals. Hitting her is fine, killing her fails the quest
    .complete 4003,1
    .mob Emperor Dagran Thaurissan
step
    >>Once the Emperor is dead, |cRXP_FRIENDLY_Princess Moira Bronzebeard|r turns friendly: talk to her straight away, as she can turn hostile again after a while
    .turnin 4003 >>Turn in The Royal Rescue
    .accept 4004 >>Accept The Princess Saved?
    .target Princess Moira Bronzebeard
step
    #completewith next
    .zone Orgrimmar >>Travel to |cRXP_WARN_Orgrimmar|r
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r. The hand-in is left to you so the guide can't pick the other ring: choose |cRXP_LOOT_Thrall's Resolve|r
    .turnin 4004,0,1 >>Turn in The Princess Saved?
    .target Thrall
]])
