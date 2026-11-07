#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/stun_in_buff/end_play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/stun_in_buff/tick
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/harmonizer/animation/reset
scoreboard players set @s ch_custom_entity.animation.tick 405
tag @s remove ch_harmonizer.stuned_in_buff
tag @s add ch_harmonizer.root.behaive.buffed
tag @s add ch_custom_entity.behaving
tag @s add ch_harmonizer.root.animation.buff