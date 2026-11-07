#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/reset
#||
#||    # function
#||        @ch_custom_entity:entity/death
#||        @ch_harmonizer:entity/harmonizer/animation/buff/play
#||        @ch_harmonizer:entity/harmonizer/animation/buff/tick
#||        @ch_harmonizer:entity/harmonizer/animation/death/play
#||        @ch_harmonizer:entity/harmonizer/animation/gravity_slam/play
#||        @ch_harmonizer:entity/harmonizer/animation/gravity_slam/tick
#||        @ch_harmonizer:entity/harmonizer/animation/move/end
#||        @ch_harmonizer:entity/harmonizer/animation/move/play
#||        @ch_harmonizer:entity/harmonizer/animation/move_to_owner/end
#||        @ch_harmonizer:entity/harmonizer/animation/move_to_owner/play
#||        @ch_harmonizer:entity/harmonizer/animation/roar/play
#||        @ch_harmonizer:entity/harmonizer/animation/roar/tick
#||        @ch_harmonizer:entity/harmonizer/animation/sit/play
#||        @ch_harmonizer:entity/harmonizer/animation/sit/tick
#||        @ch_harmonizer:entity/harmonizer/animation/stun/play
#||        @ch_harmonizer:entity/harmonizer/animation/stun/tick
#||        @ch_harmonizer:entity/harmonizer/animation/stun_in_buff/end_play
#||        @ch_harmonizer:entity/harmonizer/animation/stun_in_buff/play
#||        @ch_harmonizer:entity/harmonizer/animation/swipe/play
#||        @ch_harmonizer:entity/harmonizer/animation/swipe/tick
#||        @ch_harmonizer:entity/harmonizer/behaivor/idle/find_target
#||        @ch_harmonizer:entity/harmonizer/behaivor/idle/start
#||
#|| ------ End ------ ||#
function z_ch_harmonizer_model:harmonizer/animations/pause_all
scoreboard players set @s ch_custom_entity.animation.tick -1
tag @s remove ch_custom_entity.behaving
tag @s remove ch_harmonizer.root.animation.death
tag @s remove ch_harmonizer.root.animation.roar
tag @s remove ch_harmonizer.root.animation.swipe
tag @s remove ch_harmonizer.root.animation.gravity_slam
tag @s remove ch_harmonizer.root.animation.buff
tag @s remove ch_harmonizer.root.animation.idle
tag @s remove ch_harmonizer.root.animation.move
tag @s remove ch_harmonizer.root.animation.move_to_owner
tag @s remove ch_harmonizer.root.animation.stun
tag @s remove ch_harmonizer.root.animation.stun_in_buff
tag @s remove ch_harmonizer.root.near_to_target
tag @s remove ch_harmonizer.root.near_to_owner
tag @s remove ch_harmonizer.root.behaive.idle
tag @s remove ch_harmonizer.root.animation.sit
tag @s remove ch_harmonizer.root.animation.sit_start
tag @s remove ch_harmonizer.root.animation.sit_loop
tag @s remove ch_harmonizer.root.animation.sit_end