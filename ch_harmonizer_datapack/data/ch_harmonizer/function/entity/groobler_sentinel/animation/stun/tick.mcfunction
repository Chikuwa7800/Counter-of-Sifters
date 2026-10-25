#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/stun/tick
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 26 run playsound minecraft:entity.horse.step hostile @a ~ ~ ~ 1 1
execute if score @s ch_custom_entity.animation.tick matches 42.. run tag @s remove ch_groobler_sentinel.stuned
execute if score @s ch_custom_entity.animation.tick matches 42.. run function ch_harmonizer:entity/groobler_sentinel/animation/end_attack