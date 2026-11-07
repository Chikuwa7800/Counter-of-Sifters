#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/buff/decide_pos_of_buff_absorb_dot
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/animation/buff/tick
#||
#|| ------ End ------ ||#
$execute store result entity @s data."buff"."start"."start_y" float 1 run compute entity @s float {type:"sub",left:$(y),right:4}
execute store result entity @s data."buff"."start"."start_x" float 1 run data get entity @s Pos[0] 1
execute store result entity @s data."buff"."start"."start_z" float 1 run data get entity @s Pos[2] 1

$execute store result entity @s data."buff"."start"."end_y" float 1 run compute entity @s float {type:"sub",left:$(y),right:2}
execute store result entity @s data."buff"."start"."end_x" float 1 run data get entity @s Pos[0] 1
execute store result entity @s data."buff"."start"."end_z" float 1 run data get entity @s Pos[2] 1
data modify entity @s data."buff"."start"."amount" set value 1

function ch_harmonizer:complex_particle/buff_absorb_dot/play with entity @s data."buff"."start"