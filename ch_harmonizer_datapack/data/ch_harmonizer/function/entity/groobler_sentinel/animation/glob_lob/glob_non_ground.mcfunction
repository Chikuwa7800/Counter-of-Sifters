#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/glob_non_ground
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/glob_tick
#||
#|| ------ End ------ ||#
execute positioned ^ ^ ^0.5 unless block ~ ~ ~ #ch_harm_bullet_sample:no_collision run return run function ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/on_ground with entity @s data
$tp @s ^ ^ ^0.5 ~ ~$(angle)