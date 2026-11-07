#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/about_spawn/set_position
#||
#||    # function
#||        @ch_harmonizer:tick
#||        @ch_harmonizer:try_summon
#||
#|| ------ End ------ ||#
scoreboard players set $ch_harmonizer.tick.minutes ch_harmonizer.amount 0
execute unless dimension overworld run return fail
execute store result score $ch_harmonizer.summon.check_system ch_harmonizer.amount run difficulty
execute if score $ch_harmonizer.summon.check_system ch_harmonizer.amount matches 0 run return fail

execute store result score $ch_harmonizer.summon.check_system ch_harmonizer.amount run gamerule spawn_mobs
execute if score $ch_harmonizer.summon.check_system ch_harmonizer.amount matches 0 run return fail

execute store result score $ch_harmonizer.summon.check_system ch_harmonizer.amount run gamerule spawn_monsters
execute if score $ch_harmonizer.summon.check_system ch_harmonizer.amount matches 0 run return fail

summon marker ~ ~ ~ {Tags:["ch_harmonizer.summon.harmonizer"]}

execute store result score $ch_harmonizer.summon.x.sign ch_harmonizer.amount run random value 0..1
execute store result score $ch_harmonizer.summon.z.sign ch_harmonizer.amount run random value 0..1

execute if score $ch_harmonizer.summon.x.sign ch_harmonizer.amount matches 0 store result entity @e[type=marker,tag=ch_harmonizer.summon.harmonizer,limit=1] data."pos_x" float 1 run random value 24..47
execute if score $ch_harmonizer.summon.x.sign ch_harmonizer.amount matches 1 store result entity @e[type=marker,tag=ch_harmonizer.summon.harmonizer,limit=1] data."pos_x" float 1 run random value -47..-24

execute if score $ch_harmonizer.summon.z.sign ch_harmonizer.amount matches 0 store result entity @e[type=marker,tag=ch_harmonizer.summon.harmonizer,limit=1] data."pos_z" float 1 run random value 24..47
execute if score $ch_harmonizer.summon.z.sign ch_harmonizer.amount matches 1 store result entity @e[type=marker,tag=ch_harmonizer.summon.harmonizer,limit=1] data."pos_z" float 1 run random value -47..-24

function ch_harmonizer:entity/harmonizer/about_spawn/check_can_spawn with entity @e[type=marker,tag=ch_harmonizer.summon.harmonizer,limit=1] data