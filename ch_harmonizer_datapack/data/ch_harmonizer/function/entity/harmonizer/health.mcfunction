#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/health
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
$data remove entity @n[tag=ch_custom_entity.collision,tag=aj.global.node.collision_head,scores={ch_harm_eii.entity_id=$(id)}] LoveCause
$data modify entity @n[tag=ch_custom_entity.collision,tag=aj.global.node.collision_head,scores={ch_harm_eii.entity_id=$(id)}] InLove set value 0
scoreboard players add @s ch_custom_entity.health.now 1000
execute if score @s ch_custom_entity.health.now > @s ch_custom_entity.health.max run scoreboard players operation @s ch_custom_entity.health.now = @s ch_custom_entity.health.max