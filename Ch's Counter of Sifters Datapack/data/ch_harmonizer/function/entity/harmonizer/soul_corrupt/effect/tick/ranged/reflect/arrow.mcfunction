#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/arrow
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/prep
#||
#|| ------ End ------ ||#
execute as @n[tag=ch_harmonizer.motion_marker] at @s facing entity @p feet rotated ~ ~-5 summon arrow run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/motion
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] damage float 1.25 run data get entity @s damage
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] crit int 1 run data get entity @s crit
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] PierceLevel int 1 run data get entity @s PierceLevel
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] Fire int 1 run data get entity @s Fire
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] pickup int 1 run data get entity @s pickup
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] item int 1 run data get entity @s item
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] Owner int 1 run data get entity @s Owner