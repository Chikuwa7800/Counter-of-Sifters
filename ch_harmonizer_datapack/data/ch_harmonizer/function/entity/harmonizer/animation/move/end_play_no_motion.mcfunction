#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/move/end_play_no_motion
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/move/tick
#||
#|| ------ End ------ ||#
function z_ch_harmonizer_model:harmonizer/animations/pause_all
tag @s add ch_harmonizer.root.near_to_target
scoreboard players set @s ch_custom_entity.animation.tick -1
function z_ch_harmonizer_model:harmonizer/animations/move_end/play
data modify entity @s data."move"."after_attack" set value "ch_harm_bullet_sample:none"