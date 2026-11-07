#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/enrage_circle/play
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/animation/death/play
#||        @ch_harmonizer:entity/harmonizer/animation/death/play
#||
#|| ------ End ------ ||#
function ch_harmonizer:complex_particle/enrage_circle/circle {"particle":"copper_fire_flame","speed":"005"}
function ch_harmonizer:complex_particle/enrage_circle/circle {"particle":"soul_fire_flame","speed":"007"}
function ch_harmonizer:complex_particle/enrage_circle/circle {"particle":"flame","speed":"009"}

execute as @e[tag=ch_harmonizer.sifters,tag=!ch_custom_entity.death,distance=..20] at @s run function ch_harmonizer:complex_particle/enrage_circle/apply_enrage with entity @s data