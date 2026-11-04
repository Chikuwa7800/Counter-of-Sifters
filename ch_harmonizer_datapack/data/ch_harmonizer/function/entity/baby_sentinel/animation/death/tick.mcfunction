#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/baby_sentinel/animation/death/tick
#||
#||    # function
#||        @ch_harmonizer:entity/baby_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 30 run function ch_harmonizer:entity/baby_sentinel/animation/death/remove with entity @s data