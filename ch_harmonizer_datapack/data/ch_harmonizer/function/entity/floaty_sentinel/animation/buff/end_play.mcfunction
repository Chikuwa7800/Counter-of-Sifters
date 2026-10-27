#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/buff/end_play
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/animation/buff/tick
#||
#|| ------ End ------ ||#
execute if entity @s[tag=!ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted] run function z_ch_harmonizer_model:floaty_sentinel/variants/default/apply
execute if entity @s[tag=ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted] run function z_ch_harmonizer_model:floaty_sentinel/variants/enraged/apply
function z_ch_harmonizer_model:floaty_sentinel/animations/pause_all
function z_ch_harmonizer_model:floaty_sentinel/animations/buff_stop/play