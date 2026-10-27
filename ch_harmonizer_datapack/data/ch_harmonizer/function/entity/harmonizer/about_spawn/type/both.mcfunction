function ch_harmonizer:entity/harmonizer/_1_summon
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] at @s run function z_ch_harmonizer_model:harmonizer/variants/soul_corrupted/apply
tag @n[tag=z_ch_harmonizer_model.harmonizer.root] add ch_harmonizer.root.condition.soul_corrupted
tag @n[tag=z_ch_harmonizer_model.harmonizer.root] add ch_harmonizer.root.condition.can_summon_floaty_sentinel
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] run function ch_harmonizer:entity/harmonizer/about_spawn/type/corrupt with entity @s data