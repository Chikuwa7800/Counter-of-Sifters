function ch_harmonizer:entity/harmonizer/_1_summon
execute store result storage ch_harmonzier:player_nums 0 float 1 run scoreboard players get $ch_harmonizer.number.players ch_harmonizer.amount
data modify entity @n[tag=z_ch_harmonizer_model.harmonizer.root] data."max_health" set compute entity @s float {type:"mul",inputs:[79800,{type:"mul",inputs:[0.625,{type:"storage",storage:"ch_harmonzier:player_nums",path:"0",fallback:1}]}]}
data modify entity @n[tag=z_ch_harmonizer_model.harmonizer.root] data."first_health" set compute entity @s float {type:"mul",inputs:[79800,{type:"mul",inputs:[0.625,{type:"storage",storage:"ch_harmonzier:player_nums",path:"0",fallback:1}]}]}
execute store result score @n[tag=z_ch_harmonizer_model.harmonizer.root] ch_custom_entity.health.max run data get entity @s data."max_health"
execute store result score @n[tag=z_ch_harmonizer_model.harmonizer.root] ch_custom_entity.health.now run data get entity @s data."first_health"
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] at @s run function z_ch_harmonizer_model:harmonizer/variants/soul_corrupted/apply
tag @n[tag=z_ch_harmonizer_model.harmonizer.root] add ch_harmonizer.root.condition.soul_corrupted
tag @n[tag=z_ch_harmonizer_model.harmonizer.root] add ch_harmonizer.root.condition.can_summon_floaty_sentinel
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] run function ch_harmonizer:entity/harmonizer/soul_corrupt/select with entity @s data