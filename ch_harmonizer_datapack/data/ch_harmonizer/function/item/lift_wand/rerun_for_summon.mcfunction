#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:item/lift_wand/rerun_for_summon
#||
#||    # function
#||        @ch_harmonizer:item/lift_wand/rerun_for_summon
#||        @ch_harmonizer:item/lift_wand/used
#||
#|| ------ End ------ ||#
execute positioned ^ ^ ^1 if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid if entity @s[distance=..15] run return run function ch_harmonizer:item/lift_wand/rerun_for_summon
function ch_harmonizer:complex_particle/lift/play