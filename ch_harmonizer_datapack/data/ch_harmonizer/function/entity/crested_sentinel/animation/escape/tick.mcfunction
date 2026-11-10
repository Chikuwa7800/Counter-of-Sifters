#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/animation/escape/tick
#||
#||    # function
#||        @ch_harmonizer:entity/crested_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
$execute if score @s ch_custom_entity.animation.tick matches 0 on vehicle facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] feet run rotate @s ~180 0
$execute if score @s ch_custom_entity.animation.tick matches 0 facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] feet run rotate @s ~180 0
execute if score @s ch_custom_entity.animation.tick matches 0 run function z_ch_harmonizer_model:crested_sentinel/animations/walk_hostile/play
execute if score @s ch_custom_entity.animation.tick matches 0..12 on vehicle positioned ^ ^ ^0.75 if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid unless block ~ ~-0.35 ~ #ch_harmonizer:no_collision_exclude_liquid unless block ~ ~-0.5 ~ #ch_harmonizer:no_collision_exclude_liquid unless block ~ ~-0.75 ~ #ch_harmonizer:no_collision_exclude_liquid rotated ~ 0 run tp @s ~ ~ ~
execute if score @s ch_custom_entity.animation.tick matches 0..12 on vehicle run data merge entity @s {OnGround:1b}
execute if score @s ch_custom_entity.animation.tick matches 0..12 run function ch_harmonizer:loop_step {"pitch":1.5}
execute unless score @s ch_custom_entity.animation.tick matches 0..12 run scoreboard players set @s ch_harmonizer.attack.cooldown.2 150
execute unless score @s ch_custom_entity.animation.tick matches 0..12 run function ch_harmonizer:entity/crested_sentinel/animation/end_attack
$execute if entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=15..] run scoreboard players set @s ch_harmonizer.attack.cooldown.2 60
$execute if entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=15..] run function ch_harmonizer:entity/crested_sentinel/animation/end_attack
