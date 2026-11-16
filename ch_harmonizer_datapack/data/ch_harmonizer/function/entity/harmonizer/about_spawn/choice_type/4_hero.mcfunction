#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/about_spawn/choice_type/4_hero
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/about_spawn/select_type
#||
#|| ------ End ------ ||#
execute store result score $ch_harmonizer.summon.random ch_harmonizer.amount run random value 1..100
function ch_harmonizer:complex_particle/harmonizer_summon_light/play
playsound ch_harmonizer:entity.harmonizer.roar hostile @a ~ ~ ~ 4 1
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches 42..72 run return run function ch_harmonizer:entity/harmonizer/about_spawn/type/can_summon_floaty_sentinel
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches 7..41 run return run function ch_harmonizer:entity/harmonizer/about_spawn/type/soul_corrupted
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches 2..6 run return run function ch_harmonizer:entity/harmonizer/about_spawn/type/both
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches 1 run return run function ch_harmonizer:entity/harmonizer/about_spawn/type/supreme
function ch_harmonizer:entity/harmonizer/about_spawn/type/normal