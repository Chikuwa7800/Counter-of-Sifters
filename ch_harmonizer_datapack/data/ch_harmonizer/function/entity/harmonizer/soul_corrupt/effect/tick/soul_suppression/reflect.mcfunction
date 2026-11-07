#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_suppression/reflect
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_suppression/check
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_suppression/protect
playsound ch_harmonizer:entity.harmonizer.soul_corrupted.reverse hostile @a ~ ~ ~ 2 1
summon marker ~ ~ ~ {Tags:["ch_harmonizer.motion_marker"]}
execute as @n[tag=ch_harmonizer.motion_marker] at @s facing entity @p feet rotated ~ ~-5 run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/motion