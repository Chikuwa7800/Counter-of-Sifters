#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:try_summon
#||
#||    # function
#||        @ch_harmonizer:tick
#||
#|| ------ End ------ ||#
scoreboard players set $ch_harmonizer.tick.minutes ch_harmonizer.amount 0

execute if score $ch_harmonizer.difficulty ch_harmonizer.amount matches 0 run return fail
execute if score $ch_harmonizer.gamerule.spawn_mobs ch_harmonizer.amount matches 0 run return fail
execute if score $ch_harmonizer.gamerule.spawn_monsters ch_harmonizer.amount matches 0 run return fail
execute if entity @p[tag=ch_harmonizer.harmonizer_cannot_spawn] run return fail

execute store result score $ch_harmonizer.summon.random ch_harmonizer.amount run random value 1..100
execute if score $ch_harmonizer.number.hostile_harmonziers ch_harmonizer.amount matches ..1 if score $ch_harmonizer.summon.random ch_harmonizer.amount matches ..20 run return run function ch_harmonizer:entity/harmonizer/about_spawn/set_position
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches ..10 run function ch_harmonizer:entity/harmonizer/about_spawn/set_position