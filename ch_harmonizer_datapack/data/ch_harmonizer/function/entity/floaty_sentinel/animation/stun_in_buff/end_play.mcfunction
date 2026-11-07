#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/stun_in_buff/end_play
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/floaty_sentinel/animation/reset
scoreboard players set @s ch_custom_entity.animation.tick 405
tag @s remove ch_floaty_sentinel.stuned_in_buff
tag @s add ch_harmonizer.root.behaive.buffed
tag @s add ch_custom_entity.behaving
tag @s add ch_harmonizer.root.animation.buff