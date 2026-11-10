#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_leech/particle
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_leech/tick
#||
#|| ------ End ------ ||#
$execute store result entity @s data."leech"."start"."start_x" float 1 run data get entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] Pos[0] 1
$execute store result entity @s data."leech"."start"."start_y" float 1 run data get entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] Pos[1] 1
$execute store result entity @s data."leech"."start"."start_z" float 1 run data get entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] Pos[2] 1

$execute store result entity @s data."leech"."start"."end_x" float 1 run data get entity @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_head,limit=1,scores={ch_harm_eii.entity_id=$(id)}] Pos[0] 1
$execute store result entity @s data."leech"."start"."end_y" float 1 run data get entity @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_head,limit=1,scores={ch_harm_eii.entity_id=$(id)}] Pos[1] 1
$execute store result entity @s data."leech"."start"."end_z" float 1 run data get entity @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_head,limit=1,scores={ch_harm_eii.entity_id=$(id)}] Pos[2] 1
data modify entity @s data."leech"."start"."amount" set value 1

function ch_harmonizer:complex_particle/leech_absorb/play with entity @s data."leech"."start"