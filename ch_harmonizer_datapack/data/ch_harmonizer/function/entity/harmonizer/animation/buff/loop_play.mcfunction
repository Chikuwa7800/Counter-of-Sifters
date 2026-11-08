#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/buff/loop_play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/buff/tick
#||
#|| ------ End ------ ||#
execute if entity @s[tag=!ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.hurt_flash] run function z_ch_harmonizer_model:harmonizer/variants/energy/apply
execute if entity @s[tag=ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.hurt_flash] run function z_ch_harmonizer_model:harmonizer/variants/energy_enraged/apply
function z_ch_harmonizer_model:harmonizer/animations/pause_all
function z_ch_harmonizer_model:harmonizer/animations/buff_loop/play
scoreboard players reset @s ch_harmonizer.complex_particles.tick