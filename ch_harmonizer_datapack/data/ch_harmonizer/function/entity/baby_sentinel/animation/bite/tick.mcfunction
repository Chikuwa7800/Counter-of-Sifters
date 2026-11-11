#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/baby_sentinel/animation/bite/tick
#||
#||    # function
#||        @ch_harmonizer:entity/baby_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 5..8 run function z_ch_harmonizer_model:baby_sentinel/at_locator {"name":"mouse","command":"function ch_harmonizer:entity/baby_sentinel/animation/bite/damage with entity @s data"}
$execute if score @s ch_custom_entity.animation.tick matches 5..9 on vehicle unless entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=..1,predicate=ch_harmonizer:not_invulnerable] positioned ^ ^ ^0.125 if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid unless block ~ ~-0.25 ~ #ch_harmonizer:no_collision_exclude_liquid unless block ~ ~-0.5 ~ #ch_harmonizer:no_collision_exclude_liquid unless block ~ ~-1 ~ #ch_harmonizer:no_collision_exclude_liquid rotated ~ 0 run tp @s ~ ~ ~
execute if score @s ch_custom_entity.animation.tick matches 5..9 on vehicle run data merge entity @s {OnGround:1b}
execute if score @s ch_custom_entity.animation.tick matches 6 run playsound ch_harmonizer:entity.baby_sentinel.bite hostile @a ~ ~ ~ 1 1.5
execute if score @s ch_custom_entity.animation.tick matches 25.. run scoreboard players set @s ch_harmonizer.attack.cooldown.1 50
execute if score @s ch_custom_entity.animation.tick matches 25.. run function ch_harmonizer:entity/baby_sentinel/animation/end_attack
