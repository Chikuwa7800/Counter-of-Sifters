#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/buff_absorb/main
#||
#||    # function
#||        @ch_harmonizer:complex_particle/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_harmonizer.complex_particles.tick 1
particle end_rod ~ ~ ~ 0.0 0.0 0.0 0 1 force
$execute facing $(end_x) $(end_y) $(end_z) run tp ^ ^ ^0.25
execute if score @s ch_harmonizer.complex_particles.tick matches 20.. run kill @s