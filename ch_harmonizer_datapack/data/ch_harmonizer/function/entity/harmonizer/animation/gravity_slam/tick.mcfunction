#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/gravity_slam/tick
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 20 run 
execute if score @s ch_custom_entity.animation.tick matches 20 run function ch_harmonizer:complex_particle/gravity/play
execute if score @s ch_custom_entity.animation.tick matches 28 run function ch_harmonizer:complex_particle/gravity/play
execute if score @s ch_custom_entity.animation.tick matches 36 run function ch_harmonizer:complex_particle/gravity/play
execute if score @s ch_custom_entity.animation.tick matches 44 run function ch_harmonizer:complex_particle/gravity/play
execute if score @s ch_custom_entity.animation.tick matches 69 run function ch_harmonizer:entity/harmonizer/animation/gravity_slam/y_set
$execute if score @s ch_custom_entity.animation.tick matches 70 as @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_body] if score @s eii.entity_id matches $(id) run attribute @s scale base set 0
execute if score @s ch_custom_entity.animation.tick matches 71 at @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_body] run function ch_harmonizer:entity/harmonizer/animation/gravity_slam/damage with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 100 as @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_body] if score @s eii.entity_id matches $(id) run attribute @s scale base set 4
$execute if score @s ch_custom_entity.animation.tick matches 114 as @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_body] if score @s eii.entity_id matches $(id) run attribute @s scale base set 9.5
execute if score @s ch_custom_entity.animation.tick matches 140 run function ch_harmonizer:entity/harmonizer/animation/reset