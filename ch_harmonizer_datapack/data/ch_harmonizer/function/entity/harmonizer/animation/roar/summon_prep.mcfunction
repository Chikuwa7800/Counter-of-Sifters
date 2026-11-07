#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/roar/summon_prep
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/roar/summon
#||
#|| ------ End ------ ||#
$data merge entity @s {data:{summon:{"summon_entity":"$(summon_entity)"}}}

execute store result entity @s data."summon"."x_spread" int 0.1 run random value -50..50
execute store result entity @s data."summon"."z_spread" int 0.1 run random value -50..50

function ch_harmonizer:entity/harmonizer/animation/roar/summon_prep_horizon with entity @s data."summon"