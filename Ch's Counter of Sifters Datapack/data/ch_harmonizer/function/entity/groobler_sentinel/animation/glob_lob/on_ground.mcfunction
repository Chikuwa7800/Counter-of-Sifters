#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/on_ground
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/glob_non_ground
#||
#|| ------ End ------ ||#
tag @s add ch_groobler_sentinel.glob_lob.on_ground
playsound entity.horse.step hostile @a ~ ~ ~ 1 1.5
rotate @s ~ 0
execute at @s positioned ~ ~-0.25 ~ if block ~ ~ ~ #ch_harm_bullet_sample:no_collision run tp @s ~ ~ ~