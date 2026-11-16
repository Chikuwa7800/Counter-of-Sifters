#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/sit/tick
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s[tag=!ch_harmonizer.root.animation.sit_loop] ch_custom_entity.animation.tick 1
$execute if score @s[tag=ch_harmonizer.root.animation.sit_start] ch_custom_entity.animation.tick matches 9 as @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_body] if score @s ch_harm_eii.entity_id matches $(id) run attribute @s scale base set 5
execute if score @s[tag=ch_harmonizer.root.animation.sit_start] ch_custom_entity.animation.tick matches 40.. run function ch_harmonizer:entity/harmonizer/animation/sit/loop_play
$execute if score @s[tag=ch_harmonizer.root.animation.sit_end] ch_custom_entity.animation.tick matches 7 as @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_body] if score @s ch_harm_eii.entity_id matches $(id) run attribute @s scale base set 7
$execute if score @s[tag=ch_harmonizer.root.animation.sit_end] ch_custom_entity.animation.tick matches 12 as @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_body] if score @s ch_harm_eii.entity_id matches $(id) run attribute @s scale base set 9.5
execute if score @s[tag=ch_harmonizer.root.animation.sit_end] ch_custom_entity.animation.tick matches 25.. run function ch_harmonizer:entity/harmonizer/animation/reset
execute if block ~ ~-0.125 ~ #ch_harmonizer:no_collision_exclude_liquid run tp @s ~ ~-0.125 ~