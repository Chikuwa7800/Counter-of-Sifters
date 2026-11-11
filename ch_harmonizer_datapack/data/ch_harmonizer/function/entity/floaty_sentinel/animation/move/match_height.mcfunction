#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/move/match_height
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/animation/move/movement
#||
#|| ------ End ------ ||#
execute store result score @s ch_harmonizer.height.own run data get entity @s Pos[1] 100
$execute at @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] \
 if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid \
 if block ~ ~-0.25 ~ #ch_harmonizer:no_collision_exclude_liquid \
 run scoreboard players remove @s ch_harmonizer.height.own 1
$execute store result score @s ch_harmonizer.height.target run data get entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] Pos[1] 100
function ch_harmonizer:entity/floaty_sentinel/animation/move/apply_height