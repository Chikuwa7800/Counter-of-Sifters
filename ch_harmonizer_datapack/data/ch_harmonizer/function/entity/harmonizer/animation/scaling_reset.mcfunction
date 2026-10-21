#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/scaling_reset
#||
#|| ------ End ------ ||#
$execute as @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_head] if score @s eii.entity_id matches $(id) run attribute @s scale base set 6
$execute as @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_body] if score @s eii.entity_id matches $(id) run attribute @s scale base set 9.5