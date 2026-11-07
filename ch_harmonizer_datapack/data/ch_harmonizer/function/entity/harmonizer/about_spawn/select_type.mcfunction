#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/about_spawn/select_type
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/about_spawn/check_can_spawn
#||
#|| ------ End ------ ||#
$execute if score @p ch_harmonizer.player.class matches 1 positioned ~$(pos_x) ~ ~$(pos_z) positioned over ocean_floor rotated ~ 0 run return run function ch_harmonizer:entity/harmonizer/about_spawn/choice_type/1_begginer
$execute if score @p ch_harmonizer.player.class matches 2 positioned ~$(pos_x) ~ ~$(pos_z) positioned over ocean_floor rotated ~ 0 run return run function ch_harmonizer:entity/harmonizer/about_spawn/choice_type/2_soldier
$execute if score @p ch_harmonizer.player.class matches 3 positioned ~$(pos_x) ~ ~$(pos_z) positioned over ocean_floor rotated ~ 0 run return run function ch_harmonizer:entity/harmonizer/about_spawn/choice_type/3_knight
$execute if score @p ch_harmonizer.player.class matches 4 positioned ~$(pos_x) ~ ~$(pos_z) positioned over ocean_floor rotated ~ 0 run function ch_harmonizer:entity/harmonizer/about_spawn/choice_type/4_hero