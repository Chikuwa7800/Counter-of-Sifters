#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/about_spawn_by_wand/select_type
#||
#||    # function
#||        @ch_harmonizer:complex_particle/lift/tick
#||
#|| ------ End ------ ||#
execute if score @p ch_harmonizer.player.class matches 0..1 rotated ~ 0 run return run function ch_harmonizer:entity/harmonizer/about_spawn_by_wand/choice_type/1_begginer
execute if score @p ch_harmonizer.player.class matches 2 rotated ~ 0 run return run function ch_harmonizer:entity/harmonizer/about_spawn_by_wand/choice_type/2_soldier
execute if score @p ch_harmonizer.player.class matches 3 rotated ~ 0 run return run function ch_harmonizer:entity/harmonizer/about_spawn_by_wand/choice_type/3_knight
execute if score @p ch_harmonizer.player.class matches 4 rotated ~ 0 run function ch_harmonizer:entity/harmonizer/about_spawn_by_wand/choice_type/4_hero