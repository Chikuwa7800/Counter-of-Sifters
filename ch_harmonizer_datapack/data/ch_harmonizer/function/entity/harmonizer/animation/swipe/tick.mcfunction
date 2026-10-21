#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/swipe/tick
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 5..31 run function ch_harmonizer:entity/harmonizer/behaivor/set_axis_smooth with entity @s data
execute if score @s ch_custom_entity.animation.tick matches 5..24 if block ^ ^ ^-0.25 #ch_harmonizer:no_collision_exclude_liquid run tp @s ^ ^ ^-0.25
execute if score @s ch_custom_entity.animation.tick matches 25..31 if block ^ ^ ^-0.125 #ch_harmonizer:no_collision_exclude_liquid run tp @s ^ ^ ^-0.125
execute if score @s ch_custom_entity.animation.tick matches 39..42 if block ^ ^ ^2 #ch_harmonizer:no_collision_exclude_liquid run tp @s ^ ^ ^2
execute if score @s ch_custom_entity.animation.tick matches 40..45 run function z_ch_harmonizer_model:harmonizer/at_locator {"name":"left_tentacle","command":"function ch_harmonizer:entity/harmonizer/animation/swipe/damage with entity @s data"}
execute if score @s ch_custom_entity.animation.tick matches 43..45 if block ^ ^ ^0.5 #ch_harmonizer:no_collision_exclude_liquid run tp @s ^ ^ ^0.5
execute if score @s ch_custom_entity.animation.tick matches 97 run function ch_harmonizer:entity/harmonizer/animation/reset
