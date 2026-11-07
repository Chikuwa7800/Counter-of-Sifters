#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:try_summon
#||
#||    # function
#||        @ch_harmonizer:tick
#||
#|| ------ End ------ ||#
scoreboard players set $ch_harmonizer.tick.minutes ch_harmonizer.amount 0

execute store result score $ch_harmonizer.summon.random ch_harmonizer.amount run random value 1..100
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches ..20 run function ch_harmonizer:entity/harmonizer/about_spawn/set_position