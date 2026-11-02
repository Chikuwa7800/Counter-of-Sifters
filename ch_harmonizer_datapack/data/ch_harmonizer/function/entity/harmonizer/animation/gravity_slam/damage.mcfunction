#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/scratch/damage
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/scratch/tick
#||
#|| ------ End ------ ||#
## ダメージ判定
 # 演出
  particle explosion_emitter ~ ~ ~ 0.0 0.0 0.0 0 1
  particle gust_emitter_large ~ ~ ~ 0.0 0.0 0.0 0 1
  particle end_rod ~ ~0.5 ~ 0.0 0.0 0.0 0.1 25
  execute positioned ~ ~0.5 ~ run function ch_harmonizer:entity/harmonizer/animation/roar/circle_first {"particle":"poof"}
 # ダメージ処理
  $execute rotated as @s positioned ~-5 ~-2 ~-5 as @e[type=!#bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai,dx=10,dy=6,dz=10] run damage @s 12 ch_harmonizer:gravity_slam by @n[tag=z_ch_harmonizer_model.harmonizer.node.collision_body,scores={eii.entity_id=$(id)}]
  