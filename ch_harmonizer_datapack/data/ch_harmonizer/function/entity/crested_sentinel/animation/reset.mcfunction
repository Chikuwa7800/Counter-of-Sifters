#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/animation/reset
#||
#||    # function
#||        @ch_harmonizer:entity/crested_sentinel/animation/death/play
#||        @ch_harmonizer:entity/crested_sentinel/animation/end_attack
#||        @ch_harmonizer:entity/crested_sentinel/animation/escape/play
#||        @ch_harmonizer:entity/crested_sentinel/animation/idle_hostile/play
#||        @ch_harmonizer:entity/crested_sentinel/animation/range/play
#||        @ch_harmonizer:entity/crested_sentinel/behaivor/idle/find_target
#||        @ch_harmonizer:entity/crested_sentinel/behaivor/idle/find_target_by_attack
#||        @ch_harmonizer:entity/crested_sentinel/behaivor/idle/start
#||
#|| ------ End ------ ||#
function z_ch_harmonizer_model:crested_sentinel/animations/pause_all
scoreboard players set @s ch_custom_entity.animation.tick -1
tag @s remove ch_custom_entity.behaving
tag @s remove ch_harmonizer.root.behaive.idle
tag @s remove ch_harmonizer.root.animation.death
tag @s remove ch_harmonizer.root.animation.range
tag @s remove ch_harmonizer.root.animation.escape
tag @s remove ch_harmonizer.root.animation.idle
tag @s remove ch_harmonizer.root.animation.idle_hostile
tag @s remove ch_harmonizer.root.animation.stun
tag @s remove ch_harmonizer.root.animation.move
tag @s remove ch_harmonizer.root.animation.move_hostile
tag @s remove ch_harmonizer.root.near_to_target