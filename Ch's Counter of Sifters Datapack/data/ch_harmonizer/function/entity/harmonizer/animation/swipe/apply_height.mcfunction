#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/swipe/apply_height
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/swipe/match_height
#||
#|| ------ End ------ ||#
execute if score @s ch_harmonizer.height.own = @s ch_harmonizer.height.target run return run data modify entity @s data."move_swipe"."height" set value 0
execute if score @s ch_harmonizer.height.own > @s ch_harmonizer.height.target if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid if block ~ ~-0.0625 ~ #ch_harmonizer:no_collision_exclude_liquid if block ~ ~-0.25 ~ #ch_harmonizer:no_collision_exclude_liquid if block ~ ~-0.5 ~ #ch_harmonizer:no_collision_exclude_liquid if block ~ ~-1 ~ #ch_harmonizer:no_collision_exclude_liquid run return run data modify entity @s data."move_swipe"."height" set value -0.0625
execute if score @s ch_harmonizer.height.own < @s ch_harmonizer.height.target if block ~ ~11.25 ~ #ch_harmonizer:no_collision_exclude_liquid run data modify entity @s data."move_swipe"."height" set value 0.0625
function ch_harmonizer:entity/harmonizer/animation/swipe/set_height with entity @s data."move_swipe"