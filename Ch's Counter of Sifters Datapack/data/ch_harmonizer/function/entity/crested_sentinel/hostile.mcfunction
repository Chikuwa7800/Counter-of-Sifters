#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/hostile
#||
#||    # function
#||        @ch_harmonizer:entity/crested_sentinel/move
#||
#|| ------ End ------ ||#
function z_ch_harmonizer_model:crested_sentinel/animations/pause_all
tag @s remove ch_harmonizer.root.animation.move
tag @s remove ch_harmonizer.root.animation.move_hostile
function ch_harmonizer:entity/crested_sentinel/animation/idle_hostile/play