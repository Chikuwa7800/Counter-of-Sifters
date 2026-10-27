#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/stun/play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/hurt
#||
#|| ------ End ------ ||#
execute if entity @s[tag=!ch_harmonizer.root.condition.soul_corrupted] run function z_ch_harmonizer_model:harmonizer/variants/default/apply
execute if entity @s[tag=ch_harmonizer.root.condition.enraged] run function z_ch_harmonizer_model:floaty_sentinel/variants/enraged/apply
function ch_harmonizer:entity/harmonizer/animation/reset
tag @s add ch_custom_entity.behaving
tag @s add ch_harmonizer.stuned_in_buff
function z_ch_harmonizer_model:harmonizer/animations/buff_stun/play
tag @s add ch_harmonizer.root.animation.stun_in_buff
scoreboard players reset @s ch_custom_entity.hurted_damage