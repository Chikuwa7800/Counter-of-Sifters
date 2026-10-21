#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/baby_sentinel/idle
#||
#||    # function
#||        @ch_harmonizer:entity/baby_sentinel/move
#||
#|| ------ End ------ ||#
function z_ch_harmonizer_model:baby_sentinel/animations/pause_all
tag @s remove ch_harmonizer.root.animation.move
tag @s remove ch_harmonizer.root.animation.move_hostile
function ch_harmonizer:entity/baby_sentinel/animation/idle/play