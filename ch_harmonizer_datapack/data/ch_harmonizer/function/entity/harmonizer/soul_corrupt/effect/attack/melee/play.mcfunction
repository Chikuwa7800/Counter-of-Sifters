#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/melee/play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/gravity_slam/tick
#||        @ch_harmonizer:entity/harmonizer/animation/swipe/tick
#||
#|| ------ End ------ ||#
playsound ch_harmonizer:entity.harmonizer.soul_corrupted.melee hostile @a ~ ~ ~ 2 1
tag @s add ch_harmonizer.root.effect.melee
$execute positioned ^ ^ ^1.5 positioned ~-1.5 ~ ~-1.5 as @e[dx=2,dy=0,dz=2,type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision] positioned ~1.5 ~ ~1.5 positioned ^ ^ ^-1.5 run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/melee/damage with entity @n[tag=z_ch_harmonizer_model.harmonizer.root,scores={ch_harm_eii.entity_id=$(id)}] data
execute positioned ~ ~1 ~ run particle explosion ~ ~ ~ 1.5 0 1.5 0 15 force
execute rotated ~ ~ positioned ~ ~1 ~ run particle poof ^ ^ ^3.5 0.0 0.0 0.0 0 1 force
execute rotated ~ ~ positioned ~ ~1 ~ run particle sweep_attack ^ ^ ^3.5 0.05 0.05 0.05 0 3 force
execute rotated ~ ~ positioned ~ ~1 ~ run return run particle gust ^ ^ ^3.5 0.0 0.0 0.0 0 1 force