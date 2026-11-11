#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/move_to_owner/match_height
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/move_to_owner/movement
#||
#|| ------ End ------ ||#
execute store result score @s ch_harmonizer.height.own run data get entity @s Pos[1] 100
$execute at @e[scores={ch_harm_eii.entity_id=$(tamed_by)},limit=1] \
 if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid \
 if block ~ ~-1 ~ #ch_harmonizer:no_collision_exclude_liquid \
 if block ~ ~-2 ~ #ch_harmonizer:no_collision_exclude_liquid \
 if block ~ ~-3 ~ #ch_harmonizer:no_collision_exclude_liquid \
 run scoreboard players add @s ch_harmonizer.height.own 500
$execute store result score @s ch_harmonizer.height.target run data get entity @e[scores={ch_harm_eii.entity_id=$(tamed_by)},limit=1] Pos[1] 100
function ch_harmonizer:entity/harmonizer/animation/move_to_owner/apply_height with entity @s data."move_to_owner"