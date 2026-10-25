#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/animation/stun/tick
#||
#||    # function
#||        @ch_harmonizer:entity/crested_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 26 run playsound minecraft:entity.horse.step hostile @a ~ ~ ~ 1 1
execute if score @s ch_custom_entity.animation.tick matches 39.. run tag @s remove ch_crested_sentinel.stuned
execute if score @s ch_custom_entity.animation.tick matches 39.. run function ch_harmonizer:entity/crested_sentinel/animation/end_attack