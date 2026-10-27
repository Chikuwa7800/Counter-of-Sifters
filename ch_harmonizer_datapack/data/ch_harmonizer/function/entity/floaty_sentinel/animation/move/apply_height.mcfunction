#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/move/apply_height
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/move/match_height
#||
#|| ------ End ------ ||#
execute if score @s ch_harmonizer.height.own = @s ch_harmonizer.height.target run return run data modify entity @s data."move" set value {"height":0}
execute if score @s ch_harmonizer.height.own > @s ch_harmonizer.height.target if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid if block ~ ~-0.125 ~ #ch_harmonizer:no_collision_exclude_liquid run data modify entity @s data."move" set value {"height":-0.125}
execute if score @s ch_harmonizer.height.own < @s ch_harmonizer.height.target if block ~ ~11.25 ~ #ch_harmonizer:no_collision_exclude_liquid run data modify entity @s data."move" set value {"height":0.125}
