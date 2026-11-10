#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/check_distance_rerun
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/check_distance
#||        @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/check_distance_rerun
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_harmonizer.check_distance 1
$execute positioned ^ ^ ^0.5 unless entity @e[scores={ch_harm_eii.entity_id=$(target)},limit=1,distance=..0.51] if entity @s[distance=..32] run return run function ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/check_distance_rerun with entity @s data
execute store result entity @s data."angle" int 1 run scoreboard players get @s ch_harmonizer.check_distance
execute if score @s ch_harmonizer.check_distance matches ..6 run return run data merge entity @s {data:{"angle":20}}
function ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/compute with entity @s data