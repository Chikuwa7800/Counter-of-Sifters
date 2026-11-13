#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/gravity_slam/tick
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 0 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 1
execute if score @s ch_custom_entity.animation.tick matches 5 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 1
execute if score @s ch_custom_entity.animation.tick matches 10 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 1
execute if score @s ch_custom_entity.animation.tick matches 15 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 1
execute if score @s ch_custom_entity.animation.tick matches 20..40 store result entity @s data."pos"."y" float 1 run data get entity @s Pos[1]
execute if score @s ch_custom_entity.animation.tick matches 20..42 run function ch_harmonizer:entity/harmonizer/animation/gravity_slam/decide_pos_of_gs_absorb with entity @s data."pos"
$execute if score @s ch_custom_entity.animation.tick matches 20..62 unless entity @s[tag=ch_harmonizer.root.has_owner] as @e[tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai,type=!#ch_harm_bullet_sample:cannot_hurt_entities,predicate=ch_harmonizer:not_invulnerable,distance=..40] unless score @s ch_harm_eii.entity_id matches $(id) at @s if predicate {"type":"entity_properties",entity:"this",predicate:{flags:{is_on_ground:true}}} facing entity @n[tag=z_ch_harmonizer_model.harmonizer.root,scores={ch_harm_eii.entity_id=$(id)}] feet rotated ~ 0 if block ^ ^ ^0.45 #ch_harm_bullet_sample:no_collision run tp @s ^ ^ ^0.45
$execute if score @s ch_custom_entity.animation.tick matches 20..62 if entity @s[tag=ch_harmonizer.root.has_owner] as @e[tag=!ch_sentinels.collision,type=!#ch_harm_bullet_sample:cannot_hurt_entities,predicate=ch_harmonizer:not_invulnerable,tag=!ch_harmonizer.is_tamed,tag=ch_harmonizer.is_violence.$(id),distance=..40] unless score @s ch_harm_eii.entity_id matches $(tamed_by) unless score @s ch_harm_eii.entity_id matches $(id) at @s if predicate {"type":"entity_properties",entity:"this",predicate:{flags:{is_on_ground:true}}} facing entity @n[tag=z_ch_harmonizer_model.harmonizer.root,scores={ch_harm_eii.entity_id=$(id)}] feet rotated ~ 0 if block ^ ^ ^0.45 #ch_harm_bullet_sample:no_collision run tp @s ^ ^ ^0.45
$execute if score @s ch_custom_entity.animation.tick matches 20..62 if entity @s[tag=ch_harmonizer.root.has_owner] as @e[tag=ch_harmonizer.custom_ai] unless score @s ch_harm_eii.entity_id matches $(tamed_by) unless score @s ch_harm_eii.entity_id matches $(id) at @s if predicate {"type":"entity_properties",entity:"this",predicate:{flags:{is_on_ground:true}},distance=..40} facing entity @n[tag=z_ch_harmonizer_model.harmonizer.root,scores={ch_harm_eii.entity_id=$(id)}] feet rotated ~ 0 if block ^ ^ ^0.45 #ch_harm_bullet_sample:no_collision run tp @s ^ ^ ^0.45
execute if score @s ch_custom_entity.animation.tick matches 20 run function ch_harmonizer:complex_particle/gravity_circle/play
execute if score @s ch_custom_entity.animation.tick matches 20 run playsound ch_harmonizer:entity.harmonizer.gravity_slam.rotate hostile @a ~ ~ ~ 2 0.25
execute if score @s ch_custom_entity.animation.tick matches 20 run playsound ch_harmonizer:entity.harmonizer.gravity_slam.start.foley hostile @a ~ ~ ~ 3 1
execute if score @s ch_custom_entity.animation.tick matches 30 run playsound ch_harmonizer:entity.harmonizer.gravity_slam.absorb hostile @a ~ ~ ~ 3 1
execute if score @s ch_custom_entity.animation.tick matches 37 run playsound ch_harmonizer:entity.harmonizer.gravity_slam.absorb hostile @a ~ ~ ~ 3 1
execute if score @s ch_custom_entity.animation.tick matches 42 run playsound ch_harmonizer:entity.harmonizer.gravity_slam.absorb hostile @a ~ ~ ~ 3 1
execute if score @s ch_custom_entity.animation.tick matches 47 run playsound ch_harmonizer:entity.harmonizer.gravity_slam.absorb hostile @a ~ ~ ~ 3 1
execute if score @s ch_custom_entity.animation.tick matches 52 run playsound ch_harmonizer:entity.harmonizer.gravity_slam.absorb hostile @a ~ ~ ~ 3 1
execute if score @s ch_custom_entity.animation.tick matches 20 run function ch_harmonizer:complex_particle/gravity/play
execute if score @s ch_custom_entity.animation.tick matches 28 run function ch_harmonizer:complex_particle/gravity/play
execute if score @s ch_custom_entity.animation.tick matches 36 run function ch_harmonizer:complex_particle/gravity/play
execute if score @s ch_custom_entity.animation.tick matches 44 run function ch_harmonizer:complex_particle/gravity/play
execute if score @s ch_custom_entity.animation.tick matches 26..63 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/animation/gravity_slam/loop_core
execute if score @s ch_custom_entity.animation.tick matches 28 positioned ~ ~1 ~ run function ch_harmonizer:complex_particle/gravity_core/play
execute if score @s ch_custom_entity.animation.tick matches 36 positioned ~ ~1 ~ run function ch_harmonizer:complex_particle/gravity_core/play
execute if score @s ch_custom_entity.animation.tick matches 44 positioned ~ ~1 ~ run function ch_harmonizer:complex_particle/gravity_core/play
execute if score @s ch_custom_entity.animation.tick matches 52 positioned ~ ~1 ~ run function ch_harmonizer:complex_particle/gravity_core/play
execute if score @s ch_custom_entity.animation.tick matches 69 run function ch_harmonizer:entity/harmonizer/animation/gravity_slam/y_set
$execute if score @s ch_custom_entity.animation.tick matches 70 as @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_body] if score @s ch_harm_eii.entity_id matches $(id) run attribute @s scale base set 5
execute if score @s ch_custom_entity.animation.tick matches 71 as @a[distance=..20] run function ch_harmonizer:complex_particle/camera_shake/play
execute if score @s ch_custom_entity.animation.tick matches 71 run playsound ch_harmonizer:entity.harmonizer.gravity_slam.ground hostile @a ~ ~ ~ 3 1
execute if score @s ch_custom_entity.animation.tick matches 71 run function ch_harmonizer:complex_particle/explotion/play
$execute if score @s ch_custom_entity.animation.tick matches 71 at @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_body,scores={ch_harm_eii.entity_id=$(id)}] run function ch_harmonizer:entity/harmonizer/animation/gravity_slam/damage with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Fire,scores={ch_harm_eii.entity_id=$(id)}] rotated 0 0 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/fire/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Ice,scores={ch_harm_eii.entity_id=$(id)}] rotated 0 0 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/ice/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Lightning,scores={ch_harm_eii.entity_id=$(id)}] rotated 0 0 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Poison,scores={ch_harm_eii.entity_id=$(id)}] rotated 0 0 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/poison/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Fire,scores={ch_harm_eii.entity_id=$(id)}] rotated 90 0 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/fire/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Ice,scores={ch_harm_eii.entity_id=$(id)}] rotated 90 0 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/ice/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Lightning,scores={ch_harm_eii.entity_id=$(id)}] rotated 90 0 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Poison,scores={ch_harm_eii.entity_id=$(id)}] rotated 90 0 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/poison/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Fire,scores={ch_harm_eii.entity_id=$(id)}] rotated 180 0 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/fire/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Ice,scores={ch_harm_eii.entity_id=$(id)}] rotated 180 0 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/ice/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Lightning,scores={ch_harm_eii.entity_id=$(id)}] rotated 180 0 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Poison,scores={ch_harm_eii.entity_id=$(id)}] rotated 180 0 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/poison/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Fire,scores={ch_harm_eii.entity_id=$(id)}] rotated 270 0 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/fire/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Ice,scores={ch_harm_eii.entity_id=$(id)}] rotated 270 0 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/ice/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Lightning,scores={ch_harm_eii.entity_id=$(id)}] rotated 270 0 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Poison,scores={ch_harm_eii.entity_id=$(id)}] rotated 270 0 positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/poison/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 71 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Melee] if score @s ch_harm_eii.entity_id matches $(id) positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/melee/play with entity @s data
$execute if score @s ch_custom_entity.animation.tick matches 100 as @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_body] if score @s ch_harm_eii.entity_id matches $(id) run attribute @s scale base set 7
$execute if score @s ch_custom_entity.animation.tick matches 114 as @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_body] if score @s ch_harm_eii.entity_id matches $(id) run attribute @s scale base set 9.5
execute if score @s ch_custom_entity.animation.tick matches 96 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 0.5
execute if score @s ch_custom_entity.animation.tick matches 101 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 0.5
execute if score @s ch_custom_entity.animation.tick matches 106 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 0.5
execute if score @s ch_custom_entity.animation.tick matches 111 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 0.5
execute if score @s ch_custom_entity.animation.tick matches 110 run playsound ch_harmonizer:entity.harmonizer.gravity_slam.end hostile @a ~ ~ ~ 2 1
execute if score @s ch_custom_entity.animation.tick matches 116 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 0.5
execute if score @s ch_custom_entity.animation.tick matches 140 run function ch_harmonizer:entity/harmonizer/animation/reset
