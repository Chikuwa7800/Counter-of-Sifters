#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/buff/loop_play
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/animation/buff/tick
#||
#|| ------ End ------ ||#
execute if entity @s[tag=!ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.hurt_flash] run function z_ch_harmonizer_model:floaty_sentinel/variants/buff/apply
execute if entity @s[tag=ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.hurt_flash] run function z_ch_harmonizer_model:floaty_sentinel/variants/buff_enraged/apply
function z_ch_harmonizer_model:floaty_sentinel/animations/pause_all
function z_ch_harmonizer_model:floaty_sentinel/animations/buff_loop/play