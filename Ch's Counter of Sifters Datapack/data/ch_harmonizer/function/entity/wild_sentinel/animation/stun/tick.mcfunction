#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/wild_sentinel/animation/stun/tick
#||
#||    # function
#||        @ch_harmonizer:entity/wild_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 59.. run tag @s remove ch_wild_sentinel.stuned
execute if score @s ch_custom_entity.animation.tick matches 59.. run function ch_harmonizer:entity/wild_sentinel/animation/end_attack