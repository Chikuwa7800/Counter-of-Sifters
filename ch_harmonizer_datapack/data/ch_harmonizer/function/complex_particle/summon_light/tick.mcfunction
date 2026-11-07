#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/summon_light/tick
#||
#||    # function
#||        @ch_harmonizer:complex_particle/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_harmonizer.complex_particles.tick 1
execute if score @s ch_harmonizer.complex_particles.tick matches 3.. run kill @s