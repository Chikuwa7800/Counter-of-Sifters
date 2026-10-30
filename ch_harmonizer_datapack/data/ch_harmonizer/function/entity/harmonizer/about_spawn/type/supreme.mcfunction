function ch_harmonizer:entity/harmonizer/_1_summon
scoreboard players set @n[tag=z_ch_harmonizer_model.harmonizer.root] ch_custom_entity.health.max 266000
scoreboard players set @n[tag=z_ch_harmonizer_model.harmonizer.root] ch_custom_entity.health.now 266000
data modify entity @n[tag=z_ch_harmonizer_model.harmonizer.root] data."max_health" set value 266000
data modify entity @n[tag=z_ch_harmonizer_model.harmonizer.root] data."first_health" set value 266000
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] at @s run function z_ch_harmonizer_model:harmonizer/variants/soul_corrupted/apply
tag @n[tag=z_ch_harmonizer_model.harmonizer.root] add ch_harmonizer.root.condition.soul_corrupted
tag @n[tag=z_ch_harmonizer_model.harmonizer.root] add ch_harmonizer.root.condition.soul_corrupted.spureme
tag @n[tag=z_ch_harmonizer_model.harmonizer.root] add ch_harmonizer.root.condition.can_summon_floaty_sentinel
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] run function ch_harmonizer:entity/harmonizer/soul_corrupt/select_all with entity @s data
