#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/about_spawn/choice_type/1_begginer
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/about_spawn/select_type
#||
#|| ------ End ------ ||#
execute store result score $ch_harmonizer.summon.random ch_harmonizer.amount run random value 1..100
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches ..20 run function ch_harmonizer:complex_particle/harmonizer_summon_light/play
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches ..20 run playsound ch_harmonizer:entity.harmonizer.roar hostile @a ~ ~ ~ 4 1
execute if score $ch_harmonizer.summon.random ch_harmonizer.amount matches ..20 run function ch_harmonizer:entity/harmonizer/about_spawn/type/normal