#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/move_to_owner/end_play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/move_to_owner/tick
#||
#|| ------ End ------ ||#
function z_ch_harmonizer_model:harmonizer/animations/pause_all
tag @s add ch_harmonizer.root.near_to_owner
scoreboard players set @s ch_custom_entity.animation.tick -1
function z_ch_harmonizer_model:harmonizer/animations/move_end/play