#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/stun/tick
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 60.. run tag @s remove ch_harmonizer.stuned
execute if score @s ch_custom_entity.animation.tick matches 60.. run function ch_harmonizer:entity/harmonizer/animation/reset