#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/hostile
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/move
#||
#|| ------ End ------ ||#
function z_ch_harmonizer_model:groobler_sentinel/animations/pause_all
tag @s remove ch_harmonizer.root.animation.move
tag @s remove ch_harmonizer.root.animation.move_hostile
function ch_harmonizer:entity/groobler_sentinel/animation/idle_hostile/play