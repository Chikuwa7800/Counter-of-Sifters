#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/buff/loop_play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/buff/tick
#||
#|| ------ End ------ ||#
execute if entity @s[tag=!ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted] run function z_ch_harmonizer_model:floaty_sentinel/variants/buff/apply
scoreboard players reset @s ch_custom_entity.hurted_damage
function z_ch_harmonizer_model:floaty_sentinel/animations/pause_all
function z_ch_harmonizer_model:floaty_sentinel/animations/buff_loop/play