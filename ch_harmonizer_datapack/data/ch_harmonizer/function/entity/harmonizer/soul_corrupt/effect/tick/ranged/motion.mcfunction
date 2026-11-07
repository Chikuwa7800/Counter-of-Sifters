#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/motion
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/arrow
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/fireball
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/firework_rocket
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/others
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/potions
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/small_fireball
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/wither_skull
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_suppression/reflect
#||
#|| ------ End ------ ||#
tag @s add ch_harmonizer.counterd_arrow

execute store result score @s ch_harmonizer.motion_x1 run data get entity @s Pos[0] 1000
execute store result score @s ch_harmonizer.motion_y1 run data get entity @s Pos[1] 1000
execute store result score @s ch_harmonizer.motion_z1 run data get entity @s Pos[2] 1000

tp @n[tag=ch_harmonizer.motion_marker] ^ ^ ^2.5

execute store result score @s ch_harmonizer.motion_x2 run data get entity @n[tag=ch_harmonizer.motion_marker] Pos[0] 1000
execute store result score @s ch_harmonizer.motion_y2 run data get entity @n[tag=ch_harmonizer.motion_marker] Pos[1] 1000
execute store result score @s ch_harmonizer.motion_z2 run data get entity @n[tag=ch_harmonizer.motion_marker] Pos[2] 1000

scoreboard players operation @s ch_harmonizer.motion_x2 -= @s ch_harmonizer.motion_x1
scoreboard players operation @s ch_harmonizer.motion_y2 -= @s ch_harmonizer.motion_y1
scoreboard players operation @s ch_harmonizer.motion_z2 -= @s ch_harmonizer.motion_z1

execute store result entity @s Motion[0] double 0.001 run scoreboard players get @s ch_harmonizer.motion_x2
execute store result entity @s Motion[1] double 0.001 run scoreboard players get @s ch_harmonizer.motion_y2
execute store result entity @s Motion[2] double 0.001 run scoreboard players get @s ch_harmonizer.motion_z2

execute positioned ^ ^ ^2.5 run kill @n[tag=ch_harmonizer.motion_marker]