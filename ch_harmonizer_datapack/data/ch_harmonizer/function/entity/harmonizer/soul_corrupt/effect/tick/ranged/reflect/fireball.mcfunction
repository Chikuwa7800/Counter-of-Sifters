#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/fireball
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/prep
#||
#|| ------ End ------ ||#
execute as @n[tag=ch_harmonizer.motion_marker] at @s facing entity @p feet rotated ~ ~-5 summon fireball run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/motion
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] life float 1.25 run data get entity @s life
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] Item float 1.25 run data get entity @s Item
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] ExplosionPower float 1.25 run data get entity @s ExplosionPower
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] invulnerable_time int 1 run data get entity @s invulnerable_time
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] Owner int 1 run data get entity @s Owner
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] acceleration_power int 1 run data get entity @s acceleration_power