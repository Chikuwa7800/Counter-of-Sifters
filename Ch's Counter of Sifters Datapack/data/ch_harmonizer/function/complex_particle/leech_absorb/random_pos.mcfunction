#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/leech_absorb/random_pos
#||
#||    # function
#||        @ch_harmonizer:complex_particle/leech_absorb/init
#||
#|| ------ End ------ ||#
execute store result entity @s Pos[0] float 1 run data get entity @s data."start_x"
execute store result entity @s Pos[1] float 1 run data get entity @s data."start_y"
execute store result entity @s Pos[2] float 1 run data get entity @s data."start_z"

function ch_harmonizer:complex_particle/leech_absorb/summon_particle with entity @s data