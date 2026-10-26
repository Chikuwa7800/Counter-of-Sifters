#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/buff/end_play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/buff/tick
#||
#|| ------ End ------ ||#
execute if entity @s[tag=!ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corapted] run function z_ch_harmonizer_model:harmonizer/variants/energy/apply
function z_ch_harmonizer_model:harmonizer/animations/pause_all
function z_ch_harmonizer_model:harmonizer/animations/buff_stop/play