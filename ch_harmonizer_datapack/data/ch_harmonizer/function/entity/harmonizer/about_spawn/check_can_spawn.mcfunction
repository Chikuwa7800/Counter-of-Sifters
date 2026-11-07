#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/about_spawn/check_can_spawn
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/about_spawn/set_position
#||
#|| ------ End ------ ||#
$execute positioned ~$(pos_x) ~ ~$(pos_z) positioned over ocean_floor if block ~ ~ ~ #ch_harmonizer:cannot_spawn run return run kill @e[type=marker,tag=ch_harmonizer.summon.harmonizer,limit=1]
$execute positioned ~$(pos_x) ~ ~$(pos_z) positioned over ocean_floor if entity @e[type=villager,distance=..30] run return run kill @e[type=marker,tag=ch_harmonizer.summon.harmonizer,limit=1]
$execute positioned ~$(pos_x) ~ ~$(pos_z) positioned over ocean_floor if entity @e[distance=..0.01] run return run kill @e[type=marker,tag=ch_harmonizer.summon.harmonizer,limit=1]
$execute positioned ~$(pos_x) ~ ~$(pos_z) positioned over ocean_floor if predicate {type:"location_check",predicate:{biomes:"mushroom_fields"}} run return run kill @e[type=marker,tag=ch_harmonizer.summon.harmonizer,limit=1]
function ch_harmonizer:entity/harmonizer/about_spawn/select_type with entity @e[type=marker,tag=ch_harmonizer.summon.harmonizer,limit=1] data
$execute positioned ~$(pos_x) ~ ~$(pos_z) positioned over ocean_floor as @n[tag=z_ch_harmonizer_model.harmonizer.root,distance=..0.01] at @s run function ch_harmonizer:entity/harmonizer/animation/roar/summon
