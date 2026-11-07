#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/buff_start/main_inverse
#||
#||    # function
#||        @ch_harmonizer:complex_particle/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_harmonizer.complex_particles.tick 1
particle end_rod ~ ~ ~ 0.0 0.0 0.0 0 1 force
execute if score @s ch_harmonizer.complex_particles.tick matches ..10 run tp @s ^ ^ ^0.5 ~-7 ~
execute if score @s ch_harmonizer.complex_particles.tick matches 11..20 run tp @s ^ ^ ^0.5 ~-5 ~
execute if score @s ch_harmonizer.complex_particles.tick matches 21.. run tp @s ^ ^ ^0.5 ~-3 ~
execute if score @s ch_harmonizer.complex_particles.tick matches 40.. run kill @s