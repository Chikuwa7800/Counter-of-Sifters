#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/firework_rocket
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/prep
#||
#|| ------ End ------ ||#
execute as @n[tag=ch_harmonizer.motion_marker] at @s facing entity @p feet rotated ~ ~-5 summon firework_rocket run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/motion
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] Life float 1.25 run data get entity @s Life
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] LifeTime int 1 run data get entity @s LifeTime
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] ShotAtAngle int 1 run data get entity @s ShotAtAngle
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] FireworksItem int 1 run data get entity @s FireworksItem
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] Owner int 1 run data get entity @s Owner