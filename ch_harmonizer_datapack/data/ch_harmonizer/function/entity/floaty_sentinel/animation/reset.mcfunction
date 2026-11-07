#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/reset
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/animation/buff/tick
#||        @ch_harmonizer:entity/floaty_sentinel/animation/death/play
#||        @ch_harmonizer:entity/floaty_sentinel/animation/move/end
#||        @ch_harmonizer:entity/floaty_sentinel/animation/move/play
#||        @ch_harmonizer:entity/floaty_sentinel/animation/stun/play
#||        @ch_harmonizer:entity/floaty_sentinel/animation/stun/tick
#||        @ch_harmonizer:entity/floaty_sentinel/animation/stun_in_buff/end_play
#||        @ch_harmonizer:entity/floaty_sentinel/animation/stun_in_buff/play
#||        @ch_harmonizer:entity/floaty_sentinel/animation/stun_in_buff/tick
#||        @ch_harmonizer:entity/floaty_sentinel/animation/swipe/tick
#||        @ch_harmonizer:entity/floaty_sentinel/behaivor/idle/find_target
#||        @ch_harmonizer:entity/floaty_sentinel/behaivor/idle/start
#||        @ch_harmonizer:entity/floaty_sentinel/behaivor/random_root
#||
#|| ------ End ------ ||#
function z_ch_harmonizer_model:floaty_sentinel/animations/pause_all
scoreboard players set @s ch_custom_entity.animation.tick -1
tag @s remove ch_custom_entity.behaving
tag @s remove ch_harmonizer.root.animation.death
tag @s remove ch_harmonizer.root.animation.swipe
tag @s remove ch_harmonizer.root.animation.buff
tag @s remove ch_harmonizer.root.animation.idle
tag @s remove ch_harmonizer.root.animation.move
tag @s remove ch_harmonizer.root.animation.stun
tag @s remove ch_harmonizer.root.animation.stun_in_buff
tag @s remove ch_harmonizer.root.near_to_target
tag @s remove ch_harmonizer.root.behaive.idle
