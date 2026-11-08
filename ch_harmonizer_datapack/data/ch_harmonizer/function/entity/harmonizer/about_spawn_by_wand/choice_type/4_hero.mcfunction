#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/about_spawn_by_wand/choice_type/4_hero
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/about_spawn_by_wand/select_type
#||
#|| ------ End ------ ||#
execute store result score $ch_harmonizer.summon.random ch_harmonizer.amount run random value 1..100
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches 42..72 run return run function ch_harmonizer:entity/harmonizer/about_spawn/type/can_summon_floaty_sentinel
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches 12..41 run return run function ch_harmonizer:entity/harmonizer/about_spawn/type/soul_corrupted
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches 6..11 run return run function ch_harmonizer:entity/harmonizer/about_spawn/type/both
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches 1..5 run return run function ch_harmonizer:entity/harmonizer/about_spawn/type/supreme
function ch_harmonizer:entity/harmonizer/about_spawn/type/normal