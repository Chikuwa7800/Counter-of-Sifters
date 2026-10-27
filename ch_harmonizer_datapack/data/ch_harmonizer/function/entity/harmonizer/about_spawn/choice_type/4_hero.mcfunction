execute store result score $ch_harmonizer.summon.random ch_harmonizer.amount run random value 1..100
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches 41..71 run return run function ch_harmonizer:entity/harmonizer/about_spawn/type/can_summon_floaty_sentinel
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches 6..40 run return run function ch_harmonizer:entity/harmonizer/about_spawn/type/soul_corrupted
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches ..5 run return run function ch_harmonizer:entity/harmonizer/about_spawn/type/both
function ch_harmonizer:entity/harmonizer/_1_summon