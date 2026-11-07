#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/roar/summon_prep_y
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/roar/summon_prep_horizon
#||        @ch_harmonizer:entity/harmonizer/animation/roar/summon_prep_y
#||
#|| ------ End ------ ||#
execute unless block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid positioned ~ ~1 ~ run return run function ch_harmonizer:entity/harmonizer/animation/roar/summon_prep_y with entity @s data."summon"
execute if block ~ ~-1 ~ #ch_harmonizer:no_collision_exclude_liquid positioned ~ ~-1 ~ run return run function ch_harmonizer:entity/harmonizer/animation/roar/summon_prep_y with entity @s data."summon"
$function ch_harmonizer:entity/harmonizer/animation/roar/summon_$(summon_entity)