playsound ch_harmonizer:entity.harmonizer.soul_corrupted.reverse hostile @a ~ ~ ~ 2 1
summon marker ~ ~ ~ {Tags:["ch_harmonizer.motion_marker"]}
execute as @n[tag=ch_harmonizer.motion_marker] at @s facing entity @p feet rotated ~ ~-5 summon arrow run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/motion
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] damage float 1.25 run data get entity @s damage
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] crit int 1 run data get entity @s crit
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] PierceLevel int 1 run data get entity @s PierceLevel
execute store result entity @n[tag=ch_harmonizer.counterd_arrow] Owner int 1 run data get entity @s Owner
