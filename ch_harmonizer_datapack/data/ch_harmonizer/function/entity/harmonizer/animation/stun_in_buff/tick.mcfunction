#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/stun/tick
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 0 run playsound ch_harmonizer:entity.harmonizer.stun hostile @a ~ ~ ~ 2 1
execute if score @s ch_custom_entity.animation.tick matches 0 run playsound ch_harmonizer:entity.harmonizer.buff.declined hostile @a ~ ~ ~ 2 1
execute if score @s ch_custom_entity.animation.tick matches 40.. run function ch_harmonizer:entity/harmonizer/animation/stun_in_buff/end_play