#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/move/apply_height
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/animation/move/match_height
#||
#|| ------ End ------ ||#
$execute if score @s ch_harmonizer.height.own = @s ch_harmonizer.height.target run return run data modify entity @s data."move" set value {"after_attack":"$(after_attack)","height":0}
$execute if score @s ch_harmonizer.height.own > @s ch_harmonizer.height.target if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid if block ~ ~-0.0625 ~ #ch_harmonizer:no_collision_exclude_liquid if block ~ ~-0.25 ~ #ch_harmonizer:no_collision_exclude_liquid if block ~ ~-0.5 ~ #ch_harmonizer:no_collision_exclude_liquid if block ~ ~-1 ~ #ch_harmonizer:no_collision_exclude_liquid run data modify entity @s data."move" set value {"after_attack":"$(after_attack)","height":-0.0625}
$execute if score @s ch_harmonizer.height.own < @s ch_harmonizer.height.target if block ~ ~11.25 ~ #ch_harmonizer:no_collision_exclude_liquid run data modify entity @s data."move" set value {"after_attack":"$(after_attack)","height":0.0625}
