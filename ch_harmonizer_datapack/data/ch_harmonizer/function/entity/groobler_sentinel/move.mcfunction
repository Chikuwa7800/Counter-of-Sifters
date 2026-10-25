#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/move
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/tick
#||
#|| ------ End ------ ||#
execute unless entity @s[tag=!ch_harmonizer.root.animation.glob_lob,tag=!ch_harmonizer.root.animation.strike,tag=!ch_custom_entity.death] run return fail

execute on vehicle if predicate ch_harmonizer:movement run function ch_harmonizer:loop_step {"pitch":1}
execute on vehicle if predicate ch_harmonizer:movement on passengers if entity @s[tag=ch_harmonizer.root.behaive.idle,tag=!ch_harmonizer.root.animation.move] run return run function ch_harmonizer:entity/groobler_sentinel/animation/move/play
execute on vehicle if predicate ch_harmonizer:movement on passengers if entity @s[tag=ch_harmonizer.root.has_target,tag=!ch_custom_entity.behaving,tag=!ch_harmonizer.root.animation.move_hostile] run return run function ch_harmonizer:entity/groobler_sentinel/animation/move_hostile/play

execute on vehicle if predicate ch_harmonizer:not_movement on passengers if entity @s[tag=ch_harmonizer.root.behaive.idle,tag=!ch_harmonizer.root.animation.idle] run return run function ch_harmonizer:entity/groobler_sentinel/idle
execute on vehicle if predicate ch_harmonizer:not_movement on passengers if entity @s[tag=ch_harmonizer.root.has_target,tag=!ch_custom_entity.behaving,tag=!ch_harmonizer.root.animation.idle_hostile] run return run function ch_harmonizer:entity/groobler_sentinel/hostile
