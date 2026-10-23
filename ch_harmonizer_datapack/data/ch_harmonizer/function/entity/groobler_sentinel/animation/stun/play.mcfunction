#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/stun/play
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/behaivor/hurt
#||
#|| ------ End ------ ||#

function ch_harmonizer:entity/groobler_sentinel/animation/end_attack
tag @s add ch_custom_entity.behaving
tag @s add ch_groobler_sentinel.stuned
function ch_harmonizer:entity/groobler_sentinel/behaivor/cannot_move
function z_ch_harmonizer_model:groobler_sentinel/animations/stun/play
tag @s add ch_harmonizer.root.animation.stun
scoreboard players reset @s ch_custom_entity.hurted_damage