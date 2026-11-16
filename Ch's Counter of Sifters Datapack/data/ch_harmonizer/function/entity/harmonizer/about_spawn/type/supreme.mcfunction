#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/about_spawn/type/supreme
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/about_spawn/choice_type/4_hero
#||        @ch_harmonizer:entity/harmonizer/about_spawn_by_wand/choice_type/4_hero
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/harmonizer/_1_summon
execute store result storage ch_harmonizer:player_nums 0 float 1 run scoreboard players get $ch_harmonizer.number.players ch_harmonizer.amount
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] run data modify entity @s data."max_health" set compute entity @s float {type:"mul",inputs:[270000,{type:"add",inputs:[{type:"mul",inputs:[0.5,{type:"storage",storage:"ch_harmonizer:player_nums",path:"0",fallback:1}]},0.5]}]}
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] run data modify entity @s data."first_health" set compute entity @s float {type:"mul",inputs:[270000,{type:"add",inputs:[{type:"mul",inputs:[0.5,{type:"storage",storage:"ch_harmonizer:player_nums",path:"0",fallback:1}]},0.5]}]}
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] run execute store result score @s ch_custom_entity.health.max run data get entity @s data."max_health"
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] run execute store result score @s ch_custom_entity.health.now run data get entity @s data."first_health"
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] at @s run function z_ch_harmonizer_model:harmonizer/variants/soul_corrupted/apply
tag @n[tag=z_ch_harmonizer_model.harmonizer.root] add ch_harmonizer.root.condition.soul_corrupted
tag @n[tag=z_ch_harmonizer_model.harmonizer.root] add ch_harmonizer.root.condition.soul_corrupted.supreme
tag @n[tag=z_ch_harmonizer_model.harmonizer.root] add ch_harmonizer.root.condition.can_summon_floaty_sentinel
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] run function ch_harmonizer:entity/harmonizer/soul_corrupt/select_all
