#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/scratch/damage
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/scratch/tick
#||
#|| ------ End ------ ||#
## ダメージ判定
 # ダメージ処理
  $execute rotated as @s positioned ~-3 ~ ~-3 as @e[tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai,dx=6,dy=3,dz=6] run damage @s 17 mob_attack by @n[tag=z_ch_harmonizer_model.harmonizer.node.collision_body,scores={eii.entity_id=$(id)}]
  