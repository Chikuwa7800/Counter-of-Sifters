#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/stun_in_buff/tick
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 0 run playsound ch_harmonizer:entity.harmonizer.stun hostile @a ~ ~ ~ 1 2
execute if score @s ch_custom_entity.animation.tick matches 0 run playsound ch_harmonizer:entity.harmonizer.buff.declined hostile @a ~ ~ ~ 1.5 2
execute if score @s ch_custom_entity.animation.tick matches 60.. run function ch_harmonizer:entity/floaty_sentinel/animation/reset