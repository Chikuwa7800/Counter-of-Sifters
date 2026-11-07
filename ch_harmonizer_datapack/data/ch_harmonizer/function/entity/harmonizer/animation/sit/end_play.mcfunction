#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/sit/end_play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/idle/find_target_by_attack
#||        @ch_harmonizer:entity/harmonizer/has_owner
#||
#|| ------ End ------ ||#

function z_ch_harmonizer_model:harmonizer/animations/pause_all
function z_ch_harmonizer_model:harmonizer/animations/sit_end/play
scoreboard players set @s ch_custom_entity.animation.tick -1
tag @s add ch_harmonizer.root.animation.sit_end
tag @s remove ch_harmonizer.root.animation.sit_start
tag @s remove ch_harmonizer.root.animation.sit_loop
playsound ch_harmonizer:entity.harmonizer.gravity_slam.end hostile @a ~ ~ ~ 2 0.5
playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 1