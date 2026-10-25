#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/wild_sentinel/animation/stun/play
#||
#||    # function
#||        @ch_harmonizer:entity/wild_sentinel/behaivor/hurt
#||
#|| ------ End ------ ||#

function ch_harmonizer:entity/wild_sentinel/animation/end_attack
tag @s add ch_custom_entity.behaving
tag @s add ch_wild_sentinel.stuned
function ch_harmonizer:entity/wild_sentinel/behaivor/cannot_move
function z_ch_harmonizer_model:wild_sentinel/animations/stun/play
tag @s add ch_harmonizer.root.animation.stun
scoreboard players reset @s ch_custom_entity.hurted_damage
playsound ch_harmonizer:entity.wild_sentinel.hurt hostile @a ~ ~ ~ 1 0.75