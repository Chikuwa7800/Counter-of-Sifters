#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/buff_absorb_dot/random_pos
#||
#||    # function
#||        @ch_harmonizer:complex_particle/buff_absorb_dot/init
#||
#|| ------ End ------ ||#
$execute store result entity @s data."start_x" double 1 run compute entity @s float {type:"add",inputs:[$(start_x),$(x)]}
$execute store result entity @s data."start_y" double 1 run compute entity @s float {type:"add",inputs:[$(start_y),$(y)]}
$execute store result entity @s data."start_z" double 1 run compute entity @s float {type:"add",inputs:[$(start_z),$(z)]}

$execute store result entity @s data."end_y" double 1 run compute entity @s float {type:"add",inputs:[$(end_y),4]}

execute store result entity @s Pos[0] float 1 run data get entity @s data."start_x"
execute store result entity @s Pos[1] float 1 run data get entity @s data."start_y"
execute store result entity @s Pos[2] float 1 run data get entity @s data."start_z"

function ch_harmonizer:complex_particle/buff_absorb_dot/summon_particle with entity @s data