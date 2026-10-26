#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/scratch/tick
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches ..23 run function ch_harmonizer:entity/harmonizer/behaivor/set_axis_smooth with entity @s data
execute if score @s ch_custom_entity.animation.tick matches 23 run playsound ch_harmonizer:entity.groobler_sentinel.glob.shot hostile @a ~ ~ ~ 1 1
execute if score @s ch_custom_entity.animation.tick matches 23 run function z_ch_harmonizer_model:groobler_sentinel/at_locator {"name":"mouse","command":"function ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/summon with entity @s data"}
execute if score @s ch_custom_entity.animation.tick matches 40.. run scoreboard players set @s ch_harmonizer.attack.cooldown.1 100
execute if score @s ch_custom_entity.animation.tick matches 33 run playsound minecraft:entity.horse.step hostile @a ~ ~ ~ 1 1
execute if score @s ch_custom_entity.animation.tick matches 40.. run function ch_harmonizer:entity/groobler_sentinel/animation/end_attack
