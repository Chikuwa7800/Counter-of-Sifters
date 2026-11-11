#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/stun_in_buff/play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/buff/tick
#||        @ch_harmonizer:entity/harmonizer/behaivor/hurt
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/harmonizer/animation/reset
tag @s add ch_custom_entity.behaving
tag @s add ch_harmonizer.stuned_in_buff
function z_ch_harmonizer_model:harmonizer/animations/buff_stun/play
tag @s add ch_harmonizer.root.animation.stun_in_buff
execute if entity @s[tag=!ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.hurt_flash] run function z_ch_harmonizer_model:harmonizer/variants/default/apply
execute if entity @s[tag=ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.hurt_flash] run function z_ch_harmonizer_model:harmonizer/variants/enraged/apply
execute if entity @s[tag=ch_harmonizer.root.condition.enraged,tag=ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.hurt_flash] run function z_ch_harmonizer_model:harmonizer/variants/soul_corrupted_enraged/apply
