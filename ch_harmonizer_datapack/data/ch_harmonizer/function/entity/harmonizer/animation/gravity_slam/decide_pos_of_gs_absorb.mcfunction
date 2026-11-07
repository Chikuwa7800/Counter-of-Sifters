#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/gravity_slam/decide_pos_of_gs_absorb
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/gravity_slam/tick
#||
#|| ------ End ------ ||#
execute store result entity @s data."buff"."start"."start_x" float 1 run data get entity @s Pos[0] 1
execute store result entity @s data."buff"."start"."start_y" float 1 run data get entity @s Pos[1] 1
execute store result entity @s data."buff"."start"."start_z" float 1 run data get entity @s Pos[2] 1

execute store result entity @s data."buff"."start"."end_x" float 1 run data get entity @s Pos[0] 1
execute store result entity @s data."buff"."start"."end_y" float 1 run data get entity @s Pos[1] 1
execute store result entity @s data."buff"."start"."end_z" float 1 run data get entity @s Pos[2] 1
data modify entity @s data."buff"."start"."amount" set value 1

function ch_harmonizer:complex_particle/gs_absorb/play with entity @s data."buff"."start"