#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/poison/play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/gravity_slam/tick
#||        @ch_harmonizer:entity/harmonizer/animation/swipe/tick
#||
#|| ------ End ------ ||#
playsound ch_harmonizer:entity.harmonizer.soul_corrupted.poison hostile @a ~ ~ ~ 2 1
function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/particle {"particle":"warped_spore"}
function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/particle {"particle":"warped_spore"}
function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/particle {"particle":"noxious_gas"}
function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/dont_move_particle {"particle":"warped_spore"}
function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/dont_move_particle {"particle":"noxious_gas"}
$execute positioned ^ ^ ^1.5 positioned ~-1 ~-0.5 ~-1 as @e[dx=2,dy=1,dz=2,type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision] positioned ~1 ~0.5 ~1 positioned ^ ^ ^-1.5 run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/poison/damage_high with entity @n[tag=z_ch_harmonizer_model.harmonizer.root,scores={ch_harm_eii.entity_id=$(id)}] data
$execute positioned ^ ^ ^5 positioned ~-2 ~-1 ~-2 as @e[dx=3,dy=2,dz=3,type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision] positioned ~2 ~1 ~2 positioned ^ ^ ^-5 run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/poison/damage_mid with entity @n[tag=z_ch_harmonizer_model.harmonizer.root,scores={ch_harm_eii.entity_id=$(id)}] data
$execute positioned ^ ^ ^6.5 positioned ~-2.5 ~-2 ~-2.5 as @e[dx=4,dy=3,dz=4,type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision] positioned ~2.5 ~2 ~2.5 positioned ^ ^ ^-6.5 run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/poison/damage_low with entity @n[tag=z_ch_harmonizer_model.harmonizer.root,scores={ch_harm_eii.entity_id=$(id)}] data
