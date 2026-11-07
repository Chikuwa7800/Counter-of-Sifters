#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/about_spawn_by_wand/choice_type/2_soldier
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/about_spawn_by_wand/select_type
#||
#|| ------ End ------ ||#
execute store result score $ch_harmonizer.summon.random ch_harmonizer.amount run random value 1..100
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches 0..25 run return run function ch_harmonizer:entity/harmonizer/about_spawn/type/can_summon_floaty_sentinel
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches 26..100 run function ch_harmonizer:entity/harmonizer/about_spawn/type/normal