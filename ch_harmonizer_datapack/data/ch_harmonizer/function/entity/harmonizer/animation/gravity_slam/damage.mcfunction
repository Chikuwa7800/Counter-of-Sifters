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
  particle dust{color:16767416,scale:3} ~ ~0.5 ~ 1.5 0.5 1.5 0 50
  particle end_rod ~ ~0.5 ~ 0.0 0.0 0.0 0.1 25
 # ダメージ処理
  $execute rotated as @s positioned ~-3 ~ ~-3 as @e[tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai,dx=6,dy=3,dz=6] run damage @s 17 mob_attack by @n[tag=z_ch_harmonizer_model.harmonizer.node.collision_body,scores={eii.entity_id=$(id)}]
  