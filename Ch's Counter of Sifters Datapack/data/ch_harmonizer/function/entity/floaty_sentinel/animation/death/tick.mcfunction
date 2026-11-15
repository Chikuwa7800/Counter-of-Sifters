#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/death/tick
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches ..10 rotated ~ 0 run tp ^ ^ ^-0.1
execute if score @s ch_custom_entity.animation.tick matches 11..20 rotated ~ 0 run tp ^ ^ ^-0.05
execute if score @s ch_custom_entity.animation.tick matches 21..30 rotated ~ 0 run tp ^ ^ ^-0.025
execute if score @s ch_custom_entity.animation.tick matches 31 run function ch_harmonizer:entity/floaty_sentinel/animation/death/remove with entity @s data