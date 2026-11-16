#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/wild_sentinel/animation/scratch/tick
#||
#||    # function
#||        @ch_harmonizer:entity/wild_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
function ch_harmonizer:entity/wild_sentinel/behaivor/cannot_move
execute if score @s ch_custom_entity.animation.tick matches 6 run playsound entity.horse.step hostile @a ~ ~ ~ 1 2
$execute if score @s ch_custom_entity.animation.tick matches ..20 facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] feet run rotate @s ~ 0
execute if score @s ch_custom_entity.animation.tick matches 26..29 run function z_ch_harmonizer_model:wild_sentinel/at_locator {"name":"front_leg","command":"function ch_harmonizer:entity/wild_sentinel/animation/scratch/damage with entity @s data"}
$execute if score @s ch_custom_entity.animation.tick matches 26..30 on vehicle unless entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=..1,predicate=ch_harmonizer:not_invulnerable] positioned ^ ^ ^0.5 if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid unless block ~ ~-0.25 ~ #ch_harmonizer:no_collision_exclude_liquid unless block ~ ~-0.5 ~ #ch_harmonizer:no_collision_exclude_liquid unless block ~ ~-1 ~ #ch_harmonizer:no_collision_exclude_liquid rotated ~ 0 run tp @s ~ ~ ~
execute if score @s ch_custom_entity.animation.tick matches 26..30 on vehicle run data merge entity @s {OnGround:1b}
execute if score @s ch_custom_entity.animation.tick matches 26 run playsound ch_harmonizer:entity.wild_sentinel.scratch hostile @a ~ ~ ~ 1 1.5
execute if score @s ch_custom_entity.animation.tick matches 45.. run scoreboard players set @s ch_harmonizer.attack.cooldown.1 65
execute if score @s ch_custom_entity.animation.tick matches 45.. run function ch_harmonizer:entity/wild_sentinel/animation/end_attack
