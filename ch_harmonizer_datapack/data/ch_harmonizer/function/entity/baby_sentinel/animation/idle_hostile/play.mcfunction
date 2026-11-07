#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/baby_sentinel/animation/idle_hostile/play
#||
#||    # function
#||        @ch_harmonizer:entity/baby_sentinel/animation/end_attack
#||        @ch_harmonizer:entity/baby_sentinel/behaivor/idle/find_target
#||        @ch_harmonizer:entity/baby_sentinel/behaivor/idle/find_target_by_attack
#||        @ch_harmonizer:entity/baby_sentinel/hostile
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/baby_sentinel/animation/reset
function z_ch_harmonizer_model:baby_sentinel/animations/base_hostile/play
tag @s add ch_harmonizer.root.animation.idle_hostile
tag @s add ch_harmonizer.root.has_target