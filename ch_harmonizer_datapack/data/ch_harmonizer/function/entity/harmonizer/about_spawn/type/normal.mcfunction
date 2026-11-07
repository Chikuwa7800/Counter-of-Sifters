#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/about_spawn/type/normal
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/about_spawn/choice_type/1_begginer
#||        @ch_harmonizer:entity/harmonizer/about_spawn/choice_type/2_soldier
#||        @ch_harmonizer:entity/harmonizer/about_spawn/choice_type/3_knight
#||        @ch_harmonizer:entity/harmonizer/about_spawn/choice_type/4_hero
#||        @ch_harmonizer:entity/harmonizer/about_spawn_by_wand/choice_type/1_begginer
#||        @ch_harmonizer:entity/harmonizer/about_spawn_by_wand/choice_type/2_soldier
#||        @ch_harmonizer:entity/harmonizer/about_spawn_by_wand/choice_type/3_knight
#||        @ch_harmonizer:entity/harmonizer/about_spawn_by_wand/choice_type/4_hero
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/harmonizer/_1_summon
execute store result storage ch_harmonizer:player_nums 0 float 1 run scoreboard players get $ch_harmonizer.number.players ch_harmonizer.amount
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] run data modify entity @s data."max_health" set compute entity @s float {type:"mul",inputs:[27000,{type:"add",inputs:[{type:"mul",inputs:[0.5,{type:"storage",storage:"ch_harmonizer:player_nums",path:"0",fallback:1}]},0.5]}]}
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] run data modify entity @s data."first_health" set compute entity @s float {type:"mul",inputs:[27000,{type:"add",inputs:[{type:"mul",inputs:[0.5,{type:"storage",storage:"ch_harmonizer:player_nums",path:"0",fallback:1}]},0.5]}]}
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] run execute store result score @s ch_custom_entity.health.max run data get entity @s data."max_health"
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] run execute store result score @s ch_custom_entity.health.now run data get entity @s data."first_health"
data modify entity @n[tag=z_ch_harmonizer_model.harmonizer.root] data."soul_enchant" set value "None"
data modify entity @n[tag=z_ch_harmonizer_model.harmonizer.root] data."soul_enchant_value" set value "Z"