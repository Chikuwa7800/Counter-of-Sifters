#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/stun_in_buff/play
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/animation/buff/tick
#||        @ch_harmonizer:entity/floaty_sentinel/behaivor/hurt
#||
#|| ------ End ------ ||#
execute if entity @s[tag=!ch_harmonizer.root.hurt_flash] run function z_ch_harmonizer_model:floaty_sentinel/variants/default/apply
execute if entity @s[tag=ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.hurt_flash] run function z_ch_harmonizer_model:floaty_sentinel/variants/enraged/apply
function ch_harmonizer:entity/floaty_sentinel/animation/reset
tag @s add ch_custom_entity.behaving
tag @s add ch_harmonizer.stuned_in_buff
function z_ch_harmonizer_model:floaty_sentinel/animations/stun/play
tag @s add ch_harmonizer.root.animation.stun_in_buff