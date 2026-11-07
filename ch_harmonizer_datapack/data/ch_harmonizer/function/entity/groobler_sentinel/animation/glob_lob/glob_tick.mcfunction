#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/glob_tick
#||
#||    # function
#||        @ch_harmonizer:tick
#||
#|| ------ End ------ ||#
execute unless entity @s[tag=ch_groobler_sentinel.glob_lob.on_ground] run return run function ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/glob_non_ground with entity @s data
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 1 run data merge entity @s {brightness:{block:0,sky:5}}
execute if score @s ch_custom_entity.animation.tick matches 1 run playsound ch_harmonizer:entity.groobler_sentinel.glob.creak hostile @a ~ ~ ~ 1 2
execute if score @s ch_custom_entity.animation.tick matches 3 run data merge entity @s {brightness:{block:15,sky:15}}
execute if score @s ch_custom_entity.animation.tick matches 5 run data merge entity @s {brightness:{block:0,sky:5}}
execute if score @s ch_custom_entity.animation.tick matches 5 run playsound ch_harmonizer:entity.groobler_sentinel.glob.creak hostile @a ~ ~ ~ 1 2
execute if score @s ch_custom_entity.animation.tick matches 7 run data merge entity @s {brightness:{block:15,sky:15}}
execute if score @s ch_custom_entity.animation.tick matches 9 run data merge entity @s {brightness:{block:0,sky:5}}
execute if score @s ch_custom_entity.animation.tick matches 9 run playsound ch_harmonizer:entity.groobler_sentinel.glob.creak hostile @a ~ ~ ~ 1 2
execute if score @s ch_custom_entity.animation.tick matches 11 run data merge entity @s {brightness:{block:15,sky:15}}
execute if score @s ch_custom_entity.animation.tick matches 13 run data merge entity @s {brightness:{block:0,sky:5}}
execute if score @s ch_custom_entity.animation.tick matches 13 run playsound ch_harmonizer:entity.groobler_sentinel.glob.creak hostile @a ~ ~ ~ 1 2
execute if score @s ch_custom_entity.animation.tick matches 15 run data merge entity @s {brightness:{block:15,sky:15}}
execute if score @s ch_custom_entity.animation.tick matches 17 run data merge entity @s {brightness:{block:0,sky:5}}
execute if score @s ch_custom_entity.animation.tick matches 17 run playsound ch_harmonizer:entity.groobler_sentinel.glob.creak hostile @a ~ ~ ~ 1 2
execute if score @s ch_custom_entity.animation.tick matches 19 run data merge entity @s {brightness:{block:15,sky:15}}
execute if score @s ch_custom_entity.animation.tick matches 21 run data merge entity @s {brightness:{block:0,sky:5}}
execute if score @s ch_custom_entity.animation.tick matches 21 run playsound ch_harmonizer:entity.groobler_sentinel.glob.creak hostile @a ~ ~ ~ 1 2
execute if score @s ch_custom_entity.animation.tick matches 23 run data merge entity @s {brightness:{block:15,sky:15}}
execute if score @s ch_custom_entity.animation.tick matches 25 run data merge entity @s {brightness:{block:0,sky:5}}
execute if score @s ch_custom_entity.animation.tick matches 26.. run function ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/glob_blast with entity @s data