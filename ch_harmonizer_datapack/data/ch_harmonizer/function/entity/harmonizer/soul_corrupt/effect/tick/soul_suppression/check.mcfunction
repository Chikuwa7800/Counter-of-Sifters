#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_suppression/check
#||
#||    # function
#||        @ch_harmonizer:complex_particle/tick
#||
#|| ------ End ------ ||#
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Ranged] positioned ~-4 ~-2.5 ~-4 as @e[dx=7,dy=14,dz=7,type=#ch_harmonizer:can_reflect,tag=!ch_harmonizer.reflected,tag=!ch_harmonizer.counterd_arrow] at @s run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_suppression/reflect
execute positioned ~-4 ~-2.5 ~-4 as @e[dx=7,dy=14,dz=7,type=#impact_projectiles,tag=!ch_harmonizer.reflected,tag=!ch_harmonizer.counterd_arrow] at @s run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_suppression/delete