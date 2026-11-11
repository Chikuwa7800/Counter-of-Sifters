#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/wild_sentinel/animation/backstep/tick
#||
#||    # function
#||        @ch_harmonizer:entity/wild_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 11 run playsound entity.horse.step hostile @a ~ ~ ~ 1 1
$execute if score @s ch_custom_entity.animation.tick matches 1..10 facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] feet run rotate @s ~ 0
execute if score @s ch_custom_entity.animation.tick matches 13 run playsound ch_harmonizer:entity.wild_sentinel.backstep hostile @a ~ ~ ~ 1 2
execute if score @s ch_custom_entity.animation.tick matches 13..23 on vehicle positioned ^ ^ ^-0.75 if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid unless block ~ ~-0.35 ~ #ch_harmonizer:no_collision_exclude_liquid unless block ~ ~-0.5 ~ #ch_harmonizer:no_collision_exclude_liquid unless block ~ ~-1 ~ #ch_harmonizer:no_collision_exclude_liquid rotated ~ 0 run tp @s ~ ~ ~
execute if score @s ch_custom_entity.animation.tick matches 13..23 on vehicle run data merge entity @s {OnGround:1b}
execute if score @s ch_custom_entity.animation.tick matches 23 run playsound entity.horse.step hostile @a ~ ~ ~ 1 1
execute if score @s ch_custom_entity.animation.tick matches 31.. run scoreboard players set @s ch_harmonizer.attack.cooldown.4 45
execute if score @s ch_custom_entity.animation.tick matches 31.. run function ch_harmonizer:entity/wild_sentinel/animation/end_attack